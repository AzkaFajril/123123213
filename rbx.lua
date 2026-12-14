-- BokHub Loader (stub). Loader lengkap disajikan server, bukan disimpan di sini.
local URL = "https://serverbokhub-kpbp.vercel.app/loader"

local ok, src = pcall(game.HttpGet, game, URL .. "?t=" .. os.time())
if not ok then
    return warn("[BokHub] Gagal mengambil loader: " .. tostring(src))
end

if type(src) ~= "string" or src:sub(1, 1) == "{" then
    return warn("[BokHub] Server belum menyajikan loader: " .. tostring(src):sub(1, 150))
end

local fn, err = loadstring(src)
if not fn then
    return warn("[BokHub] Loader rusak: " .. tostring(err))
end

return fn()
