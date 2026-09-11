#pragma header

#define round(a) floor(a + 0.5)
#define iResolution vec3(openfl_TextureSize, 0.)

uniform float iTime;
#define iChannel0 bitmap
uniform sampler2D iChannel1;
uniform sampler2D iChannel2;
uniform sampler2D iChannel3;
#define texture flixel_texture2D

uniform float greyscale;
uniform float strength;
uniform float size;
uniform bool followAlpha;
uniform float opacity;

vec4 flixel_texture2D(sampler2D bitmap, vec2 coord, float bias) {
	vec4 color = texture2D(bitmap, coord, bias);
	if (!hasTransform) return color;
	if (color.a == 0.0) return vec4(0.0);
	if (!hasColorTransform) return color * openfl_Alphav;

	color = vec4(color.rgb / color.a, color.a);
	mat4 m = mat4(0);
	m[0][0] = openfl_ColorMultiplierv.x;
	m[1][1] = openfl_ColorMultiplierv.y;
	m[2][2] = openfl_ColorMultiplierv.z;
	m[3][3] = openfl_ColorMultiplierv.w;
	color = clamp(openfl_ColorOffsetv + (color * m), 0.0, 1.0);

	if (color.a > 0.0)
		return vec4(color.rgb * color.a * openfl_Alphav, color.a * openfl_Alphav);

	return vec4(0.0);
}

uniform float iTimeDelta;
uniform float iFrameRate;
uniform int iFrame;
#define iChannelTime float[4](iTime, 0., 0., 0.)
#define iChannelResolution vec3[4](iResolution, vec3(0.), vec3(0.), vec3(0.))
uniform vec4 iMouse;
uniform vec4 iDate;

uniform float vertJerkOpt = 1.0;
uniform float vertMovementOpt = 1.0;
uniform float bottomStaticOpt = 1.0;
uniform float scalinesOpt = 1.0;
uniform float rgbOffsetOpt = 1.0;
uniform float horzFuzzOpt = 1.0;

vec3 mod289(vec3 x){ return x - floor(x*(1.0/289.0))*289.0; }
vec2 mod289(vec2 x){ return x - floor(x*(1.0/289.0))*289.0; }
vec3 permute(vec3 x){ return mod289(((x*34.0)+1.0)*x); }

float snoise(vec2 v){
	const vec4 C = vec4(0.2113248654,0.3660254038,-0.5773502692,0.0243902439);
	vec2 i = floor(v + dot(v, C.yy));
	vec2 x0 = v - i + dot(i, C.xx);
	vec2 i1 = (x0.x > x0.y) ? vec2(1.0,0.0) : vec2(0.0,1.0);
	vec4 x12 = x0.xyxy + C.xxzz;
	x12.xy -= i1;
	i = mod289(i);
	vec3 p = permute(permute(i.y + vec3(0.0,i1.y,1.0)) + i.x + vec3(0.0,i1.x,1.0));
	vec3 m = max(0.5 - vec3(dot(x0,x0),dot(x12.xy,x12.xy),dot(x12.zw,x12.zw)),0.0);
	m = m*m; m = m*m;
	vec3 x = 2.0*fract(p*C.www)-1.0;
	vec3 h = abs(x)-0.5;
	vec3 ox = floor(x+0.5);
	vec3 a0 = x-ox;
	m *= 1.792842914 - 0.8537347209*(a0*a0+h*h);
	vec3 g;
	g.x = a0.x*x0.x + h.x*x0.y;
	g.yz = a0.yz*x12.xz + h.yz*x12.yw;
	return 130.0*dot(m,g);
}

float staticV(vec2 uv){
	float sh = snoise(vec2(9.0,iTime*1.2+3.0))*0.3+5.0;
	float sa = snoise(vec2(1.0,iTime*1.2-6.0))*0.1+0.3;
	float ss = snoise(vec2(-9.75,iTime*0.6-3.0))*2.0+2.0;
	return (1.0-step(snoise(vec2(5.0*pow(iTime,2.0)+pow(uv.x*7.0,1.2),
	pow((mod(iTime,100.0)+100.0)*uv.y*0.3+3.0,sh))),sa))*ss;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord){
	vec2 uv = fragCoord.xy / iResolution.xy;
	vec4 baseColor = texture(iChannel0, uv);

	float fuzzOffset = snoise(vec2(iTime*15.0,uv.y*80.0))*0.003;
	float largeFuzzOffset = snoise(vec2(iTime,uv.y*25.0))*0.004;

	float vertMove = (1.0-step(snoise(vec2(iTime*0.2,8.0)),0.4))*vertMovementOpt;
	float jerk = (1.0-step(snoise(vec2(iTime*1.5,5.0)),0.6))*vertJerkOpt;
	float jerk2 = (1.0-step(snoise(vec2(iTime*5.5,5.0)),0.2))*vertJerkOpt;
	float yOffset = abs(sin(iTime)*4.0)*vertMove + jerk*jerk2*0.3;
	float y = mod(uv.y + yOffset, 1.0);

	float xOffset = (fuzzOffset + largeFuzzOffset) * horzFuzzOpt;

	float staticVal = 0.0;
	for(float i=-1.0;i<=1.0;i+=1.0){
		float d = i/200.0;
		staticVal += staticV(vec2(uv.x,uv.y+d))*(5.0/200.0-abs(d))*1.5;
	}
	staticVal *= bottomStaticOpt;

	float r = texture(iChannel0, vec2(uv.x+xOffset-0.01*rgbOffsetOpt,y)).r + staticVal;
	float g = texture(iChannel0, vec2(uv.x+xOffset,y)).g + staticVal;
	float b = texture(iChannel0, vec2(uv.x+xOffset+0.01*rgbOffsetOpt,y)).b + staticVal;

	vec3 color = vec3(r,g,b);
	color -= sin(uv.y*800.0)*0.04*scalinesOpt;

	float gray = dot(color, vec3(0.299,0.587,0.114));
	color = mix(color, vec3(gray), greyscale);

	vec4 effectColor = vec4(color, baseColor.a);

	if(size != 0.0 && strength != 0.0){
		float s = (size * strength) / 12.0;
		vec2 vuv = pow(sin(openfl_TextureCoordv*3.0), vec2(s));
		float vig = vuv.x * vuv.y;
		effectColor.rgb *= vig;
		if(!followAlpha) effectColor.a = mix(baseColor.a, 1.0, 1.0 - vig);
	}

	fragColor = mix(baseColor, effectColor, opacity);
}

void main(){
	mainImage(gl_FragColor, openfl_TextureCoordv * openfl_TextureSize);
}