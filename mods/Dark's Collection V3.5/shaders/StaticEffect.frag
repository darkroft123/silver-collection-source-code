 #pragma header
            
        uniform float iTime;
        uniform float strength;

        void main()
        {	 
            // Calculate the fragment UV coordinates
            vec2 uv = openfl_TextureCoordv.xy;
          
            // Sample the texture
            vec4 col = flixel_texture2D(bitmap, uv);
          
            // Generate a random value for the fragment
            float x = (uv.x + 4.0) * (uv.y + 4.0) * (iTime * 10.0);
            vec4 grain = vec4(mod((mod(x, 13.0) + 1.0) * (mod(x, 123.0) + 1.0), 0.01) - 0.005) * strength;
          
            // Add the noise to the original texture color
            gl_FragColor = col + grain;
        }