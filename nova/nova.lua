local ffi = require("ffi")

local M = {}

local C = ffi.load("/usr/lib/libnova-r8.so")
ffi.cdef[[
	int Game_Init();
	int Game_Run();
	int Game_Shutdown();
]]

M.Game = {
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

return M
