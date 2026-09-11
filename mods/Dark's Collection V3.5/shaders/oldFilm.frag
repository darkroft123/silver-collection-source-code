#pragma header

#define round(a) floor(a + 0.5)
#define iResolution vec3(openfl_TextureSize, 0.)
uniform float iTime;
uniform float opacity;
#define iChannel0 bitmap
#define texture flixel_texture2D

#define int2 vec2
#define float2 vec2
#define int3 vec3
#define float3 vec3
#define int4 vec4
#define float4 vec4
#define frac fract
#define float2x2 mat2
#define float3x3 mat3
#define float4x4 mat4
#define saturate(x) clamp(x,0.,1.)
#define lerp mix
#define fmod mod

float2 hash(float2 p)
{
    float3 p3 = frac(float3(p.xyx) * float3(166.1031, 147.1030, 142.0973));
    p3 += dot(p3, p3.yzx + 33.33);
    return frac((p3.xx + p3.yz) * p3.zy);
}

float simplexNoise(float2 uv)
{
    const float k1 = 0.366025;
    const float k2 = 0.211324;

    float2 idx = floor(uv + (uv.x + uv.y) * k1);
    float2 a = uv - (idx - (idx.x + idx.y) * k2);
    float2 tb = a.y > a.x ? float2(0.0, 1.0) : float2(1.0, 0.0);
    float2 b = a - tb + k2;
    float2 c = a - 1.0 + k2 * 2.0;

    float3 kernel = max(
        0.5 - float3(dot(a,a), dot(b,b), dot(c,c)),
        0.0
    );

    float3 noise = kernel * kernel * kernel * kernel *
        float3(
            dot(a, hash(idx) * 2.0 - 1.0),
            dot(b, hash(idx + tb) * 2.0 - 1.0),
            dot(c, hash(idx + 1.0) * 2.0 - 1.0)
        );

    return dot(float3(70.0), noise);
}

float verticalLine(float2 uv, float time)
{
    float thickness = 1.8;

    float uvX = uv.x * thickness + time * 0.0000003;
    float2 xHash = hash(float2(uvX, uvX));

    float vertical = step(
        0.9999996,
        sin(uvX * 1000.0 * (xHash.x * 0.01 + 0.01))
    );

    float uvY = uv.y + time * 0.000001;
    float2 yHash = hash(float2(uvY, uvY));
    vertical *= sin(uvY * 1000.0 * yHash.x);

    return saturate(1.0 - vertical);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord / iResolution.xy;
    float t = iTime;

    float3 col = float3(0.0);
    col += verticalLine(uv - 1.0, t);
    col += (1.0 - verticalLine(uv - 3.0, t * 5.0));

    col *= smoothstep(
        0.9,
        0.83,
        simplexNoise((uv + hash(float2(t,t)) * 154.4541 - 154.4541) * 10.0)
    );

   col *= smoothstep(0.35 + hash(floor(float2(t,t)*15.)).x*0.4,0.0, length(uv-0.5));

    vec4 texSample = texture(iChannel0, uv);

    float3 colorTex = texSample.rgb;
    float alpha = texSample.a;

    float gray = (colorTex.r + colorTex.g + colorTex.b) / 6.0;
    float3 grayTex = float3(gray);

    float3 base = lerp(colorTex, grayTex, opacity);

    float3 effect = col * grayTex;

    float3 finalRGB = base + effect * opacity;

    fragColor = vec4(finalRGB, alpha);
}

void main()
{
    mainImage(gl_FragColor, openfl_TextureCoordv * openfl_TextureSize);
}