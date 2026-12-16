if not game:IsLoaded() then game.Loaded:Wait() end

local ok, source = pcall(function()
    return game:HttpGet("https://serverbokhub-kpbp.vercel.app/loader")
end)
if not ok or type(source) ~= "string" then
    return warn("[BokHub] Gagal ambil loader: " .. tostring(source))
end

local fn, err = loadstring(source)
if not fn then return warn("[BokHub] Loader rusak: " .. tostring(err)) end
fn()
