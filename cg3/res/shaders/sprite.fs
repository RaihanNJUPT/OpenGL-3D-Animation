#version 330 core
in vec2 vPx;
flat in vec4 vBox;
out vec4 color;

uniform sampler2D Texture0;

void main()
{
    // keep only this frame's own pixels (neighbouring frames overlap the window)
    if (vPx.x < vBox.x || vPx.x >= vBox.z || vPx.y < vBox.y || vPx.y >= vBox.w) discard;

    vec4 c = texture(Texture0, vPx / vec2(textureSize(Texture0, 0)));

    // tex.png has no transparency: its background is white with light noise,
    // so key out any light, unsaturated pixel (the blue sprite is strongly saturated)
    float lo = min(c.r, min(c.g, c.b));
    float hi = max(c.r, max(c.g, c.b));
    if (lo > 0.55 && (hi - lo) < 0.22) discard;

    color = vec4(c.rgb, 1.0);
}