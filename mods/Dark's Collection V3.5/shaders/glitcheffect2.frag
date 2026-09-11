#pragma header
vec2 uv = openfl_TextureCoordv.xy;
vec2 fragCoord = openfl_TextureCoordv * openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
uniform float iTime;

uniform float mode;    
uniform float amount;

#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main

// https://www.shadertoy.com/view/wdVSR1

float hash(in float v) { return fract(sin(v)*43768.5453); }
float hash(in vec2 v) { return fract(sin(dot(v, vec2(12.9898, 78.233)))*43768.5453); }
vec2 hash2(in float v) { return vec2(hash(v+77.77), hash(v+999.999)); }
vec2 hash2(in vec2 v) { return vec2(hash(v+77.77), hash(v+999.999)); }

#define GLITCH_THR 0.09
#define GLITCH_RECT_DIVISION 5.
#define GLITCH_RECT_ITR 2

vec3 glitch(in vec2 p, in float seed) {
    vec2 q = fract(p);
    float g = -1.;
    for(int i=0;i<GLITCH_RECT_ITR;i++) {
        float fi = float(i)+1.;
        float h = hash(fi + seed);
        vec2 h2 = hash2(fi + seed);

        q = p * GLITCH_RECT_DIVISION * fi + h2;
        q *= hash2(fi + seed)*2.-1.;
        vec2 iq = floor(q);
        float hq = hash(iq);
        if(hq < GLITCH_THR) {
            p += hash2(iq)*2.-1.;
            g = h;
        }
    }
    return vec3(fract(p), g);
}

vec4 tex(in vec2 uv) { return texture(iChannel0, uv); }

vec3 pattern0(in vec2 uv, in vec3 g) { return tex(uv).rgb; }
vec3 pattern1(in vec2 uv, in vec3 g) { return g.z < 0. ? tex(uv).rgb : g.z * tex(uv).rgb; }
vec3 pattern2(in vec2 uv, in vec3 g) { return g.z < 0. ? tex(uv).rgb : tex(uv + vec2(0.1*(g.z*2.-1.), 0.)).rgb; }
vec3 pattern3(in vec2 uv, in vec3 g) { return g.z < 0. ? tex(uv).rgb : 1. - tex(uv).rgb; }
vec3 pattern4(in vec2 uv, in vec3 g) { return g.z < 0. ? tex(uv).rgb : tex(g.xy).rgb; }

#define RGB_SHIFT (g.z * vec3(0.16, 0.04, -0.8))
vec3 pattern5(in vec2 uv, in vec3 g) {
    return g.z < 0. ? tex(uv).rgb :
        vec3(
            tex(uv + vec2(RGB_SHIFT.r, 0.)).r,
            tex(uv + vec2(RGB_SHIFT.g, 0.)).g,
            tex(uv + vec2(RGB_SHIFT.b, 0.)).b
        );
}

void mainImage()
{
    vec2 uv = fragCoord / iResolution.xy;

    float gps = 15.;// glitch per seconds
    vec3 g = glitch(uv, floor(iTime * gps) / gps);

    vec3 base = tex(uv).rgb;
    vec3 fx;

    if (mode < 0.5)      fx = pattern0(uv, g);
    else if (mode < 1.5) fx = pattern1(uv, g);
    else if (mode < 2.5) fx = pattern2(uv, g);
    else if (mode < 3.5) fx = pattern3(uv, g);
    else if (mode < 4.5) fx = pattern4(uv, g);
    else                 fx = pattern5(uv, g);

    vec3 col = mix(base, fx, clamp(amount, 0.0, 1.0));

    
    // Output to screen
    gl_FragColor = vec4(col, 1.0);
    gl_FragColor.a = flixel_texture2D(bitmap, openfl_TextureCoordv).a;
}