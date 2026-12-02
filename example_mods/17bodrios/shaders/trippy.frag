#pragma header

uniform float iTime;
uniform float darkness;
uniform float intensity;

float wave(vec2 uv, float d, float o)
{
    float w = 0.5 + sin(o + uv.y * 3.0) * 0.3;
    return (1.0 - smoothstep(0.0, d, abs(uv.x - w))) * darkness;
}

void main()
{
    vec2 uv = openfl_TextureCoordv;
    vec4 color = flixel_texture2D(bitmap, uv);

    if (darkness <= 0.001 || intensity <= 0.001)
    {
        gl_FragColor = color;
        return;
    }

    float t = iTime * 1.6;

    float d = 0.05 + abs(sin(t * 0.2)) * 0.15;

    float r = wave(uv + vec2(d * 0.25, 0.0), d, sin(t));
    float g = wave(uv - vec2(0.015, 0.005), d, t * 2.0);
    float b = wave(uv - vec2(d * 0.5, 0.015), d, t);

    vec3 effect = vec3(r, g, b);

    float amount = darkness * 0.5;

    gl_FragColor = clamp(
        color + vec4(effect * amount, 0.0),
        0.0,
        1.0
    );
}