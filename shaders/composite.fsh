#version 330 compatibility
#define TEXTURE_COLOR_COORD_OFFSET 2 // [0 1 2 3 4 5 6 7 8 9 10]
#define TEXTURE_COORD_OFFSET 2 // [0 1 2 3 4 5 6 7 8 9 10]
#define MOVE_IN_TIME

uniform float frameTimeCounter;

uniform sampler2D colortex0;

in vec2 texcoord;

/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 color;

vec3 truncateDepth(vec3 value) {
	return floor(value * 256.0 / 8.0) / 32.0;
}

void main() {
	float textureColorCoordOffset = TEXTURE_COLOR_COORD_OFFSET * 0.0005;
	float textureCoordOffset = TEXTURE_COORD_OFFSET * 0.0005;

	#ifdef MOVE_IN_TIME
	float sinTime = sin(frameTimeCounter);
	float cosTime = sin(frameTimeCounter);
	vec2 textureCoordOffsetVec = vec2(-textureCoordOffset * cosTime, -textureCoordOffset * sinTime);
	#else
	float sinTime = 1;
	float cosTime = 1;
	vec2 textureCoordOffsetVec = vec2(0,0);
	#endif

	color = vec4(
			texture(colortex0, texcoord + vec2(sinTime*textureColorCoordOffset, 0) + textureCoordOffsetVec).r,
			texture(colortex0, texcoord + vec2(0, cosTime*textureColorCoordOffset) + textureCoordOffsetVec).g,
			texture(colortex0, texcoord + vec2(-cosTime, 2*sinTime)*textureColorCoordOffset + textureCoordOffsetVec).b,
		1.0
	);
}