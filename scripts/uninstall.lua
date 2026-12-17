#!/usr/bin/env lua
-- Removes motd (keeps /etc/legendaryos/motd).
package.path = (arg[0]:match("^(.*)/") or ".") .. "/?.lua;" .. package.path
local lib = require("lib")
local dest = os.getenv("DESTDIR") or ""
local prefix = os.getenv("PREFIX") or "/usr"

for _, p in ipairs({ prefix .. "/bin/motd", "/etc/profile.d/motd.sh", "/etc/fish/conf.d/motd.fish" }) do
  os.remove(dest .. p)
end
lib.sh("rm -rf " .. lib.quote(dest .. prefix .. "/share/motd"))
print("removed motd")
