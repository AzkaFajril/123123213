-- BokHub Loader (stub). The full loader is served by the server.
local URL = "https://serverbokhub-kpbp.vercel.app/loader"

local ok, src = pcall(game.HttpGet, game, URL .. "?t=" .. os.time())
if not ok then
    return warn("[BokHub] Failed to fetch the loader: " .. tostring(src))
end

if type(src) ~= "string" or src:sub(1, 1) == "{" then
    return warn("[BokHub] The server did not return the loader: " .. tostring(src):sub(1, 150))
end

local fn, err = loadstring(src)
if not fn then
    return warn("[BokHub] Broken loader: " .. tostring(err))
end

return fn()
