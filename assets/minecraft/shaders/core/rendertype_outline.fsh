#version 150

#moj_import <fog.glsl>

uniform sampler2D Sampler0;

uniform vec4 ColorModulator;

in vec4 vertexColor;
in vec2 texCoord0;

out vec4 fragColor;

void main() {
    vec4 color = texture(Sampler0, texCoord0);
    if (color.a == 0.0) {
        discard;
    }

    fragColor = vec4(ColorModulator.rgb * vertexColor.rgb, ColorModulator.a);

    if(check_rgb(vertexColor.rgb, vec3(0.0, 0.0, 168.0) / 255.0)){//dark_blue
        fragColor = vec4(ColorModulator.rgb * vec3(113.0, 105.0, 190.0)/255.0, ColorModulator.a);
    }else if(check_rgb(vertexColor.rgb, vec3(0.0, 168.0, 168.0) / 255.0)){//dark_aqua
        fragColor = vec4(ColorModulator.rgb * vec3(123.0, 166.0, 251.0)/255.0, ColorModulator.a);
    }
}
