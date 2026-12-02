#pragma header

#define iChannel0 bitmap
#define texture texture2D
#define fragColor gl_FragColor
#define mainImage main

uniform float hue;

void main() {
vec2 fragCoord = openfl_TextureCoordv * openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
    vec4 pixel = texture(iChannel0, openfl_TextureCoordv);
    vec3 col = pixel.rgb;
    const vec3 k = vec3(0.57735, 0.57735, 0.57735);
    float cosA = cos(hue);
    float sinA = sin(hue);
    vec3 rotated = col * cosA + cross(k, col) * sinA + k * dot(k, col) * (1.0 - cosA);
    fragColor = vec4(rotated, 1.0);
    gl_FragColor.a = texture(iChannel0, openfl_TextureCoordv).a;
}
