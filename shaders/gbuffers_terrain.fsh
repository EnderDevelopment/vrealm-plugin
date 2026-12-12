#version 120

uniform sampler2D gtexture;

varying vec2 texcoord;
varying vec4 color;
varying float dist;

void main() {
    vec4 tex = texture2D(gtexture, texcoord) * color;

    // smooth realistic fog
    float fog = clamp((dist - gl_Fog.start) / max(gl_Fog.end - gl_Fog.start, 0.001), 0.0, 1.0);
    fog = fog * fog * (3.0 - 2.0 * fog); // smoothstep
    tex.rgb = mix(tex.rgb, gl_Fog.color.rgb, fog * 0.9);

    if (tex.a < 0.1) discard;
    gl_FragData[0] = tex;
}
