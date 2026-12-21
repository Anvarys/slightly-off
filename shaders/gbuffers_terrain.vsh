#version 330 compatibility

#define BLOCK_TEXTURES_SHIFT 1 // [0 1 2 3 4 5 6 7 8 9 10]
#define BLOCK_TEXTURES_SHIFT_AXIS 0 // [0 1 2]

uniform float frameTimeCounter;

out vec2 lmcoord;
out vec2 texcoord;
out vec4 glcolor;

void main() {
	float sinTime = sin(frameTimeCounter);
	float cosTime = cos(frameTimeCounter);

	gl_Position = ftransform();
	texcoord = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy;
	lmcoord = (gl_TextureMatrix[1] * gl_MultiTexCoord1).xy;

	#if BLOCK_TEXTURES_SHIFT_AXIS == 0 || BLOCK_TEXTURES_SHIFT_AXIS == 1
	texcoord.x += sinTime * 0.0001 * pow(10,(BLOCK_TEXTURES_SHIFT-1)/2.5);
	#endif
	#if BLOCK_TEXTURES_SHIFT_AXIS == 0 || BLOCK_TEXTURES_SHIFT_AXIS == 2
	texcoord.y += cosTime * 0.0001 * pow(10,(BLOCK_TEXTURES_SHIFT-1)/2.5);
	#endif

	glcolor = gl_Color;
}