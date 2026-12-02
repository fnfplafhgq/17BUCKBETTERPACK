#pragma header

uniform float iTime;
uniform float effectiveness;

void main()
{
    vec2 uv = openfl_TextureCoordv;

    if (effectiveness <= 0.001)
    {
        gl_FragColor = flixel_texture2D(bitmap, uv);
        return;
    }

    vec2 res = openfl_TextureSize;
    vec2 focus = uv - 0.5;

    float power = (20.0 + sin(iTime * 4.0) * 3.0)
                * effectiveness
                / res.x;

    vec4 color = flixel_texture2D(bitmap, uv);

    color += flixel_texture2D(
        bitmap,
        focus * (1.0 - power * 1.5) + 0.5
    );

    color += flixel_texture2D(
        bitmap,
        focus * (1.0 - power * 3.0) + 0.5
    );

    color += flixel_texture2D(
        bitmap,
        focus * (1.0 - power * 4.5) + 0.5
    );

    color += flixel_texture2D(
        bitmap,
        focus * (1.0 - power * 6.0) + 0.5
    );

    gl_FragColor = color * 0.2;
}