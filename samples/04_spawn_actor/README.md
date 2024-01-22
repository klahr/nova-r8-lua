# 04 - Spawn Actor

## Table of Contents
- [Introduction](#introduction)
- [Goal](#goal)
- [Implementation](#implementation)
  - [1. Spawn Actor](#1-spawn-actor)
- [Summary](#summary)

## Introduction
This tutorial guides you through the process of spawning an `Actor` in response to a mouse click.

## Goal
The goal is to spawn a single `Actor` at the position where the player clicks the left mouse button.

## Implementation
### 1. Spawn Actor
When the left button is pressed, a new `Actor` is spawned. As long as the `Actor` is attached to a `Scene`, memory management responsibilities are handled by the `Scene` during shutdown.

The code structure is as follows:
```lua
package.path = package.path .. ";nova-r8-lua/nova/?.lua"
local nova = require("nova")

local g = nova.Game:new()
g:load_resources("assets/resources.json")
g:set_active_scene("TriangleScn")

local triangle = g:get_actor("TriangleAct")
local gunshot = g:get_audio("Gunshot")

local audio_key_pressed = false
local spawn_button_pressed = false
while g:run() do
    if g:is_key_pressed(nova.Key.KEY_P) then
        if not audio_key_pressed
        then
            audio_key_pressed = true
            gunshot:play()
        end
    else
        audio_key_pressed = false
    end
    if g:is_key_pressed(nova.Key.KEY_R) then
        local dt = g:get_frame_delta_time()
        triangle:rotate(dt * 360.0)
    end
    if g:is_mouse_pressed(nova.Button.LEFT) then
        if not spawn_button_pressed then
            spawn_button_pressed = true
            local actor = nova.Actor:new("MouseAct")
            actor:set_sprite(g:get_material("TriangleMat"), 128.0, 128.0)
            local mouse_position = g:get_mouse_position()
            actor:set_position(mouse_position.x, mouse_position.y)
            local active_scene = g:get_active_scene()
            active_scene:add_actor(actor)
        end
    else
        spawn_button_pressed = false
    end
end

g:shutdown()
```
Build and run the code to observe the spinning triangle rendered on the screen.
```bash
$ luajit ./main.lua
```

## Summary
This tutorial demonstrates how to utilize mouse input to obtain its position and spawn a new `Actor` based on that information. The `Actor` is then attached to the `Scene` for further management.