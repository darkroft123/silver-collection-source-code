#pragma header

#define iResolution vec3(openfl_TextureSize, 0.)
uniform float iTime;
uniform float strength;
uniform float flakeDensity; //choose 100 or more but not below otherwise the quality is poor 
#define iChannel0 bitmap
#define texture flixel_texture2D

float hashi(float x) {
    x = fract(x * 0.1031);
    x *= x + 33.33;
    x *= x + x;
    return fract(x);
}

float hash(float x) {
    return hashi(x);
}

float hash2D(vec2 uv) {
    return hash(uv.x + hashi(uv.y));
}

float flakeShape(float v) {
    return smoothstep(0.7, 0.0, v);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;

    vec2 wuv = uv;
    wuv.y -= iTime / 10.0;
    wuv.x += sin((iTime + (uv.y * 90.0)) / 2.0) / 360.0;
    wuv.x += sin(iTime / 20.0) * 4.0;

    vec4 background = texture(iChannel0, uv);
    vec2 flakesUV = wuv * flakeDensity;
    float baseHash = hash2D(floor(flakesUV));
    vec2 cellPos = fract(flakesUV) - 0.5;
    float dist = length(cellPos);
    float intensity = flakeShape(dist);
    float twinkle = smoothstep(0.3, 0.7, sin(iTime * 10.0 + baseHash * 50.0));
    float alpha = intensity * twinkle * step(0.5, baseHash) * strength;

    vec3 flakeColor = vec3(1.0);
    vec4 flakes = vec4(flakeColor * alpha, alpha);

    vec3 snowscape = clamp(mix(background.rgb, flakes.rgb, flakes.a), 0.0, 1.0);
    fragColor = vec4(snowscape, 1.0);
}

void main() {
    mainImage(gl_FragColor, openfl_TextureCoordv * openfl_TextureSize);
}