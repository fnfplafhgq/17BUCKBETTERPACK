#pragma header
uniform float uTime;      // psych сам кидает
uniform float strength;   // сила искажения (0..n)
uniform float size;       // радиус (в пикселях)

void main() {
    vec2 uv = openfl_TextureCoordv.xy;
    vec2 texSize = openfl_TextureSize.xy;
    vec4 base = flixel_texture2D(bitmap, uv);

    // параметры (можешь менять)
    const float DIR = 12.0;
    const float QUALITY = 10.0;
    vec2 radius = vec2(size) / texSize;

    vec4 accum = vec4(0.0);
    for (float d = 0.0; d < 3.14159; d += 3.14159 / DIR) {
        for (float i = 1.0 / QUALITY; i <= 1.0; i += 1.0 / QUALITY) {
            vec2 off = vec2(cos(d), sin(d)) * radius * i * strength;
            accum += flixel_texture2D(bitmap, uv + off);
        }
    }
    accum /= (QUALITY * DIR);

    // смешивание исходного и искажённого цвета (можно вынести в uniform)
    float mixAmount = 0.9; // 0.0 = только base, 1.0 = только glass
    vec4 finalCol = mix(base, accum, mixAmount);

    gl_FragColor = finalCol;
}
