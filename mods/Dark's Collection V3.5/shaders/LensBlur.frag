#pragma header

uniform float BlurSize;  // Default is 0.02
uniform float Hardness;  // Default is 0.5
uniform float Gamma;     // Default is 10.2

float intensity(vec2 p)
{
	return smoothstep(1.0, Hardness, distance(p, vec2(0.0)));
}

vec3 blur(sampler2D tex, float size, vec2 uv, float ratio)
{
	float div = 0.0;
	vec3 acc  = vec3(0.0);

	for (int iy = 0; iy < 10; iy++)
	{
		float y = (float(iy) / 9.) * 2.0 - 1.0;
		for (int ix = 0; ix < 10; ix++)
		{
			float x = (float(ix) / 9.) * 2.0 - 1.0;
			vec2  p = vec2(x, y);
			float i = intensity(p);
			div += i;
			acc += pow(texture2D(tex, uv + p * size * vec2(1.0, ratio)).xyz, vec3(Gamma)) * i;
		}
	}

	return pow(acc / vec3(div), vec3(1.0 / Gamma));
}

void main()
{
    vec2  uv    = openfl_TextureCoordv;
    float ratio = openfl_TextureSize.x / openfl_TextureSize.y;

    gl_FragColor = vec4(blur(bitmap, BlurSize, uv, ratio), texture2D(bitmap, uv).a);
}

