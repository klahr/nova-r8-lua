# 01 - Hello Triangle

## Table of Contents
- [Introduction](#introduction)
- [Goal](#goal)
- [Implementation](#implementation)
  - [1. Setup](#1-setup)
  - [2. An Empty Window](#2-an-empty-window)
  - [3. Define the Material](#3-define-the-material)
  - [4. Define a Scene](#4-define-a-scene)
  - [5. Loading the Scene](#5-loading-the-scene)
- [Summary](#summary)

## Introduction
This initial tutorial focuses on achieving the fundamental steps necessary to render a triangle on the screen. It assumes that Nova r8 is installed, as described in the Nova r8 [README.md](https://git.sr.ht/~klahr/nova-r8/tree/master/item/README.md) file.

## Goal
The primary objective is to create an empty window, define a material, attach it to an actor in a scene, and render a triangle to achieve a visual result similar to the provided screenshot.

![A triangle](screenshots/01_hello_triangle.png)

## Implementation
### 1. Setup
Begin by creating a new directory named `nova-r8-tutorials` to serve as the base directory for the tutorials. Subsequent tutorials will build upon this structure. Inside this directory, create a new file named `main.lua`.
```
nova-r8-tutorials
└── main.lua
```
Initiate the `main.lua` file by creating a `Game` instance and importing the necessary dependency, `nova`.
```lua
package.path = package.path .. ";nova-r8-lua/nova/?.lua"
local nova = require("nova")
```
Verify the setup by creating a virtual environment, installing Nova r8 and run it using the following command:
```bash
$ cd nova-r8-tutorials/
$ git clone https://git.sr.ht/~klahr/nova-r8-lua
$ luajit ./main.lua
```

### 2. An Empty Window
Instantiate the `Game` class and call `run()` on it.

The code structure should look like this:
```lua
package.path = package.path .. ";nova-r8-lua/nova/?.lua"
local nova = require("nova")

local g = nova.Game:new()

while g:run() do
end

g:shutdown()
```
This code initializes Nova r8, runs until the user presses the escape key, and then shuts down. Verify that the code produces an empty window.

### 3. Define the Material
[Download the texture](assets/triangle.png) and place it in an `assets` folder in the root directory. Create a new file named `resources.json` within the assets folder to contain the material definition.
```
nova-r8-tutorials
├── assets
│   ├── resources.json
│   └── triangle.png
└── main.lua
```
Define the texture in `assets/resources.json`:
```json
{
  "textures": [
    {
      "id": "TriangleTex",
      "filename": "assets/triangle.png"
    }
  ]
}
```
Reference the texture in a material definition:
```json
{
  "textures": [
    {
      "id": "TriangleTex",
      "filename": "assets/triangle.png"
    }
  ],
  "materials": [
    {
      "id": "TriangleMat",
      "textures": [
        "TriangleTex"
      ]
    }
  ]
}
```

### 4. Define a Scene
To render the triangle, create a `scene` with an `actor`. Add the following section to `assets/resources.json`:
```json
{
  "textures": [
    {
      "id": "TriangleTex",
      "filename": "assets/triangle.png"
    }
  ],
  "materials": [
    {
      "id": "TriangleMat",
      "textures": [
        "TriangleTex"
      ]
    }
  ],
  "scenes": [
    {
      "id": "TriangleScn",
      "actors": [
        {
          "id": "TriangleAct",
          "material": "TriangleMat",
          "size": {
            "width": 256.0,
            "height": 256.0
          },
          "position": {
            "x": 512.0,
            "y": 384.0
          }
        }
      ]
    }
  ]
}
```

### 5. Loading the Scene
Specify the location of the resource definitions and the scene to load in `main.lua`:
```lua
package.path = package.path .. ";nova-r8-lua/nova/?.lua"
local nova = require("nova")

local g = nova.Game:new()
g:load_resources("assets/resources.json")
g:set_active_scene("TriangleScn")

while g:run() do
end

g:shutdown()
```
Run the code to observe the triangle rendered on the screen.
```bash
$ luajit ./main.lua
```

## Summary
This tutorial introduced the essential steps to create an empty window, define a material, attach it to an actor in a scene, and render a triangle.
