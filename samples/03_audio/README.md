# 03 - Audio

## Table of Contents
- [Introduction](#introduction)
- [Goal](#goal)
- [Implementation](#implementation)
  - [1. Define the Audio](#1-define-the-audio)
  - [2. Play the Audio](#2-play-the-audio)
- [Summary](#summary)

## Introduction
This tutorial guides you through the process of defining and playing audio within the context of the provided code.

## Goal
The primary goal is to define audio in the `resources.json` file and subsequently play the sound upon pressing the `p` key.

## Implementation
### 1. Define the Audio
```json
{
  "audios": [
    {
      "id": "Gunshot",
      "filename": "assets/gunshot.ogg"
    }
  ],
  ...
}
```

### 2. Play the Audio
Similar to the actor, we obtain a pointer to the audio by calling `Game.get_audio("Gunshot")`. Subsequently, we use `Audio.play()` to play the sound. The sound is triggered every time the `p` key is pressed.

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
end

g:shutdown()
```
Run the code to observe the spinng triangle rendered on the screen.
```bash
$ luajit ./main.lua
```

## Summary
This tutorial covered the process of defining an audio file in `resources.json` and subsequently playing it upon pressing the `p` key.