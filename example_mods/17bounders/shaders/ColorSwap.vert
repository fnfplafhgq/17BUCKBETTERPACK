attribute float openfl_Alpha;
attribute vec4 openfl_Position;
attribute vec2 openfl_TextureCoord;

attribute float alpha;
attribute vec4 colorMultiplier;
attribute vec4 colorOffset;

varying float openfl_Alphav;
varying vec4 openfl_ColorMultiplierv;
varying vec4 openfl_ColorOffsetv;
varying vec2 openfl_TextureCoordv;
varying vec4 vOutlineH;
varying vec4 vOutlineV;

uniform mat4 openfl_Matrix;
uniform vec2 openfl_TextureSize;

void main(void)
{
	vec2 texel = 3.0 / openfl_TextureSize;

	openfl_TextureCoordv = openfl_TextureCoord;
	vOutlineH = openfl_TextureCoord.xyxy + vec4(texel.x, 0.0, -texel.x, 0.0);
	vOutlineV = openfl_TextureCoord.xyxy + vec4(0.0, texel.y, 0.0, -texel.y);

	openfl_Alphav = openfl_Alpha * alpha;
	openfl_ColorOffsetv = colorOffset / 255.0;
	openfl_ColorMultiplierv = colorMultiplier;

	gl_Position = openfl_Matrix * openfl_Position;
}
