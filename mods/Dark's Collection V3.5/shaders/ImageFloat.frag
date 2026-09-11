#pragma header

#define FactorA vec2(strength + 4.5, strength / 1.25 + 3.5)
#define FactorB vec2(1.0, 1.0)
#define FactorScale vec2(0.01, 0.01)

uniform float iTime;
uniform float strength;

void main()
{
    vec2 uv = openfl_TextureCoordv * openfl_TextureSize / openfl_TextureSize.xy;

    vec2 uniA = FactorA;
    vec2 uniB = FactorB;
    vec2 uniScale = FactorScale;

    vec2 dt;
    dt.x = sin(iTime * uniA.x + uniB.x) * uniScale.x * strength;
    dt.y = cos(iTime * uniA.y + uniB.y) * uniScale.y * strength;

    vec4 original = texture2D(bitmap, uv);
    vec4 shaken = texture2D(bitmap, uv + dt);
    gl_FragColor = mix(original, shaken, strength);
}