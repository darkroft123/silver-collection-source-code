#pragma header

#define PI 3.14159265359
const float num_samples = 50.0;
const float hh = 0.4;
const float kstep = 0.1;
const float ksum = 1.0;
const float eatt = 1.0;

uniform float iTime;
uniform float strength;
uniform vec2 lightOrigin;
uniform float animationType;
uniform float rayLength;     
uniform float animDistance;

float hash(float n)
{
    return fract(sin(n) * 43758.5453123);
}

vec3 attenuation(vec3 c, float d)
{
    return c / exp(eatt * d);
}

vec3 radial_blur_filter(in vec2 origin, in vec2 point, float lengthMul)
{
    vec4 fon = texture2D(bitmap, point);
    vec3 col = fon.rgb * fon.a;
    vec3 light = vec3(0.0);
    vec2 v = point - origin;
    float l = length(v);
    v = normalize(v); 
    float dz = hh / num_samples * ksum;
    float l1 = l / (1.0 + hh);
    float al = (l - l1) * lengthMul;

    for(float s = 0.0; s < num_samples; s++)
    {
        float l2 = l1 + al * s / num_samples;
        vec2 p = origin + v * l2;

        vec3 c = texture2D(bitmap, p).rgb;
        float pst = smoothstep(kstep, 0.5, c.g);
        c *= pst;

        float fi = atan(l2, 1.0);
        float d = (l - l2) / sin(fi);
        c = attenuation(c, d);
        light += c;
    }

    light *= dz;
    float pst = smoothstep(0.0, 1.0, col.g);  
    light *= (1.0 - pst);

    col += light * strength;
    return col;
}

float pingpong(float t)
{
    return abs(fract(t) * 2.0 - 1.0);
}

vec2 animatedLight(vec2 base, float time, float type, float dist)
{
    if (type == 1.0) {
        float s = pingpong(time * 0.5) * dist;
        return vec2(base.x + (s - dist * 0.5), base.y);
    }
    else if (type == 2.0) {
        float s = pingpong(time * 0.5) * dist;
        return vec2(base.x, base.y + (s - dist * 0.5));
    }
    else if (type == 3.0) {
        float radius = dist * 0.5;
        float angle = time;
        return base + vec2(cos(angle), sin(angle)) * radius;
    }
    else if (type == 4.0) {
    float cycleDuration = 2.0;
    float cycleIndex = floor(time / cycleDuration);
    float side = hash(cycleIndex) < 0.5 ? -1.0 : 1.0;

    float localTime = fract(time / cycleDuration); 
    float t = pingpong(localTime);

    float pos = t * side * (dist * 0.5);
    return vec2(base.x + pos, base.y);
}

    return base;
}

void main()
{
    vec2 fragCoord = openfl_TextureCoordv * openfl_TextureSize;
    vec2 iResolution = openfl_TextureSize;
    vec2 uv = fragCoord.xy / iResolution.xy;

    vec2 baseCenter = vec2(0.5, 0.5);
    vec2 animatedOrigin = animatedLight(baseCenter, iTime, animationType, animDistance);

    vec4 col = texture2D(bitmap, uv);
    col.rgb = radial_blur_filter(animatedOrigin, uv, rayLength);

    gl_FragColor = col;
}