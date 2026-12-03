#version 440

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(binding = 1) uniform sampler2D colorSource;
layout(binding = 2) uniform sampler2D maskSource;

layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
};

void main() {
    vec4 color = texture(colorSource, qt_TexCoord0);
    vec4 mask  = texture(maskSource, qt_TexCoord0);
    fragColor = color * mask.a * qt_Opacity;
}