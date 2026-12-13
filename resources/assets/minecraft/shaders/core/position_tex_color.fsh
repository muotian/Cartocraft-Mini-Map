#version 330

// Can't moj_import in things used during startup, when resource packs don't exist.
// This is a copy of dynamicimports.glsl
layout(std140) uniform DynamicTransforms {
    mat4 ModelViewMat;
    vec4 ColorModulator;
    vec3 ModelOffset;
    mat4 TextureMat;
};

#moj_import <minecraft:globals.glsl>
#moj_import <minecraft:end_portal.glsl>

uniform sampler2D Sampler0;

in vec2 texCoord0;
in vec4 vertexColor;

out vec4 fragColor;

void main() {
    vec4 color = texture(Sampler0, texCoord0) * vertexColor;
    if (color.a == 0.0) {
        discard;
    }
    
    ivec4 iColor = ivec4(round(texture(Sampler0, texCoord0) * 255.0));
    if(iColor == ivec4(0, 0, 1, 252)) {
      color = vec4(end_portal_effect(ScreenSize, GameTime), 1.0);
    }

    fragColor = color * ColorModulator;
}