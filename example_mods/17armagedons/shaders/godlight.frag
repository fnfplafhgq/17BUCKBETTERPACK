#pragma header

uniform float iTime;
uniform vec2 resolution;
uniform vec3 rayColor;

float rayStrength(vec2 raySource, vec2 rayRefDirection, vec2 coord, float seedA, float seedB, float speed)
{
    vec2 sourceToCoord = coord - raySource;
    float cosAngle = dot(normalize(sourceToCoord), rayRefDirection);

    return clamp(
        (0.45 + 0.15 * sin(cosAngle * seedA + iTime * speed)) +
        (0.30 + 0.20 * cos(-cosAngle * seedB + iTime * speed)),
        0.0,
        1.0
    ) *
    clamp(
        (resolution.x - length(sourceToCoord)) / resolution.x,
        0.5,
        1.0
    );
}

void main()
{
    vec2 uv = openfl_TextureCoordv;

    vec2 coord = vec2(
        uv.x * resolution.x,
        (1.0 - uv.y) * resolution.y
    );

    vec2 rayPos1 = vec2(
        resolution.x * 0.2,
        resolution.y * 1.5
    );

    vec2 rayRefDir1 = normalize(vec2(1.0, -0.116));

    vec2 rayPos2 = vec2(
        resolution.x * 0.3,
        resolution.y * 1.6
    );

    vec2 rayRefDir2 = normalize(vec2(1.0, 0.241));

    vec4 rays1 = vec4(1.0) *
        rayStrength(
            rayPos1,
            rayRefDir1,
            coord,
            36.2214,
            21.11349,
            1.5
        );

    vec4 rays2 = vec4(1.0) *
        rayStrength(
            rayPos2,
            rayRefDir2,
            coord,
            22.39910,
            18.0234,
            1.1
        );

	vec4 rays = rays1 * 0.5 + rays2 * 0.4;

	float brightness = 1.0 - coord.y / resolution.y;

	rays.rgb *= rayColor;

	float contrast = 2.0;
	rays.rgb = (rays.rgb - 0.5) * contrast + 0.5;
	rays.rgb = clamp(rays.rgb, 0.0, 1.0);

float spriteAlpha = flixel_texture2D(bitmap, uv).a;

rays.rgb *= spriteAlpha;
gl_FragColor = vec4(rays.rgb, spriteAlpha);
}