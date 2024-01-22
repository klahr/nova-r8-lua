# 05 - Custom Shaders

## Table of Contents
- [Introduction](#introduction)
- [Goal](#goal)
- [Implementation](#implementation)
  - [1. Write the Shader](#1-write-the-shader)
  - [2. Use the Shader](#3-use-the-shader)
- [Summary](#summary)

## Introduction
In this tutorial, we will create a custom `shader` for our triangle instead of utilizing the default `shader`.

## Goal
The goal is to develop a `shader` that adjusts the red color component based on the horizontal position of the mouse cursor and the green color component based on the vertical position of the cursor. The blue channel remains unaltered.

## Implementation
### 1. Write the Shader
To proceed, it is necessary to create both a `fragment shader` and a `vertex shader`. Initiate this process by generating two new files within the `assets` folder, naming them `custom.frag` and `custom.vert`. It is noteworthy that the `fragment shader` encompasses more `uniform`s than are currently employed. Experimenting with these additional `uniform`s is encouraged to observe their effects.

Add the following to `custom.vert`.
```glsl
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
```

Add the following to `custom.frag`.
```glsl
#version 460

uniform sampler2D Texture0;
uniform float Time;
uniform float DeltaTime;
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
```

### 2. Use the Shader
The subsequent step involves initially defining the `shader` in our `resources.json` file and subsequently configuring our `TriangleMat` `material` to utilize it.

```json
"shaders": [
	{
		"id": "Custom",
		"frag_filename": "assets/custom.frag",
		"vert_filename": "assets/custom.vert"
	}
]
```
Modify the material as follows.
```json
"materials": [
	{
		"id": "TriangleMat",
		"shader": "Custom",
		"textures": [
			"TriangleTex"
		]
	}
]
```

The `shader` will compile at the start of the game. Simply initiate the game, and you should observe the dynamic alteration of the triangle's colors in response to mouse movement.

## Summary
We have learned the process of creating a `shader`, defining it, and incorporating it into practical usage.