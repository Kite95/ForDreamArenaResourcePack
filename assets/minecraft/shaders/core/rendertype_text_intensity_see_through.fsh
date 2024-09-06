#version 150

#moj_import <fog.glsl>

uniform sampler2D Sampler0;

uniform vec4 ColorModulator;

in vec4 vertexColor;
in vec2 texCoord0;

out vec4 fragColor;

void main() {
    vec4 color = texture(Sampler0, texCoord0).rrrr * vertexColor;
    if (color.a < 0.1) {
        discard;
    }

    if(check_rgb(vertexColor.rgb, vec3(0.0, 0.0, 168.0) / 255.0)){//dark_blue
        color = texture(Sampler0, texCoord0).rrrr * vec4(113.0, 105.0, 190.0, 255.0)/255.0;
    }else if(check_rgb(vertexColor.rgb, vec3(0.0, 168.0, 168.0) / 255.0)){//dark_aqua
        color = texture(Sampler0, texCoord0).rrrr * vec4(123.0, 166.0, 251.0, 255.0)/255.0;
    }

    fragColor = color * ColorModulator;
}
