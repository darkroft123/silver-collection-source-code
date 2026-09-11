#pragma header

#define iResolution vec3(openfl_TextureSize, 0.)
#define iChannel0 bitmap
#define texture flixel_texture2D

uniform float iTime;
uniform float strength;
uniform float hue;
uniform float brillo;
uniform vec4 iMouse;

#define MOVEPOW 0.01
#define STEPS 67
#define STEP_SIZE 0.015

mat2 r2d(float a)
{
    float c = cos(a);
    float s = sin(a);
    return mat2(c, s, -s, c);
}

float de(vec3 p)
{
    p.y += cos(iTime * 2.0) * 0.2;
    p.xy = r2d(iTime + p.z) * p.xy;

    float d = 0.0;
    float s = 1.0;

    for (int i = 0; i < 3; i++)
    {
        vec3 r = abs(mod(p * s + 1.0, 2.0) - 1.0);
        r = max(r, r.yzx);
        d = max(d, (0.9 - min(min(r.x, r.y), r.z)) / s);
        s *= 3.0;
    }
    return d;
}

vec3 hsv2rgb(vec3 c)
{
    vec3 rgb = clamp(abs(mod(c.x * 6.0 + vec3(0.0,4.0,2.0), 6.0) - 3.0) - 1.0, 0.0, 1.0);
    return c.z * mix(vec3(1.0), rgb, c.y);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    if (strength <= 0.0)
    {
        fragColor = texture(iChannel0, fragCoord / iResolution.xy);
        return;
    }

    float effectResolution = 1.0;
    vec2 lowRes = iResolution.xy * effectResolution;
    vec2 qCoord = floor(fragCoord / iResolution.xy * lowRes) / lowRes * iResolution.xy;

    vec2 uv = qCoord / iResolution.xy - 0.5;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, -iTime);

    if (iMouse.z > 1.0)
    {
        ro.x = (-iMouse.x + iResolution.y / 1.07) * MOVEPOW + 0.1 * cos(iTime);
        ro.y = (-iMouse.y + iResolution.x / 3.50) * MOVEPOW;
    }

    vec3 rd = normalize(vec3(uv, -1.0));

    vec3 p = ro;
    float it = 0.0;

    for (int i = 0; i < STEPS; i++)
    {
        float d = de(p);
        if (d < 0.0001) break;
        p += rd * d * 0.4;
        it += STEP_SIZE;
    }

    float tanTime = sin(iTime) / max(cos(iTime), 0.01);
    float dist = sqrt(abs(tanTime + dot(p.xy, p.xy)));
    it /= (0.4 * dist);

    vec3 effectColor = hsv2rgb(vec3(hue, 1.0, it * sin(p.z)));
    effectColor *= brillo;

    vec2 screenUV = fragCoord / iResolution.xy;
    vec4 baseColor = texture(iChannel0, screenUV);

    float bgAlpha = mix(baseColor.a, 1.0, strength);

    vec3 finalColor = mix(baseColor.rgb, effectColor, strength);

    float hueFactor = smoothstep(0.9, 1.0, hue);
    vec3 blackShift = vec3(0.169, 0.090, 0.282);
    finalColor = mix(finalColor, blackShift, hueFactor * (1.0 - it));

    fragColor = vec4(finalColor, bgAlpha);
}

void main()
{
    mainImage(gl_FragColor, openfl_TextureCoordv * openfl_TextureSize);
}