#pragma header

#define iResolution vec3(openfl_TextureSize, 0.0)
#define iChannel0 bitmap
#define texture flixel_texture2D

uniform float iTime;
uniform float strength;
uniform float angleX;
uniform float angleY;
uniform float angleZ;

uniform float camX;
uniform float camY;
uniform float camZ;
uniform float camRotX;
uniform float camRotY;
uniform float animate;
uniform float auto;

uniform vec4 iMouse;

const int MAX_MARCHING_STEPS = 20;
const float MIN_DIST = 0.0;
const float MAX_DIST = 10.0;
const float PRECISION = 0.001;
const float ASPECTRATIO = 1.77777;
const float ASPECTRATIOINV = 0.5625;

struct Surface {
    float sd;
    vec3 p;
    vec4 col;
};

mat3 rotateX(float t){
    float c=cos(t),s=sin(t);
    return mat3(1,0,0, 0,c,-s, 0,s,c);
}

mat3 rotateY(float t){
    float c=cos(t),s=sin(t);
    return mat3(c,0,s, 0,1,0, -s,0,c);
}

mat3 rotateZ(float t){
    float c=cos(t),s=sin(t);
    return mat3(c,-s,0, s,c,0, 0,0,1);
}

vec2 getCubeUV(vec3 p, vec3 s){
    vec3 a=abs(p);
    vec2 uv;
    if(a.x>=a.y&&a.x>=a.z){
        uv=vec2(p.z/s.z,p.y/s.y);
        if(p.x<0.) uv.x=-uv.x;
    }else if(a.y>=a.x&&a.y>=a.z){
        uv=vec2(p.x/s.x,p.z/s.z);
        if(p.y<0.) uv.y=-uv.y;
    }else{
        uv=vec2(p.x/s.x,p.y/s.y);
        if(p.z<0.) uv.x=-uv.x;
    }
    return uv*0.5+0.5;
}

Surface sdBox(vec3 p, vec3 s, float ax,float ay,float az){
    mat3 rot=rotateZ(radians(az))*rotateY(radians(ay))*rotateX(radians(ax));
    vec3 lp=p*rot;
    vec3 q=abs(lp)-s;
    float d=length(max(q,0.))+min(max(q.x,max(q.y,q.z)),0.);
    vec2 uv=getCubeUV(lp,s);
    vec4 col=flixel_texture2D(bitmap,uv);
    return Surface(d,lp,col);
}

Surface scene(vec3 p){
    float camYauto = -0.5 * auto;
    float spacing = 1.0;
    float spacing2 = 2.0 - camYauto * 0.01;

    float idZ = floor((p.z + spacing * 1.0) / spacing);
    if(mod(idZ,2.0) >= 1.0){
        p.z = -p.z;
    }

    p.z = mod(p.z, spacing) - spacing * 0.5;
    p.y = mod(p.y, spacing2) - spacing2 * 0.5;

    return sdBox(p,vec3(0.5,0.5 + 0.4 * camYauto,0.5),angleX+90.,angleY+180.,angleZ);
}

Surface scene2(vec3 p){
    float spacing = 1.0;
    float spacing2 = 2.0;

    float idZ = floor((p.z + spacing * 1.0) / spacing);
    if(mod(idZ,2.0) >= 1.0){
        p.z = -p.z;
    }

    p.z = mod(p.z, spacing) - spacing * 0.5;
    p.x = mod(p.x, spacing2) - spacing2 * 0.5;

    return sdBox(p,vec3(0.5),angleX+90.,angleY+180.,angleZ);
}

Surface sceneCombined(vec3 p){
    Surface s1 = scene(p);
    Surface s2 = scene2(p);
    if(s1.sd < s2.sd) return s1;
    return s2;
}

Surface rayMarch(vec3 ro,vec3 rd){
    float d=MIN_DIST;
    Surface h; h.sd=MAX_DIST; h.col=vec4(0);
    for(int i=0;i<MAX_MARCHING_STEPS;i++){
        vec3 p=ro+rd*d;
        Surface s = sceneCombined(p);
        if(s.sd<h.sd) h=s;
        d+=s.sd;
        if(s.sd<PRECISION||d>MAX_DIST) break;
    }
    h.sd=d;
    return h;
}

