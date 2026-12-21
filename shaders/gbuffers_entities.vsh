#version 330 compatibility

#define ENTITY_TEXTURES_SHIFT 1 // [0 1 2 3 4 5 6 7 8 9 10]
#define ENTITY_TEXTURES_SHIFT_AXIS 0 // [0 1 2]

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

	#if ENTITY_TEXTURES_SHIFT != 0
	#if ENTITY_TEXTURES_SHIFT_AXIS == 0 || ENTITY_TEXTURES_SHIFT_AXIS == 1 
	texcoord.x += cosTime * 0.001 * pow(10,ENTITY_TEXTURES_SHIFT/2.5);
	#endif
	#if ENTITY_TEXTURES_SHIFT_AXIS == 0 || ENTITY_TEXTURES_SHIFT_AXIS == 2
	texcoord.y += sinTime * 0.001 * pow(10,ENTITY_TEXTURES_SHIFT/2.5);
	#endif
	#endif

	glcolor = gl_Color;
}