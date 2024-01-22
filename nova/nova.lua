local ffi = require("ffi")

local M = {}

local C = ffi.load("/usr/lib/libnova-r8.so")
ffi.cdef[[
	int Game_Init();
	int Game_Run();
	int Game_Shutdown();
	int Game_LoadResources(const char* filename);
	void Game_SetActiveScene(const char* scene_id);
	void* Game_GetActor(const char* id);
	int Game_IsKeyPressed(int key);
	float Game_FrameDeltaTime();
	void* Game_GetAudio(const char* id);
	void Actor_Rotate(void* actor, float angle);
	void Audio_Play(void* audio);
]]

M.Game = {
}

M.Actor = {
	actor = nil
}

M.Audio = {
	audio = nil
}

function M.Game:new()
	local obj = {}
	setmetatable(obj, self)
	self.__index = self
	C.Game_Init()
	return obj
end

function M.Game:run()
	return C.Game_Run() > 0
end

function M.Game:shutdown()
	C.Game_Shutdown()
end

function M.Game:load_resources(filename)
	return C.Game_LoadResources(filename)
end

function M.Game:set_active_scene(scene_id)
	C.Game_SetActiveScene(scene_id)
end

function M.Game:get_actor(id)
	local a = M.Actor:new()
	a.actor = C.Game_GetActor(id)
	return a
end

function M.Game:get_audio(id)
	local a = M.Audio:new()
	a.audio = C.Game_GetAudio(id)
	return a
end

function M.Game:is_key_pressed(key)
	return C.Game_IsKeyPressed(key) ~= 0
end

function M.Game:get_frame_delta_time()
	return C.Game_FrameDeltaTime()
end

function M.Actor:new()
	local obj = {}
	setmetatable(obj, self)
	self.__index = self
	return obj
end

function M.Actor:rotate(angle)
	C.Actor_Rotate(self.actor, angle)
end

function M.Audio:new()
	local obj = {}
	setmetatable(obj, self)
	self.__index = self
	return obj
end

function M.Audio:play()
	C.Audio_Play(self.audio)
end

return M