#version 120

uniform sampler2D gcolor;
varying vec2 texcoord;

void main() {
    vec3 col = texture2D(gcolor, texcoord).rgb;

    // natural color grading: more saturation, slightly warm tone
    float luma = dot(col, vec3(0.299, 0.587, 0.114));
    col = mix(vec3(luma), col, 1.15);            // saturation boost
    col = pow(col, vec3(0.96, 0.97, 0.99));      // gentle contrast lift
    col *= vec3(1.02, 1.0, 0.98);                // warm daylight tint

    gl_FragColor = vec4(col, 1.0);
}
