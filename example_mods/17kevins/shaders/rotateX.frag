#pragma header

uniform float angle; // угол наклона камеры (в градусах)

void main()
{
    float rad = radians(angle);

    vec2 uv = openfl_TextureCoordv;
    uv -= 0.5;

    float cosA = cos(rad);
    float sinA = sin(rad);

    uv.y = uv.y * cosA - (uv.x * 0.0) * sinA;

    uv += 0.5;

    gl_FragColor = texture2D(bitmap, uv);
}