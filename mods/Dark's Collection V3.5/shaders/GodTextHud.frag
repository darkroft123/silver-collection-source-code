#pragma header

#define iResolution vec3(openfl_TextureSize, 0.)
#define iChannel0 bitmap
uniform sampler2D iChannel1;
#define texture flixel_texture2D

uniform vec4 iMouse;
uniform float strengthBlur;
uniform float strengthGodRays;

#define DECAY     0.94
#define DENSITY   0.82
#define WEIGHT    0.5
#define EXPOSURE  0.3
#define SAMPLES_COUNT   64

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    float Pi = 6.28318530718; // 2*Pi

    vec2 uv = fragCoord / iResolution.xy;

    // --- 1) GAUSSIAN BLUR ---
    float Directions = 16.0;
    float Quality = 3.0;
    float Size = 8.0;
    vec2 Radius = Size / iResolution.xy;
    
    vec4 blurredColor = texture(iChannel0, uv);

    for( float d = 0.0; d < Pi; d += Pi / Directions )
    {
        for(float i = 1.0 / Quality; i <= 1.0; i += 1.0 / Quality)
        {
            blurredColor += texture(iChannel0, uv + vec2(cos(d), sin(d)) * Radius * i);
        }
    }
    blurredColor /= Quality * Directions - 15.0;

    // --- 2) GOD RAYS calculation ---
    vec3 godRaysColor = vec3(0.0);
    vec2 lightPos = (iMouse.xy == vec2(0.0)) ? vec2(0.5) : iMouse.xy / iResolution.xy;
    vec2 delta = uv - lightPos;
    delta *= 1.0 / float(SAMPLES_COUNT) * DENSITY;
    
    float illuminationDecay = 1.0;
    vec2 uvTemp = uv;

    for(int i = 0; i < SAMPLES_COUNT; i++)
    {
        uvTemp -= delta;
        vec4 samp = texture(iChannel0, uvTemp) * 0.4;
        samp *= illuminationDecay * WEIGHT;
        godRaysColor += samp.rgb;
        illuminationDecay *= DECAY;
    }
    godRaysColor *= EXPOSURE;

    // --- 3) Final composition ---
    vec4 godRaysTex = texture(iChannel1, uv);

    // Compose effect colors with their strengths
    vec3 effectColor = mix(texture(iChannel0, uv).rgb, blurredColor.rgb, strengthBlur);
    effectColor += godRaysColor * strengthGodRays;
    effectColor += godRaysTex.rgb * strengthGodRays;

    // Clamp to [0,1] to avoid color overflow
    effectColor = clamp(effectColor, 0.0, 1.0);

    fragColor = vec4(effectColor, texture(iChannel0, uv).a);
}

void main() {
    mainImage(gl_FragColor, openfl_TextureCoordv * openfl_TextureSize);
}