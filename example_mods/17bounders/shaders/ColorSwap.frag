varying float openfl_Alphav;
varying vec4 openfl_ColorMultiplierv;
varying vec4 openfl_ColorOffsetv;
varying vec2 openfl_TextureCoordv;
varying vec4 vOutlineH;
varying vec4 vOutlineV;

uniform sampler2D bitmap;

uniform bool hasTransform;
uniform bool hasColorTransform;

uniform vec3 uTime;
uniform bool awesomeOutline;

vec4 flixel_texture2D(sampler2D bitmap, vec2 coord)
{
	vec4 color = texture2D(bitmap, coord);

	if (!hasTransform)
	{
		return color;
	}

	if (color.a == 0.0)
	{
		return vec4(0.0);
	}

	if (!hasColorTransform)
	{
		return color * openfl_Alphav;
	}

	color = clamp(openfl_ColorOffsetv + vec4(color.rgb / color.a, color.a) * openfl_ColorMultiplierv, 0.0, 1.0);
	return vec4(color.rgb * color.a, color.a) * openfl_Alphav;
}

vec3 rgb2hsv(vec3 c)
{
	vec4 K = vec4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
	vec4 p = mix(vec4(c.bg, K.wz), vec4(c.gb, K.xy), step(c.b, c.g));
	vec4 q = mix(vec4(p.xyw, c.r), vec4(c.r, p.yzx), step(p.x, c.r));

	float d = q.x - min(q.w, q.y);
	float e = 1.0e-10;
	return vec3(abs(q.z + (q.w - q.y) / (6.0 * d + e)), d / (q.x + e), q.x);
}

vec3 hsv2rgb(vec3 c)
{
	vec4 K = vec4(1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0);
	vec3 p = abs(fract(c.xxx + K.xyz) * 6.0 - K.www);
	return c.z * mix(K.xxx, clamp(p - K.xxx, 0.0, 1.0), c.y);
}

void main()
{
	vec4 color = flixel_texture2D(bitmap, openfl_TextureCoordv);

	if (color.a > 0.0 && (uTime.x != 0.0 || uTime.y != 0.0 || uTime.z != 0.0))
	{
		vec3 hsv = rgb2hsv(color.rgb);
		hsv.x += uTime.x;
		hsv.y = clamp(hsv.y + uTime.y, 0.0, 1.0);
		hsv.z *= 1.0 + uTime.z;
		color.rgb = hsv2rgb(hsv);
	}

	if (awesomeOutline && color.a <= 0.5)
	{
		float neighbors = texture2D(bitmap, vOutlineH.xy).a
			+ texture2D(bitmap, vOutlineH.zw).a
			+ texture2D(bitmap, vOutlineV.xy).a
			+ texture2D(bitmap, vOutlineV.zw).a;

		if (neighbors * (hasTransform ? openfl_Alphav : 1.0) > 0.0)
		{
			color = vec4(1.0);
		}
	}

	gl_FragColor = color;
}
