#pragma header

uniform float strength;  
uniform float invertPow;  

void main()
{
    vec2 uv = openfl_TextureCoordv;
    vec4 col = flixel_texture2D(bitmap, uv);

    vec3 inverted = pow(vec3(1.0) - col.rgb, vec3(invertPow));

    float adjustedStrength = clamp(strength * 1.5, 0.0, 1.0);

    vec3 finalColor = mix(col.rgb, inverted, adjustedStrength);

    gl_FragColor = vec4(finalColor, col.a);
}