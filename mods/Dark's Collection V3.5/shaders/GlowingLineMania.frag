#pragma header

#define iResolution vec3(openfl_TextureSize, 0.)
uniform float iTime;
uniform float strength;
uniform float hue;
uniform float speed;
#define iChannel0 bitmap
#define texture flixel_texture2D

float d;

vec3 hsv2rgb(vec3 c)
{
    vec3 rgb = clamp(abs(mod(c.x * 6.0 + vec3(0.0,4.0,2.0), 6.0) - 3.0) - 1.0, 0.0, 1.0);
    return rgb * rgb * (3.0 - 2.0 * rgb);
}

float rand(vec2 c)
{
    return fract(sin(dot(c, vec2(12.9898, 78.233))) * 43758.5453);
}

float lookup(vec2 p, float dx, float dy)
{
    vec2 uv = (p + vec2(dx * d, dy * d)) / iResolution.xy;
    return dot(texture(iChannel0, uv).rgb, vec3(0.2126, 0.7152, 0.0722));
}

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord / iResolution.xy;

    if (uv.x > 0.998048514 || uv.y > 0.996)
    {
        fragColor = texture(iChannel0, uv);
        return;
    }

    d = 2.0;
    vec2 p = fragCoord;

    float gx = 0.0;
    gx += -1.0 * lookup(p, -1.0, -1.0);
    gx += -2.0 * lookup(p, -1.0,  0.0);
    gx += -1.0 * lookup(p, -1.0,  1.0);
    gx +=  1.0 * lookup(p,  1.0, -1.0);
    gx +=  2.0 * lookup(p,  1.0,  0.0);
    gx +=  1.0 * lookup(p,  1.0,  1.0);

    float gy = 0.0;
    gy += -1.0 * lookup(p, -1.0, -1.0);
    gy += -2.0 * lookup(p,  0.0, -1.0);
    gy += -1.0 * lookup(p,  1.0, -1.0);
    gy +=  1.0 * lookup(p, -1.0,  1.0);
    gy +=  2.0 * lookup(p,  0.0,  1.0);
    gy +=  1.0 * lookup(p,  1.0,  1.0);

    float g = gx * gx + gy * gy;

    vec4 col = texture(iChannel0, uv);

    float finalHue = hue;

    if (hue == 1.1)
        finalHue = fract(iTime * speed);

    if (hue == 1.2)
        finalHue = fract(iTime * speed + g);

    if (hue == 1.3)
    {
        vec2 cell = floor(uv * 20.0);
        float n = rand(cell);
        finalHue = fract(n + iTime * speed);
    }

    if (hue == 1.4)
        finalHue = fract(sin(iTime * speed) * 0.5 + 0.5);

    if (hue == 1.5)
    {
        vec2 cell = floor(uv * 30.0);
        float n = rand(cell + floor(iTime * speed));
        finalHue = n;
    }

    if (hue == 1.6)
        finalHue = fract(uv.y * 3.0 + iTime * speed);

    if (hue == 1.7)
        finalHue = fract(length(uv - 0.5) * 4.0 + iTime * speed);

    vec3 effectColor;

    if (hue == 1.8)
    {
        effectColor = vec3(1.0);
    }
    else
    {
        effectColor = hsv2rgb(vec3(finalHue, 1.0, 1.0));
    }

    col.rgb += effectColor * g * strength;

    fragColor = col;
}

void main() {
    mainImage(gl_FragColor, openfl_TextureCoordv * openfl_TextureSize);
}