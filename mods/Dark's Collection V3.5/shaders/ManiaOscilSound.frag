#pragma header

#define iResolution vec3(openfl_TextureSize,0.)
uniform float iTime;
uniform float w;
uniform float amp;
uniform float strength;

#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor

#define LINE_WIDTH (1.8 + w)
#define BANDS_COUNT 64.0
#define AMPLITUDE amp

float hash(float v){
    return fract(sin(v * 124.14518) * 2123.14121) - 0.5;
}

float getBand(float bandIndex){
    float t = iTime * 2.0;
    float angle = bandIndex / BANDS_COUNT * 6.28318;
    return 0.2 + 0.8 * (0.5 + 0.5*sin(t + angle + hash(bandIndex)*3.14));
}

float getSmoothBand(float band){
    return pow(getBand(band), 2.0);
}

float getOsc(float x){
    x *= 1000.0;
    float osc = 0.0;
    for(float i=0.0;i<BANDS_COUNT;i++){
        float freq = i/BANDS_COUNT;
        float h = hash(i);
        osc += getSmoothBand(i) * sin(freq*(x+iTime*500.0*h));
    }
    return osc / BANDS_COUNT;
}

void main() {

    vec2 res = iResolution.xy;
    vec2 fragCoord = openfl_TextureCoordv * res;

    vec4 baseColor = texture(iChannel0, fragCoord/res);
    if(strength <= 0.0){
        fragColor = baseColor;
        return;
    }

    vec2 uv = (2.0*fragCoord - res) / res.x;

    uv /= 2.0;

    uv.x += iTime*0.5;

    float ps = 1.0/min(res.x,res.y);
    float osc1 = getOsc(uv.x) * AMPLITUDE;

    float verticalThickness = abs(uv.y - osc1)/1.5811;
    float line = smoothstep(0.0,0.5,1.0 - smoothstep(0.0, ps*LINE_WIDTH, verticalThickness));
    float blur = (1.0 - smoothstep(0.0, ps*LINE_WIDTH*32.0, verticalThickness*4.0)) * 0.2;

    vec4 effectColor = vec4(line + blur);

    fragColor = baseColor + effectColor * strength;
}