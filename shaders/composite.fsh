#version 330 compatibility
#define RENDER_COLOR_COORD_OFFSET 2 // [0 1 2 3 4 5 6 7 8 9 10]
#define RENDER_COORD_OFFSET 2 // [0 1 2 3 4 5 6 7 8 9 10]
#define SCREEN_COLOR_OFFSET 0 // [0 1 2 3 4 5 6 7 8 9 10]
#define SCREEN_SQUISH_X_AMPLITUDE 0.5 // [0.5 1 2 3 4 5 6 7 8 9 10]
#define SCREEN_SQUISH_Y_AMPLITUDE 0.5 // [0.5 1 2 3 4 5 6 7 8 9 10]
#define SCREEN_SQUISH_X_TYPE 1 // [0 1 2 3]
#define SCREEN_SQUISH_Y_TYPE 2 // [0 1 2 3]
#define RGB_CHANNEL_DEPTH 8.0 // [1.0 1.1 1.2 1.3 1.4 1.5 1.6 1.7 1.8 1.9 2.0 2.1 2.2 2.3 2.4 2.5 2.6 2.7 2.8 2.9 3.0 3.1 3.2 3.3 3.4 3.5 3.6 3.7 3.8 3.9 4.0 4.1 4.2 4.3 4.4 4.5 4.6 4.7 4.8 4.9 5.0 5.1 5.2 5.3 5.4 5.5 5.6 5.7 5.8 5.9 6.0 6.1 6.2 6.3 6.4 6.5 6.6 6.7 6.8 6.9 7.0 7.1 7.2 7.3 7.4 7.5 7.6 7.7 7.8 7.9 8.0]
#define RED_CHANNEL_DEPTH 8.0 // [1.0 1.1 1.2 1.3 1.4 1.5 1.6 1.7 1.8 1.9 2.0 2.1 2.2 2.3 2.4 2.5 2.6 2.7 2.8 2.9 3.0 3.1 3.2 3.3 3.4 3.5 3.6 3.7 3.8 3.9 4.0 4.1 4.2 4.3 4.4 4.5 4.6 4.7 4.8 4.9 5.0 5.1 5.2 5.3 5.4 5.5 5.6 5.7 5.8 5.9 6.0 6.1 6.2 6.3 6.4 6.5 6.6 6.7 6.8 6.9 7.0 7.1 7.2 7.3 7.4 7.5 7.6 7.7 7.8 7.9 8.0]
#define GREEN_CHANNEL_DEPTH 8.0 // [1.0 1.1 1.2 1.3 1.4 1.5 1.6 1.7 1.8 1.9 2.0 2.1 2.2 2.3 2.4 2.5 2.6 2.7 2.8 2.9 3.0 3.1 3.2 3.3 3.4 3.5 3.6 3.7 3.8 3.9 4.0 4.1 4.2 4.3 4.4 4.5 4.6 4.7 4.8 4.9 5.0 5.1 5.2 5.3 5.4 5.5 5.6 5.7 5.8 5.9 6.0 6.1 6.2 6.3 6.4 6.5 6.6 6.7 6.8 6.9 7.0 7.1 7.2 7.3 7.4 7.5 7.6 7.7 7.8 7.9 8.0]
#define BLUE_CHANNEL_DEPTH 8.0 // [1.0 1.1 1.2 1.3 1.4 1.5 1.6 1.7 1.8 1.9 2.0 2.1 2.2 2.3 2.4 2.5 2.6 2.7 2.8 2.9 3.0 3.1 3.2 3.3 3.4 3.5 3.6 3.7 3.8 3.9 4.0 4.1 4.2 4.3 4.4 4.5 4.6 4.7 4.8 4.9 5.0 5.1 5.2 5.3 5.4 5.5 5.6 5.7 5.8 5.9 6.0 6.1 6.2 6.3 6.4 6.5 6.6 6.7 6.8 6.9 7.0 7.1 7.2 7.3 7.4 7.5 7.6 7.7 7.8 7.9 8.0]
#define MIN_RED_CHANNEL_DEPTH 3.0 // [1.0 1.1 1.2 1.3 1.4 1.5 1.6 1.7 1.8 1.9 2.0 2.1 2.2 2.3 2.4 2.5 2.6 2.7 2.8 2.9 3.0 3.1 3.2 3.3 3.4 3.5 3.6 3.7 3.8 3.9 4.0 4.1 4.2 4.3 4.4 4.5 4.6 4.7 4.8 4.9 5.0 5.1 5.2 5.3 5.4 5.5 5.6 5.7 5.8 5.9 6.0 6.1 6.2 6.3 6.4 6.5 6.6 6.7 6.8 6.9 7.0 7.1 7.2 7.3 7.4 7.5 7.6 7.7 7.8 7.9 8.0]
#define MIN_GREEN_CHANNEL_DEPTH 3.0 // [1.0 1.1 1.2 1.3 1.4 1.5 1.6 1.7 1.8 1.9 2.0 2.1 2.2 2.3 2.4 2.5 2.6 2.7 2.8 2.9 3.0 3.1 3.2 3.3 3.4 3.5 3.6 3.7 3.8 3.9 4.0 4.1 4.2 4.3 4.4 4.5 4.6 4.7 4.8 4.9 5.0 5.1 5.2 5.3 5.4 5.5 5.6 5.7 5.8 5.9 6.0 6.1 6.2 6.3 6.4 6.5 6.6 6.7 6.8 6.9 7.0 7.1 7.2 7.3 7.4 7.5 7.6 7.7 7.8 7.9 8.0]
#define MIN_BLUE_CHANNEL_DEPTH 3.0 // [1.0 1.1 1.2 1.3 1.4 1.5 1.6 1.7 1.8 1.9 2.0 2.1 2.2 2.3 2.4 2.5 2.6 2.7 2.8 2.9 3.0 3.1 3.2 3.3 3.4 3.5 3.6 3.7 3.8 3.9 4.0 4.1 4.2 4.3 4.4 4.5 4.6 4.7 4.8 4.9 5.0 5.1 5.2 5.3 5.4 5.5 5.6 5.7 5.8 5.9 6.0 6.1 6.2 6.3 6.4 6.5 6.6 6.7 6.8 6.9 7.0 7.1 7.2 7.3 7.4 7.5 7.6 7.7 7.8 7.9 8.0]
#define RED_CHANNEL_DEPTH_CHANGE_IN_TIME
#define BLUE_CHANNEL_DEPTH_CHANGE_IN_TIME
#define GREEN_CHANNEL_DEPTH_CHANGE_IN_TIME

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



	float d = exp2(RGB_CHANNEL_DEPTH) - 1.0;
	color = vec4(round(color.rgb * d) / d, color.a);

	float redChannelDepth = RED_CHANNEL_DEPTH;
	float greenChannelDepth = GREEN_CHANNEL_DEPTH;
	float blueChannelDepth = BLUE_CHANNEL_DEPTH;

	#ifdef RED_CHANNEL_DEPTH_CHANGE_IN_TIME
	float centerRed = abs(RED_CHANNEL_DEPTH + MIN_RED_CHANNEL_DEPTH)/2;
	redChannelDepth = centerRed + sinTime * abs(RED_CHANNEL_DEPTH-centerRed);
	#endif

	#ifdef GREEN_CHANNEL_DEPTH_CHANGE_IN_TIME
	float centerGreen = abs(GREEN_CHANNEL_DEPTH + MIN_GREEN_CHANNEL_DEPTH)/2;
	greenChannelDepth = centerGreen - cosTime * abs(GREEN_CHANNEL_DEPTH-centerGreen);
	#endif

	#ifdef BLUE_CHANNEL_DEPTH_CHANGE_IN_TIME
	float centerBlue = abs(BLUE_CHANNEL_DEPTH + MIN_BLUE_CHANNEL_DEPTH)/2;
	blueChannelDepth = centerBlue + cosTime * abs(BLUE_CHANNEL_DEPTH-centerBlue);
	#endif

	d = exp2(redChannelDepth) - 1.0;
	color.r = round(color.r * d) / d;

	d = exp2(greenChannelDepth) - 1.0;
	color.g = round(color.g * d) / d;

	d = exp2(blueChannelDepth) - 1.0;
	color.b = round(color.b * d) / d;
}