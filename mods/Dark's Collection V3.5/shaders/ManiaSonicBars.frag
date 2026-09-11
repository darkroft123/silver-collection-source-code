#pragma header

uniform float effect;    
uniform float effect2;   
uniform float angle1;
uniform float angle2;
uniform float color;

uniform float spikeFreq;
uniform float spikeHeight;
uniform float spikeSpeed;
uniform float spikeDirection;
uniform float iTime;

vec2 rotate(vec2 p, float a, vec2 center)
{
    p -= center;
    float cosA = cos(a);
    float sinA = sin(a);
    p = vec2(
        cosA * p.x - sinA * p.y,
        sinA * p.x + cosA * p.y
    );
    return p + center;
}

float tri(float x)
{
    return abs(fract(x) - 0.5) * 2.0;
}

void main()
{
    vec2 uv = openfl_TextureCoordv.xy;
    vec4 Color = flixel_texture2D(bitmap, uv);

    vec2 distortedUV = uv;

    float rad1 = -angle1 * 3.14159265 / 180.0;
    float rad2 = -angle2 * 3.14159265 / 180.0;

    vec2 rotatedUV1 = rotate(distortedUV, rad1, vec2(0.5));
    vec2 rotatedUV2 = rotate(distortedUV, rad2, vec2(0.5));

    float dir = sign(spikeDirection);
    float anim = iTime * spikeSpeed * dir;

    bool oppositeMode = abs(spikeDirection) == 2.0;

    float spikeTop;
    float spikeBottom;
    float spikeLeft;
    float spikeRight;

    if(oppositeMode)
    {
        spikeTop    = (1.0 - tri(rotatedUV1.x * spikeFreq + anim)) * spikeHeight;
        spikeBottom = (1.0 - tri(rotatedUV1.x * spikeFreq - anim)) * spikeHeight;

        spikeLeft   = (1.0 - tri(rotatedUV2.y * spikeFreq + anim)) * spikeHeight;
        spikeRight  = (1.0 - tri(rotatedUV2.y * spikeFreq - anim)) * spikeHeight;
    }
    else
    {
        float sY = (1.0 - tri(rotatedUV1.x * spikeFreq + anim)) * spikeHeight;
        float sX = (1.0 - tri(rotatedUV2.y * spikeFreq + anim)) * spikeHeight;

        spikeTop = spikeBottom = sY;
        spikeLeft = spikeRight = sX;
    }

    float limitTop    = effect  * (1.0 + spikeTop);
    float limitBottom = effect  * (1.0 + spikeBottom);
    float limitLeft   = effect2 * (1.0 + spikeLeft);
    float limitRight  = effect2 * (1.0 + spikeRight);

    if (
        rotatedUV1.y < limitTop || rotatedUV1.y > 1.0 - limitBottom || 
        rotatedUV2.x < limitLeft || rotatedUV2.x > 1.0 - limitRight
    )
    {
        vec3 bw = mix(vec3(0.0), vec3(1.0), clamp(color, 0.0, 1.0));
        Color = vec4(bw, 1.0);
    }

    gl_FragColor = Color;
}