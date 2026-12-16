# Nova r8 Lua bindings

## Table of Contents
- [Description](#description)
- [Install](#install)
- [Usage](#usage)
- [References](#references)
- [Maintainers](#maintainers)
- [Contributing](#contributing)

## Description
This library comprises Lua bindings for the [Nova r8][nova-r8] game engine.

## Install
1. Adhere to the installation guidelines for installing the essential [Nova r8][nova-r8] library.

## Usage
Create a new directory with a file named `main.lua` with a virtual environment.
```bash
$ mkdir my-game
$ cd my-game
$ touch main.lua
$ git clone https://github.com/klahr/nova-r8-lua
```

Add the following content to the `main.lua` file to instantiate a blank window.
```lua
local nova = require("nova-r8-lua/nova/nova")

local g = nova.Game:new()

while g:run() do
end

g:shutdown()
```
#### Run:
```bash
$ luajit ./main.lua
```

## References
Refer to the [Nova r8][nova-r8] project for comprehensive references.

## Maintainers
[~klahr](https://github.com/klahr)

## Contributing
We enthusiastically encourage and welcome contributions.

[nova-r8]: https://github.com/klahr/nova-r8
