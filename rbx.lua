-- Isi file ini yang ditaruh di GitHub (menggantikan loader lama v5.0).
-- Loader asli ada di server dan diberi tiket baru setiap kali diminta.
local URL = "https://serverbokhub-kpbp.vercel.app/loader"

local ok, src = pcall(function() return game:HttpGet(URL) end)
if not ok or type(src) ~= "string" or #src < 200 then
    return warn("[BokHub] Gagal mengambil loader dari server.")
end

local fn, err = loadstring(src)
if not fn then
    return warn("[BokHub] Loader tidak valid: " .. tostring(err))
end

fn()
