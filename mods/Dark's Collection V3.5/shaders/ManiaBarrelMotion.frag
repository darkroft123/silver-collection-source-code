#pragma header

#define MAX_STEPS 100
#define MAX_DIST 100.
#define SURF_DIST .001

uniform float barrel;
uniform float zoom;
uniform bool doChroma;
uniform float angle;
uniform float iTime;

uniform float x;
uniform float y;

uniform float warp;
uniform float dist;

uniform float Xdirection;
uniform float Ydirection;
uniform vec3 rotation;

uniform bool repeatNormal;

uniform float motionBlur;

#define iResolution vec3(openfl_TextureSize,0.)
#define texture flixel_texture2D
#define iChannel0 bitmap

vec2 prevUV;

vec4 spectrum_offset_rgb(float t){
    if(!doChroma)return vec4(1.0);
    float t0=3.0*t-1.5;
    vec3 ret=clamp(vec3(-t0,1.0-abs(t0),t0),0.0,1.0);
    return vec4(ret,1.0);
}

vec2 brownConradyDistortion(vec2 uv,float distortion){
    uv=uv*2.0-1.0;
    float barrelDistortion1=0.1*distortion;
    float barrelDistortion2=-0.025*distortion;
    float r2=dot(uv,uv);
    uv*=1.0+barrelDistortion1*r2+barrelDistortion2*r2*r2;
    return uv*0.5+0.5;
}

vec2 distort(vec2 uv,float t,vec2 min_distort,vec2 max_distort){
    vec2 d=mix(min_distort,max_distort,t);
    return brownConradyDistortion(uv,75.0*d.x);
}

float nrand(vec2 n){
    return fract(sin(dot(n.xy,vec2(12.9898,78.233)))*43758.5453);
}

vec2 repeatUV(vec2 uv){
    if(repeatNormal){
        uv=fract(uv);
    }else{
        if((uv.x>1.0||uv.x<0.0)&&abs(mod(uv.x,2.0))>1.0)
            uv.x=(0.0-uv.x)+1.0;
        if((uv.y>1.0||uv.y<0.0)&&abs(mod(uv.y,2.0))>1.0)
            uv.y=(0.0-uv.y)+1.0;
        uv=fract(uv);
    }
    return clamp(uv,0.0,0.998);
}

vec4 render(vec2 uv){
    uv.x+=x;
    uv.y+=y;
    uv=repeatUV(uv);
    return texture(iChannel0,uv);
}

mat3 rotateX(float a){float c=cos(a),s=sin(a);return mat3(1,0,0,0,c,-s,0,s,c);}
mat3 rotateY(float a){float c=cos(a),s=sin(a);return mat3(c,0,s,0,1,0,-s,0,c);}
mat3 rotateZ(float a){float c=cos(a),s=sin(a);return mat3(c,-s,0,s,c,0,0,0,1);}

float plane(vec3 p,vec3 offset){return p.z;}
float GetDist(vec3 p){return plane(p,vec3(0.));}

float RayMarch(vec3 ro,vec3 rd){
    float dO=0.;
    for(int i=0;i<MAX_STEPS;i++){
        vec3 p=ro+rd*dO;
        float dS=GetDist(p);
        dO+=dS;
        if(dO>MAX_DIST||abs(dS)<SURF_DIST)break;
    }
    return dO;
}

vec3 GetRayDir(vec2 uv,vec3 p,vec3 l,float z){
    vec3 f=normalize(l-p),r=normalize(cross(vec3(0.,1.,0.),f)),u=cross(f,r);
    vec3 c=f*z,i=c+uv.x*r+uv.y*u;
    return normalize(i);
}

void main(){
    vec2 uv=openfl_TextureCoordv.xy;
    float aspect=iResolution.x/iResolution.y;

    vec2 originalUV=uv;

    uv-=0.5;
    uv.x=-uv.x;
    uv.y/=aspect;

    float rad=-radians(angle);
    mat2 rot=mat2(cos(rad),-sin(rad),sin(rad),cos(rad));
    uv=rot*uv;

    uv*=zoom;
    float len=length(uv);
    uv+=uv*(warp*len*len);

    uv.y*=aspect;
    uv+=0.5;

    vec3 ro=vec3(Xdirection,Ydirection,2.0);
    ro=ro*rotateX(rotation.x)*rotateY(rotation.y)*rotateZ(rotation.z);
    vec3 rd=GetRayDir(uv-vec2(0.5),ro,vec3(0.),1.0);

    float movement=length(uv-originalUV);

    vec4 col=vec4(0.0);

    int BLUR=20;

    if(motionBlur>0.0 && movement>0.0005){
        for(int i=0;i<BLUR;i++){
            float t=float(i)/float(BLUR-1);
            vec2 offsetUV=mix(originalUV,uv,t);

            vec3 rd2=GetRayDir(offsetUV-vec2(0.5),ro,vec3(0.),1.0);
            float d=RayMarch(ro,rd2);

            if(d<MAX_DIST){
                vec3 p=ro+rd2*d;
                vec2 tuv=vec2(p.x,p.y)*0.5+0.5;
                col+=render(tuv);
            }
        }
        col/=float(BLUR);
        col=mix(render(uv),col,motionBlur);
    }else{
        float d=RayMarch(ro,rd);
        if(d<MAX_DIST){
            vec3 p=ro+rd*d;
            vec2 tuv=vec2(p.x,p.y)*0.5+0.5;
            col=render(tuv);
        }
    }

    gl_FragColor=col;
}