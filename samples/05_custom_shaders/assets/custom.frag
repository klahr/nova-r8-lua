#version 460

uniform sampler2D Texture0;
uniform vec2 MousePosition;
uniform vec2 Resolution;

in vec2 TexCoord;
out vec4 FragColor;

void main() {
  vec4 c = texture(Texture0, TexCoord);
  c.r = MousePosition.x / Resolution.x;
  c.g = MousePosition.y / Resolution.y;
  FragColor = c;
}

