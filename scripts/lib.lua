local M = {}

function M.quote(s) return "'" .. s:gsub("'", "'\\''") .. "'" end

function M.sh(cmd)
  local ok = os.execute(cmd)
  if ok ~= true and ok ~= 0 then
    io.stderr:write("failed: " .. cmd .. "\n")
    os.exit(1)
  end
end

function M.exists(path)
  local f = io.open(path, "r")
  if f then f:close() return true end
  return false
end

-- run from any directory
M.root = (arg[0]:match("^(.*)/[^/]*$") or ".") .. "/.."
return M
