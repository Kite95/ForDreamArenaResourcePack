#version 150

#moj_import <fog.glsl>

uniform sampler2D Sampler0;

uniform vec4 ColorModulator;
uniform float FogStart;
uniform float FogEnd;
uniform vec4 FogColor;

in float vertexDistance;
in vec4 vertexColor;
in vec4 vertexColor0;
in vec2 texCoord0;

out vec4 fragColor;

bool check_float(float textureAlpha, float targetAlpha) {
	
	float targetLess = targetAlpha - 0.01;
	float targetMore = targetAlpha + 0.01;
	return (textureAlpha > targetLess && textureAlpha < targetMore);
	
}

#define isShadow(a) a.r == 0.243194796 && a.g == 0.242237327 && a.b == 0.240322410

void main() {
    vec4 color = texture(Sampler0, texCoord0) * vertexColor * vertexColor0 * ColorModulator;
    if(color.a < 0.01) discard;

    if(check_float(vertexColor.r,0.0/255.0) && check_float(vertexColor.g,0.0/255.0) && check_float(vertexColor.b,168.0/255.0)){
        color = texture(Sampler0, texCoord0) * vec4(89.0, 83.0, 147.0, 255.0)/255.0 * vertexColor0 * ColorModulator;
    }else if(check_float(vertexColor.r,0.0/255.0) && check_float(vertexColor.g,168.0/255.0) && check_float(vertexColor.b,168.0/255.0)){
        color = texture(Sampler0, texCoord0) * vec4(123.0, 166.0, 251.0, 255.0)/255.0 * vertexColor0 * ColorModulator;
    }
    
    fragColor = linear_fog(color, vertexDistance, FogStart, FogEnd, FogColor);
    
    if(isShadow(fragColor)) discard;
}
