#pragma header

uniform float iTime;
uniform float darkness;
uniform float intensity;

float wave(vec2 uv, float d, float o)
{
    float w = 0.43 + sin(o + uv.y * 3.0) * 0.3;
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

    // duas ondas, uma para cada cor
    float w1 = wave(uv + vec2(d * 0.25, 0.0), d, sin(t));
    float w2 = wave(uv - vec2(d * 0.5, 0.015), d, t * 2.0);

    vec3 orange = vec3(1.0, 0.5, 0.0);
    vec3 cyan   = vec3(0.0, 0.9, 1.0);

    vec3 effect = orange * w1 + cyan * w2;

    float amount = darkness * 0.5;

    gl_FragColor = clamp(
        color + vec4(effect * amount, 0.0),
        0.0,
        1.0
    );
}