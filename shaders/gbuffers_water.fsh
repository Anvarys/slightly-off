#version 330 compatibility

#define WATER_COLOR_OFFSET 10 // [0 1 2 3 4 5 6 7 8 9 10]

uniform float frameTimeCounter;
uniform sampler2D lightmap;
uniform sampler2D gtexture;

uniform float alphaTestRef = 0.1;

in vec2 lmcoord;
in vec2 texcoord;
in vec4 glcolor;

/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 color;

void main() {
	float sinTime = sin(frameTimeCounter);
	float cosTime = cos(frameTimeCounter);

	color = texture(gtexture, texcoord) * glcolor;
	color *= texture(lightmap, lmcoord);
	color.rgb = vec3(
		color.r - sinTime * 0.02 * WATER_COLOR_OFFSET,
		color.g - cosTime * 0.02 * WATER_COLOR_OFFSET,
		color.b + sinTime * 0.02 * WATER_COLOR_OFFSET
	);
	if (color.a < alphaTestRef) {
		discard;
	}
}