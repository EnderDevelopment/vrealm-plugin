#version 120

varying vec2 texcoord;
varying vec4 color;
varying float dist;

void main() {
    gl_Position = ftransform();
    texcoord = (gl_MultiTexCoord0).xy;
    color = gl_Color;
    vec4 viewPos = gl_ModelViewMatrix * gl_Vertex;
    dist = length(viewPos.xyz);
}
