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

const int MAX_MARCHING_STEPS = 50;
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

    p.z = mod(p.z, spacing) - spacing * 0.5;
    p.y = mod(p.y, spacing2) - spacing2 * 0.5;

    return sdBox(p,vec3(0.5,0.5 + 0.4 * camYauto,0.5),angleX+90.,angleY+180.,angleZ);
}

Surface scene2(vec3 p){
    float spacing = 1.0;
    float spacing2 = 2.0;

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

void main(){
    vec2 uv=(openfl_TextureCoordv.xy-0.5)*vec2(1.0,ASPECTRATIOINV);
    float animatedCamZ = camZ + iTime * 0.5 * animate;
    float camYauto = -0.5 * auto;
    float camZauto = 1.0 * auto;
    vec3 ro=vec3(camX + 0.0005,camY + camYauto,camZ + 0.5 + animatedCamZ + camZauto);

    vec3 rd=normalize(vec3(uv,-1.0));
    float camRotXauto = -90.0 * auto;
    float pitch=radians(camRotX + camRotXauto);
    float yaw=radians(camRotY);

    mat3 rot=rotateY(yaw)*rotateX(pitch);
    rd=rot*rd;

    Surface co=rayMarch(ro,rd);

    vec4 bg=vec4(0);
    vec4 col=co.sd>MAX_DIST?bg:co.col;
    col=mix(bg,col,strength);

    gl_FragColor=col;
}