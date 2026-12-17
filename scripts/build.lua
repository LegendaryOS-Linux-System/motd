#!/usr/bin/env lua
-- Builds the static binary into dist/motd.   HSHARP=/path/to/h# overrides the compiler.
package.path = (arg[0]:match("^(.*)/") or ".") .. "/?.lua;" .. package.path
local lib = require("lib")
local q = lib.quote
local hsharp = os.getenv("HSHARP") or "h#"

lib.sh("cd " .. q(lib.root) .. " && mkdir -p dist && " .. q(hsharp) ..
       " compile " .. q("src/main.h#") .. " --release -o dist/motd")
print("built: dist/motd")
