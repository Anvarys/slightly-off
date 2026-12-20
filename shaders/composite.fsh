#version 330 compatibility

uniform sampler2D colortex0;

in vec2 texcoord;

/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 color;

vec3 truncateDepth(vec3 value) {
	return floor(value * 256.0 / 8.0) / 32.0;
}

void main() {
	color = vec4(
		truncateDepth(vec3(
			texture(colortex0, texcoord).r,
			texture(colortex0, texcoord + 0.001).g,
			texture(colortex0, texcoord - 0.001).b)),
		1.0
	);
}