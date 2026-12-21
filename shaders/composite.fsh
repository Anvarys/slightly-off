#version 330 compatibility
#define RENDER_COLOR_COORD_OFFSET 2 // [0 1 2 3 4 5 6 7 8 9 10]
#define RENDER_COORD_OFFSET 2 // [0 1 2 3 4 5 6 7 8 9 10]
#define SCREEN_COLOR_OFFSET 2 // [0 1 2 3 4 5 6 7 8 9 10]

uniform float frameTimeCounter;

uniform sampler2D colortex0;

in vec2 texcoord;

/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 color;

void main() {
	float renderColorCoordOffset = RENDER_COLOR_COORD_OFFSET * 0.0005;
	float renderCoordOffset = RENDER_COORD_OFFSET * 0.0005;

	float sinTime = sin(frameTimeCounter);
	float cosTime = sin(frameTimeCounter);
	vec2 renderCoordOffsetVec = vec2(-renderCoordOffset * cosTime, -renderCoordOffset * sinTime);

	color = vec4(
			texture(colortex0, texcoord + vec2(sinTime*renderColorCoordOffset, 0) + renderCoordOffsetVec).r,
			texture(colortex0, texcoord + vec2(0, cosTime*renderColorCoordOffset) + renderCoordOffsetVec).g,
			texture(colortex0, texcoord + vec2(-cosTime, 2*sinTime)*renderColorCoordOffset + renderCoordOffsetVec).b,
		1.0
	);

	float xCenter = texcoord.x < 0.5 ? 1-texcoord.x : texcoord.x;
	float yCenter = texcoord.y < 0.5 ? 1-texcoord.y : texcoord.y;
	
	color.r -= xCenter * yCenter * sin(frameTimeCounter*2) * 0.02 * SCREEN_COLOR_OFFSET;
	color.g += xCenter * yCenter * cosTime * 0.02 * SCREEN_COLOR_OFFSET;
	color.b -= xCenter * yCenter * cosTime * 0.02 * SCREEN_COLOR_OFFSET;
}