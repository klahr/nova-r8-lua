#version 460
	
uniform mat4 ModelMatrix;
uniform mat4 ViewMatrix;
uniform mat4 ProjectionMatrix;

layout (location=0) in vec3 VertexPosition;
layout (location=1) in vec3 VertexColor;
layout (location=2) in vec2 VertexTexCoord;

out vec3 Color;
out vec2 TexCoord;

void main() {
	Color = VertexColor;
	TexCoord = VertexTexCoord;
	gl_Position = ProjectionMatrix * ViewMatrix * ModelMatrix * vec4(VertexPosition, 1.0);
}
