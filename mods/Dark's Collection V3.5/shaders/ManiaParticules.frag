#pragma header

#define iResolution vec3(openfl_TextureSize, 0.)
uniform float iTime;
uniform float strength;
uniform float starDensity;
uniform float color;
uniform float saturation;
uniform float brightnessStars;
uniform float brightnessBitmap;
uniform float angle;
uniform float starSize;
uniform float starSpeed;
uniform float mode;
uniform float form;

#define iChannel0 bitmap
#define texture flixel_texture2D

float hash21(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453123);
}

vec3 hsv2rgb(vec3 c) {
    vec3 p = abs(fract(c.xxx + vec3(0.0, 2.0/3.0, 1.0/3.0)) * 6.0 - 3.0);
    return c.z * mix(vec3(1.0), clamp(p - 1.0, 0.0, 1.0), c.y);
}

float starShape(vec2 p, float f, float rnd) {
    float d;
    if (abs(f - 1.0) < 0.01) {
        d = length(p);
    } else if (abs(f - 2.0) < 0.01) {
        d = max(abs(p.x), abs(p.y));
    } else if (abs(f - 3.0) < 0.01) {
        d = abs(p.x) + abs(p.y);
    } else if (abs(f - 4.0) < 0.01) {
        d = abs(p.x * p.y) * 6.0;
    } else if (abs(f - 5.0) < 0.01) {
        float a = atan(p.y, p.x);
        d = abs(cos(a * 5.0)) * length(p);
    } else if (abs(f - 6.0) < 0.01) {
        float rot = rnd * 6.2831;
        mat2 r = mat2(cos(rot), -sin(rot), sin(rot), cos(rot));
        vec2 q = r * p;
        q.y *= 0.25;
        d = length(q);
    } else {
        d = length(p);
    }
    return d;
}

float star(vec2 uv, float size) {
    vec2 gv = fract(uv) - 0.5;
    vec2 id = floor(uv);
    float rnd = hash21(id);

    float d = starShape(gv / size, form, rnd);
    float s = smoothstep(0.04, 0.0, d);

    s *= step(1.0 - starDensity * 0.05, rnd);

    float flicker = sin(iTime * 6.0 + rnd * 20.0) * 0.5 + 0.5;
    s *= mix(0.4, 1.0, flicker);
    return s;
}

void main() {
    vec2 uv = openfl_TextureCoordv;
    vec2 p = (uv - 0.5) * vec2(iResolution.x / iResolution.y, 1.0);

    vec4 scene = texture(iChannel0, uv);
    scene.rgb *= brightnessBitmap * 2.0;

    vec3 stars = vec3(0.0);

    float angRad = radians(angle + 90.0);
    vec2 angleDir = vec2(cos(angRad), sin(angRad));
    vec2 centerDir = normalize(-p);

    vec2 moveDir;
    if (abs(mode - 1.0) < 0.001) {
        moveDir = normalize(centerDir);
    } else {
        moveDir = normalize(angleDir);
    }

    float speed = iTime * starSpeed;

    for (int i = 0; i < 5; i++) {
        float z = float(i) * 1.3;
        vec2 tuv = p * (2.0 + z) * starDensity;
        tuv += moveDir * (speed + z * 10.0);

        if (abs(mode - 2.0) < 0.001) {
            vec2 id = floor(tuv);
            float rnd = hash21(id);
            if (rnd > 0.5) {
                float direction = step(0.5, hash21(id + 1.0)) * 2.0 - 1.0;
                float amplitude = 0.2 + 0.3 * hash21(id + 2.0);
                float offset = sin(iTime * starSpeed * 2.0 + rnd * 6.2831) * amplitude * direction;
                vec2 perp = vec2(-moveDir.y, moveDir.x);
                tuv += perp * offset;
            }
        }

        stars += star(tuv, starSize);
    }

    float hue = color;
    if (color > 1.0) {
        if (color < 1.2) {
            hue = fract(iTime * 0.1);
        } else {
            hue = fract(p.x * 3.0 + p.y * 2.0 + iTime * 0.2);
        }
    }

    vec3 starCol = hsv2rgb(vec3(hue, saturation, brightnessStars));
    stars *= starCol;
    stars = clamp(stars, 0.0, 1.0);

    vec3 finalColor = mix(scene.rgb, stars, strength);
    gl_FragColor = vec4(finalColor, scene.a);
}