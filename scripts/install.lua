#!/usr/bin/env lua
-- Installs motd.  Run as root.  DESTDIR and PREFIX are honoured (for packaging).
package.path = (arg[0]:match("^(.*)/") or ".") .. "/?.lua;" .. package.path
local lib = require("lib")
local q = lib.quote
local dest = os.getenv("DESTDIR") or ""
local prefix = os.getenv("PREFIX") or "/usr"
local bin = lib.root .. "/dist/motd"

if not lib.exists(bin) then
  io.stderr:write("dist/motd not found - run: lua scripts/build.lua\n")
  os.exit(1)
end

local function put(src, dir, name, mode)
  lib.sh(("install -Dm%s %s %s"):format(mode, q(src), q(dest .. dir .. "/" .. name)))
end

local function write(dir, name, text)
  lib.sh("mkdir -p " .. q(dest .. dir))
  local f = assert(io.open(dest .. dir .. "/" .. name, "w"))
  f:write(text)
  f:close()
end

put(bin, prefix .. "/bin", "motd", "755")
lib.sh("mkdir -p " .. q(dest .. prefix .. "/share/motd/messages"))
lib.sh("cp -r " .. q(lib.root .. "/messages/.") .. " " .. q(dest .. prefix .. "/share/motd/messages/"))

-- never overwrite the administrator's configuration
if not lib.exists(dest .. "/etc/legendaryos/motd/motd.conf") then
  put(lib.root .. "/motd.conf", "/etc/legendaryos/motd", "motd.conf", "644")
end

-- login hooks: the shell reads these itself, so they must be in its own language
local bindir = prefix .. "/bin/motd"
write("/etc/profile.d", "motd.sh",
  'case $- in *i*) [ -z "$MOTD_SHOWN" ] && [ -x ' .. bindir .. ' ] && ' ..
  bindir .. ' --login; export MOTD_SHOWN=1 ;; esac\n')
write("/etc/fish/conf.d", "motd.fish",
  'if status is-interactive; and not set -q MOTD_SHOWN; and test -x ' .. bindir .. '\n' ..
  '    ' .. bindir .. ' --login\n    set -gx MOTD_SHOWN 1\nend\n')

print("installed motd")
