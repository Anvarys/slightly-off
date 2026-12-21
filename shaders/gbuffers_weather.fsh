#version 330 compatibility

#define WEATHER_COLOR_OFFSET 2 // [0 1 2 3 4 5 6 7 8 9 10]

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
	if (color.a < alphaTestRef) {
		discard;
	} else {
		color = vec4(
			color.r + sinTime*WEATHER_COLOR_OFFSET*0.02,
			color.g - sinTime*WEATHER_COLOR_OFFSET*0.02,
			color.b + cosTime*WEATHER_COLOR_OFFSET*0.02,
			color.a - cosTime*WEATHER_COLOR_OFFSET*0.02
		);
	}
}