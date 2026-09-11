#pragma header

uniform float iTime;
uniform float strength;

#define iChannel0 bitmap
#define texture flixel_texture2D
#define iResolution vec2(openfl_TextureSize)

#define fireMovement vec2(-0.01,-0.5)
#define distortionMovement vec2(-0.01,-0.3)
#define normalStrength 10.0
#define distortionStrength 0.1

const mat2 M = mat2(1.6,1.2,-1.2,1.6);

vec2 hash(vec2 p)
{
    p = vec2(dot(p,vec2(127.1,311.7)),
             dot(p,vec2(269.5,183.3)));
    return fract(sin(p)*43758.5453123)*2.0-1.0;
}

float noise(vec2 p)
{
    const float K1 = 0.366025404;
    const float K2 = 0.211324865;

    vec2 i = floor(p + (p.x+p.y)*K1);
    vec2 a = p - i + (i.x+i.y)*K2;
    vec2 o = step(a.yx,a.xy);
    vec2 b = a - o + K2;
    vec2 c = a - 1.0 + 2.0*K2;

    vec3 h = max(0.5-vec3(dot(a,a),dot(b,b),dot(c,c)),0.0);

    vec3 n = h*h*h*h * vec3(
        dot(a,hash(i)),
        dot(b,hash(i+o)),
        dot(c,hash(i+1.0))
    );

    return dot(n,vec3(70.0));
}

float fbm(vec2 p)
{
    float f = 0.5 * noise(p);
    p = M*p;
    f += 0.25 * noise(p);
    p = M*p;
    f += 0.125 * noise(p);
    return 0.5 + 0.5*f;
}

vec2 bump(vec2 uv)
{
    vec2 s = 2.0 / iResolution;
    float p  = fbm(uv);
    float px = fbm(uv + vec2(s.x,0.0));
    float py = fbm(uv + vec2(0.0,s.y));
    return (p - vec2(px,py)) * normalStrength * distortionStrength;
}

void main()
{
    vec4 original = texture(iChannel0, openfl_TextureCoordv);

    if(strength <= 0.0){
        gl_FragColor = original;
        return;
    }

    vec2 uv = openfl_TextureCoordv;
    float t = iTime;

    vec2 fireUV = vec2(uv.x,1.0-uv.y);

    uv += bump(fireUV*vec2(1.0,0.3) + distortionMovement*t);

    vec2 flow = fireUV*vec2(1.0,0.5) + fireMovement*t;
    float n = fbm(8.0*flow);

    float g = 1.0-fireUV.y;
    g = g*g*0.2;

    float fn = n*g;

    vec3 base = original.rgb;

    float n2 = n*n;
    vec3 fire = vec3(2.0*n,2.0*n*n2,n2*n2);

    vec3 col = base + fire*fn;

    gl_FragColor = mix(original, vec4(col, original.a), strength*1.5);
}