vec3 randomColor(float seed){
    float r = fract(sin(seed*12.9898+iTime*0.5)*43758.5453);
    float g = fract(sin(seed*78.233+iTime*0.3)*43758.5453);
    float b = fract(sin(seed*39.3467+iTime*0.7)*43758.5453);
    return vec3(r,g,b);
}

float speed = -10.0;
float frequency = 20.0;

void spin(inout vec2 pos){
    float angle = iTime - atan(length(pos)) * 3.0;
    pos.xy = vec2(
        pos.x * cos(angle) - pos.y * sin(angle),
        pos.y * cos(angle) + pos.x * sin(angle)
    );
}

float vDrop(vec2 uv,float t){
    uv.x = uv.x*128.0;
    float dx = fract(uv.x);
    uv.x = floor(uv.x);
    uv.y *= 0.05;
    float o=sin(uv.x*215.4);
    float s=cos(uv.x*33.1)*.3 +.7;
    float trail = mix(95.0,35.0,s);
    float yv = fract(uv.y + t*s + o) * trail;
    yv = 1.0/yv;
    yv = smoothstep(0.0,1.0,yv*yv);
    yv = sin(yv*3.14159)*(s*5.0);
    float d2 = sin(dx*3.14159);
    return yv*(d2*d2);
}

vec3 spiralEffect(vec2 fragCoord){
    vec2 pos = (fragCoord - iResolution.xy * 0.5) / iResolution.x;

    spin(pos);

    float angle = atan(pos.y, pos.x) / (2.0 * 3.14159);
    angle -= floor(angle);
    float rad = length(pos);

    float angleRnd = floor(angle * 256.0) + 1.0;
    float angleRnd1 = fract(angleRnd * fract(angleRnd * 0.7235) * 45.1);
    float angleRnd2 = fract(angleRnd * fract(angleRnd * 0.82657) * 13.724);

    float t1 = iTime * speed + angleRnd1 * frequency;
    float radDist = sqrt(angleRnd2);
    float adist = radDist / rad * 0.1;

    float dist = (t1 * 0.1 + adist);
    dist = abs(fract(dist) - 0.5);

    float spiralOutput = (1.0 / dist) * cos(0.7 * sin(iTime)) * adist / radDist / 30.0;

    vec3 spiralColor = randomColor(angleRnd*3.14);

    vec2 p = (fragCoord - 0.5 * iResolution.xy) / iResolution.y;
    float d = length(p)+0.1;
    p = vec2(atan(p.x, p.y) / 3.14159, 2.5 / d);

    float t2 = iTime * 0.4;

    vec3 dropsGray = vec3(0.6) * 0.5;

    dropsGray *= vDrop(p, t2);
    dropsGray += vec3(0.3) * vDrop(p, t2+0.33);
    dropsGray += vec3(0.3) * vDrop(p, t2+0.66);
    dropsGray *= (d*d);

    return spiralOutput * spiralColor + dropsGray;
}

void main(){
    vec2 uv = openfl_TextureCoordv.xy;
    vec2 fragCoord = uv * iResolution.xy;

    float animatedCamZ = camZ + -iTime * 0.5 * animate;
    float camYauto = -0.5 * auto;
    float camZauto = 1.0 * auto;

    vec3 ro = vec3(camX + 0.0005, camY + camYauto, camZ + 0.5 + animatedCamZ + camZauto);

    vec3 rd = normalize(vec3((uv - 0.5)*vec2(1.0,ASPECTRATIOINV), -1.0));

    float camRotXauto = -90.0 * auto;
    float pitch=radians(camRotX + camRotXauto);
    float yaw=radians(camRotY);

    mat3 rot=rotateY(yaw)*rotateX(pitch);
    rd=rot*rd;

    Surface co=rayMarch(ro,rd);

    vec4 bg=vec4(0.0);
    vec4 rayCol = co.sd>MAX_DIST ? bg : co.col;

    rayCol = mix(bg, rayCol, strength);

    vec3 spiral = spiralEffect(fragCoord);

    vec3 finalCol = rayCol.rgb + spiral * 0.5;

    gl_FragColor = vec4(finalCol, 1.0);
}