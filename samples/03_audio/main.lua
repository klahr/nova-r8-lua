package.path = package.path .. ";../../nova/?.lua"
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
