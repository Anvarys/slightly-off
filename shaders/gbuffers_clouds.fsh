#version 330 compatibility

#define CLOUDS_COLOR_OFFSET 2 // [0 1 2 3 4 5 6 7 8 9 10]

uniform sampler2D gtexture;
uniform float frameTimeCounter;
uniform float alphaTestRef = 0.1;

in vec2 texcoord;
in vec4 glcolor;

/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 color;

void main() {
	color = texture(gtexture, texcoord) * glcolor;

	float sinTime = sin(frameTimeCounter);
	float cosTime = sin(frameTimeCounter);

	color = vec4(
		color.r + 0.01 * cosTime * CLOUDS_COLOR_OFFSET,
		color.g - 0.01 * cosTime * CLOUDS_COLOR_OFFSET,
		color.b + 0.01 * sinTime * CLOUDS_COLOR_OFFSET,
		color.a + sinTime * 0.03 * CLOUDS_COLOR_OFFSET
	);
	if (color.a < alphaTestRef) {
		discard;
	}
}