# 02 - Input and Motions

## Table of Contents
- [Introduction](#introduction)
- [Goal](#goal)
- [Implementation](#implementation)
  - [1. Detect Keypress](#1-detect-keypress)
  - [2. Spin the Triangle](#2-spin-the-triangle)
- [Summary](#summary)

## Introduction
This tutorial introduces a spinning motion to the triangle created in the previous tutorial by incorporating keypress detection.

## Goal
The goal is to make the triangle on the screen perform a complete rotation every second the `r` key is pressed and held on the keyboard.

![A spinning triangle](screenshots/02_input_and_motions.png)

## Implementation
### 1. Detect Keypress
During each update, the code checks if the `r` key is pressed.
```lua
package.path = package.path .. ";nova-r8-lua/nova/?.lua"
local nova = require("nova")

local g = nova.Game:new()
g:load_resources("assets/resources.json")
g:set_active_scene("TriangleScn")

while g:run() do
    if g:is_key_pressed(nova.Key.KEY_R) then
    end
end

g:shutdown()
```

### 2. Spin the Triangle
To initiate the rotation, the actor representing the triangle needs to be retrieved using the `Game.get_actor()` function and passing its `id`. In the code block checking if the `r` key is pressed, the rotation call is added. The delta-time between the current update and the last is fetched, and this time is multiplied by `360` to ensure the triangle completes one turn every second.

The code structure is as follows:
```lua
package.path = package.path .. ";nova-r8-lua/nova/?.lua"
local nova = require("nova")

local g = nova.Game:new()
g:load_resources("assets/resources.json")
g:set_active_scene("TriangleScn")

local triangle = g:get_actor("TriangleAct")

while g:run() do
    if g:is_key_pressed(nova.Key.KEY_R) then
        local dt = g:get_frame_delta_time()
        triangle:rotate(dt * 360.0)
    end
end

g:shutdown()
```
Run the code to observe the spinng triangle rendered on the screen.
```bash
$ luajit ./main.lua
```

## Summary
This tutorial provided insights into obtaining a reference to an actor defined in the `resources.json` file and applying a rotation to it.