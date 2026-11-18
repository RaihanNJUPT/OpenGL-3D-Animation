#version 330 core
layout(location = 0) in vec3 position;
layout(location = 2) in vec2 texCoord;

uniform mat4 projection;
uniform mat4 transform;
uniform int  currentFrame;   // sent from main.cpp
uniform float flipX;         // 1.0 = mirrored (moving left)

out vec2 vPx;                // position inside tex.png in pixels (y from the top)
flat out vec4 vBox;          // this frame's own rectangle: x0, y0, x1, y1 (pixels)

// The running row of tex.png: 14 frames that are NOT on an even grid.
const vec4 BOX[14] = vec4[14](
    vec4(  8.0, 136.0,  52.0, 178.0),
    vec4( 63.0, 140.0, 101.0, 180.0),
    vec4(112.0, 137.0, 141.0, 181.0),
    vec4(149.0, 137.0, 175.0, 180.0),
    vec4(185.0, 137.0, 214.0, 182.0),
    vec4(217.0, 136.0, 255.0, 180.0),
    vec4(257.0, 138.0, 303.0, 176.0),
    vec4(303.0, 138.0, 346.0, 180.0),
    vec4(351.0, 137.0, 390.0, 181.0),
    vec4(398.0, 138.0, 423.0, 181.0),
    vec4(432.0, 137.0, 459.0, 182.0),
    vec4(469.0, 136.0, 500.0, 181.0),
    vec4(508.0, 136.0, 544.0, 183.0),
    vec4(552.0, 138.0, 592.0, 179.0));

void main()
{
    gl_Position = projection * transform * vec4(position, 1.0);

    // step through the frames: the texture coordinates change with currentFrame
    vec4 b = BOX[currentFrame % 14];
    float cx = 0.5 * (b.x + b.z);

    vec2 uv = texCoord;
    if (flipX > 0.5) uv.x = 1.0 - uv.x;

    // a fixed 48 x 48 pixel window centred on this frame
    vPx = vec2(mix(cx - 24.0, cx + 24.0, uv.x),
               mix(184.0, 136.0, uv.y));
    vBox = b;
}