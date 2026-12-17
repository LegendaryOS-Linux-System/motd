#!/usr/bin/env lua
-- Smoke tests for dist/motd.
package.path = (arg[0]:match("^(.*)/") or ".") .. "/?.lua;" .. package.path
local lib = require("lib")
local q = lib.quote
local bin, msgs = q(lib.root .. "/dist/motd"), q(lib.root .. "/messages")
local home = os.tmpname()
os.remove(home)
lib.sh("mkdir -p " .. q(home))
local base = "env -i HOME=" .. q(home) .. " USER=tester " .. bin .. " "
local failed = 0

local function check(name, args, want, code)
  local p = io.popen(base .. args .. " 2>&1; echo \"rc=$?\"")
  local out = p:read("a")
  p:close()
  local ok = out:find(want, 1, true) and out:find("rc=" .. (code or 0) .. "\n", 1, true)
  print((ok and "ok   " or "FAIL ") .. name)
  if not ok then failed = failed + 1 print(out) end
end

local d = "-d " .. msgs .. " "
for _, l in ipairs({ "pl", "en", "de", "es", "fr", "it", "uk", "cs" }) do
  check("language " .. l, d .. "-l " .. l, "LegendaryOS, tester")
end
check("placeholder", d .. "-l en", "Uptime:")
check("fallback to en", d .. "-l ja", "Welcome")
check("all tips", d .. "-l pl --all", "Ctrl+R")
check("langs", d .. "langs", "uk")
check("set-lang", "set-lang de", "saved lang=de")
check("saved language used", d, "Willkommen")
check("disable", "disable", "saved enabled=false")
check("login hidden", d .. "--login", "rc=0")
check("manual run still shows", d, "Willkommen")
check("path traversal", d .. "-l ../x", "invalid language", 2)
check("bad option", "--nope", "unknown option", 2)

lib.sh("rm -rf " .. q(home))
os.exit(failed == 0 and 0 or 1)
