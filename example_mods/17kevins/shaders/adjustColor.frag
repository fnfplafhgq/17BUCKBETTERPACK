#pragma header

uniform float hue;
uniform float saturation;
uniform float brightness;
uniform float contrast;
uniform float transparency; // 0 = opaco, 0.5 = metade

vec3 applyHue(vec3 aColor, float aHue)
{
    float angle = radians(aHue);
    vec3 k = vec3(0.57735, 0.57735, 0.57735);
    float cosAngle = cos(angle);
    return aColor * cosAngle + cross(k, aColor) * sin(angle) + k * dot(k, aColor) * (1.0 - cosAngle);
}

vec3 applyHSBCEffect(vec3 color)
{
    color = clamp(color + ((brightness) / 255.0), 0.0, 1.0);

    color = applyHue(color, hue);

    color = clamp((color - 0.5) * (1.0 + ((contrast) / 255.0)) + 0.5, 0.0, 1.0);

    vec3 intensity = vec3(dot(color, vec3(0.30980392156, 0.60784313725, 0.08235294117)));
    color = clamp(mix(intensity, color, (1.0 + (saturation / 100.0))), 0.0, 1.0);

    return color;
}

bool isNeutral()
{
    return abs(hue) < 0.0001 && abs(saturation) < 0.0001 && abs(brightness) < 0.0001 && abs(contrast) < 0.0001;
}

void main()
{
    vec4 textureColor = texture2D(bitmap, openfl_TextureCoordv);
    float mult = 1.0 - transparency;

    if (isNeutral() || textureColor.a <= 0.0)
    {
        gl_FragColor = textureColor * mult;
        return;
    }

    vec3 straightColor = textureColor.rgb / textureColor.a;
    vec3 outColor = applyHSBCEffect(straightColor);

    gl_FragColor = vec4(outColor * textureColor.a, textureColor.a) * mult;
}