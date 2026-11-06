#version 330

#moj_import <minecraft:dynamictransforms.glsl>
#moj_import <minecraft:color_swap.glsl>

uniform sampler2D Sampler0;

in vec4 vertexColor;
in vec2 texCoord0;

out vec4 fragColor;

void main() {
    vec4 color = texture(Sampler0, texCoord0);
    if (color.a == 0.0) {
        discard;
    }

    vec3 swapped;
    vec3 rgb = try_swap(vertexColor.rgb, swapped) ? swapped : vertexColor.rgb;
    fragColor = vec4(ColorModulator.rgb * rgb, ColorModulator.a);
}
