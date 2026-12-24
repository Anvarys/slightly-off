#version 330 compatibility
#define RENDER_COLOR_COORD_OFFSET 2 // [0 1 2 3 4 5 6 7 8 9 10]
#define RENDER_COORD_OFFSET 2 // [0 1 2 3 4 5 6 7 8 9 10]
#define SCREEN_COLOR_OFFSET 0 // [0 1 2 3 4 5 6 7 8 9 10]
#define SCREEN_SQUISH_X_AMPLITUDE 0.5 // [0.5 1 2 3 4 5 6 7 8 9 10]
#define SCREEN_SQUISH_Y_AMPLITUDE 0.5 // [0.5 1 2 3 4 5 6 7 8 9 10]
#define SCREEN_SQUISH_X_TYPE 1 // [0 1 2 3]
#define SCREEN_SQUISH_Y_TYPE 2 // [0 1 2 3]

uniform float frameTimeCounter;

uniform sampler2D colortex0;

in vec2 texcoord;

/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 color;

void main() {
	float renderColorCoordOffset = RENDER_COLOR_COORD_OFFSET * 0.0005;
	float renderCoordOffset = RENDER_COORD_OFFSET * 0.0005;

	float sinTime = sin(frameTimeCounter);
	float cosTime = cos(frameTimeCounter);
	vec2 renderCoordOffsetVec = vec2(-renderCoordOffset * cosTime, -renderCoordOffset * sinTime);

	vec2 coord = texcoord;

	float x = coord.x * 2.0 - 1.0;
	#if SCREEN_SQUISH_X_TYPE == 1
	x = sign(x) * pow(abs(x), 1.0 - SCREEN_SQUISH_X_AMPLITUDE * 0.08);
	#elif SCREEN_SQUISH_X_TYPE == 2
	x = sign(x) * pow(abs(x), 1.0 + SCREEN_SQUISH_X_AMPLITUDE * 0.08);
	#elif SCREEN_SQUISH_X_TYPE == 3
	x = sign(x) * pow(abs(x), 1.0 + SCREEN_SQUISH_X_AMPLITUDE * 0.08 * sinTime);
	#endif
	coord.x = x * 0.5 + 0.5;

	float y = coord.y * 2.0 - 1.0;
	#if SCREEN_SQUISH_Y_TYPE == 1
	y = sign(y) * pow(abs(y), 1.0 - SCREEN_SQUISH_Y_AMPLITUDE * 0.08);
	#elif SCREEN_SQUISH_Y_TYPE == 2
	y = sign(y) * pow(abs(y), 1.0 + SCREEN_SQUISH_Y_AMPLITUDE * 0.08);
	#elif SCREEN_SQUISH_Y_TYPE == 3
	y = sign(y) * pow(abs(y), 1.0 + SCREEN_SQUISH_Y_AMPLITUDE * 0.08 * cosTime);
	#endif
	coord.y = y * 0.5 + 0.5;

	color = vec4(
			texture(colortex0, coord + vec2(sinTime*renderColorCoordOffset, 0) + renderCoordOffsetVec).r,
			texture(colortex0, coord + vec2(0, cosTime*renderColorCoordOffset) + renderCoordOffsetVec).g,
			texture(colortex0, coord + vec2(-cosTime, sinTime)*renderColorCoordOffset + renderCoordOffsetVec).b,
		1.0
	);

	float xCenter = coord.x < 0.5 ? 1-coord.x : coord.x;
	float yCenter = coord.y < 0.5 ? 1-coord.y : coord.y;
	
	color.r -= xCenter * yCenter * sin(frameTimeCounter*2) * 0.02 * SCREEN_COLOR_OFFSET;
	color.g += xCenter * yCenter * cosTime * 0.02 * SCREEN_COLOR_OFFSET;
	color.b -= xCenter * yCenter * cosTime * 0.02 * SCREEN_COLOR_OFFSET;
}