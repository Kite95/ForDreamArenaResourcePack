#version 330

#moj_import <minecraft:fog.glsl>
#moj_import <minecraft:dynamictransforms.glsl>
#moj_import <minecraft:color_swap.glsl>

uniform sampler2D Sampler0;

in float sphericalVertexDistance;
in float cylindricalVertexDistance;
in vec4 vertexColor;
in vec4 vertexColor0;
in vec2 texCoord0;

out vec4 fragColor;

void main() {
    vec4 texel = texture(Sampler0, texCoord0).rrrr;
    vec3 swapped;
    vec4 color;
    if (try_swap(vertexColor.rgb, swapped)) {
        color = texel * vec4(swapped, vertexColor.a) * vertexColor0 * ColorModulator;
    } else {
        color = texel * vertexColor * vertexColor0 * ColorModulator;
    }
    if (color.a < 0.1) {
        discard;
    }
    fragColor = apply_fog(color, sphericalVertexDistance, cylindricalVertexDistance, FogEnvironmentalStart, FogEnvironmentalEnd, FogRenderDistanceStart, FogRenderDistanceEnd, FogColor);
}
