local ffi = require("ffi")

local M = {}

local C = ffi.load("/usr/lib/libnova-r8.so")
ffi.cdef[[
	typedef struct {
		float x;
		float y;
	}vec2_t;

	int Game_Init();
	int Game_Run();
	int Game_Shutdown();
	int Game_LoadResources(const char* filename);
	void Game_SetActiveScene(const char* scene_id);
	void* Game_GetActor(const char* id);
	int Game_IsKeyPressed(int key);
	int Game_IsMousePressed(char button);
	float Game_FrameDeltaTime();
	void* Game_GetAudio(const char* id);
	void* Game_GetActiveScene();
	void* Game_GetMaterial(const char* id);
	vec2_t Game_GetMousePosition();
	void Actor_Init(void* actor, const char* id);
	void Actor_Rotate(void* actor, float angle);
	void Audio_Play(void* audio);
	void Actor_SetSprite(void* actor, void* material, float width, float height);
	void Actor_SetPosition(void* actor, float x, float y);
	void Actor_Shutdown(void* actor);
	void* New_Actor();
	void Free_Actor(void* actor);
	void Scene_AddActor(void* scene, void* actor);
]]

M.Key = {
	KEY_P = 112,
	KEY_Q = 113,
	KEY_R = 114,
}

M.Button = {
	LEFT = 1,
	MIDDLE = 2,
	RIGHT = 3,
}

M.Game = {
}

M.Actor = {
	actor = nil,
	shared = false,
}

M.Audio = {
	audio = nil
}

M.Scene = {
	scene = nil
}

M.Material = {
	material = nil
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
	local a = M.Actor:new_shared()
	a.actor = C.Game_GetActor(id)
	return a
end

function M.Game:get_audio(id)
	local a = M.Audio:new()
	a.audio = C.Game_GetAudio(id)
	return a
end

function M.Game:get_active_scene()
	local s = M.Scene:new()
	s.scene = C.Game_GetActiveScene()
	return s
end

function M.Game:get_material(id)
	local m = M.Material:new()
	m.material = C.Game_GetMaterial(id)
	return m
end

function M.Game:is_key_pressed(key)
	return C.Game_IsKeyPressed(key) ~= 0
end

function M.Game:is_mouse_pressed(button)
	return C.Game_IsMousePressed(button) ~= 0
end

function M.Game:get_frame_delta_time()
	return C.Game_FrameDeltaTime()
end

function M.Game:get_mouse_position()
	return C.Game_GetMousePosition()
end

function M.Material:new(id)
	local obj = {}
	setmetatable(obj, self)
	self.__index = self
	return obj
end

function M.Scene:new(id)
	local obj = {}
	setmetatable(obj, self)
	self.__index = self
	return obj
end

function M.Scene:add_actor(actor)
	C.Scene_AddActor(self.scene, actor.actor)
	actor.shared = true
end

function M.Actor:new(id)
	local obj = {}
	setmetatable(obj, self)
	self.__index = self
	self.actor = C.New_Actor()
	C.Actor_Init(self.actor, id)
	return obj
end

function M.Actor:destroy()
	if not self.shared then
		C.Actor_Shutdown(self.actor)
		C.Free_Actor(self.actor)
	end
end

function M.Actor:new_shared()
	local obj = {}
	setmetatable(obj, self)
	self.__index = self
	self.shared = true
	return obj
end

function M.Actor:rotate(angle)
	C.Actor_Rotate(self.actor, angle)
end

function M.Actor:set_sprite(material, width, height)
	C.Actor_SetSprite(self.actor, material.material, width, height)
end

function M.Actor:set_position(x, y)
	C.Actor_SetPosition(self.actor, x, y)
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