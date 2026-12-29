-- Atlas BSS loader that shows every step on screen, so it can't fail silently.
local REPO = "reelreal17-arch/atlas-edit"
local RAW = "https://raw.githubusercontent.com/" .. REPO .. "/"

local parent
pcall(function() parent = gethui and gethui() end)
parent = parent or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local old = parent:FindFirstChild("AtlasLoaderStatus")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "AtlasLoaderStatus"
gui.ResetOnSpawn = false
gui.DisplayOrder = 9999
gui.Parent = parent
local box = Instance.new("TextButton") -- tap to close
box.Size = UDim2.new(0.6, 0, 0, 110)
box.Position = UDim2.new(0.2, 0, 0.3, 0)
box.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
box.TextColor3 = Color3.new(1, 1, 1)
box.TextSize = 14
box.TextWrapped = true
box.Font = Enum.Font.GothamMedium
box.Parent = gui
box.MouseButton1Click:Connect(function() gui:Destroy() end)

local function say(text)
    box.Text = "Atlas loader\n" .. text
    print("[Atlas loader] " .. text)
end

local function stop(text)
    _G.loading = false
    say("STOPPED: " .. text)
end

say("1/4 Checking executor...")
task.wait(0.2)
local missing = {}
for _, item in ipairs({
    { "isfile", isfile ~= nil }, { "readfile", readfile ~= nil }, { "writefile", writefile ~= nil },
    { "loadstring", loadstring ~= nil }, { "newcclosure", newcclosure ~= nil },
    { "isfunctionhooked", isfunctionhooked ~= nil },
    { "getthreadidentity", getthreadidentity ~= nil }, { "setthreadidentity", setthreadidentity ~= nil },
}) do
    if not item[2] then table.insert(missing, item[1]) end
end
if #missing > 0 then return stop("executor is missing: " .. table.concat(missing, ", ")) end
if getthreadidentity() < 8 then
    return stop("executor level is " .. tostring(getthreadidentity()) .. ", Atlas needs 8")
end

say("2/4 Downloading Atlas (about 5.6 MB)...")
task.wait(0.2)
-- Ask GitHub for the newest version's ID. Links with an ID never give an old saved copy.
local version = "main"
pcall(function()
    local info = game:HttpGet("https://api.github.com/repos/" .. REPO .. "/commits/main")
    version = info:match('"sha"%s*:%s*"(%x+)"') or version
end)
local shortVersion = version:sub(1, 7)
local source, lastErr
for _ = 1, 3 do
    local ok, result = pcall(function()
        return game:HttpGet(RAW .. version .. "/main.lua")
    end)
    if ok and type(result) == "string" and #result > 0 then
        source = result
        break
    end
    lastErr = tostring(result)
    task.wait(2)
end
if not source then return stop("download failed: " .. tostring(lastErr)) end
if not source:find("AtlasAutoGlitter", 1, true) then
    return stop("downloaded the wrong file: " .. source:sub(1, 80))
end
if not source:find("return AtlasBSS_Main(...)", -200, true) then
    return stop("download got cut off (" .. #source .. " bytes). Run it again")
end

say("3/4 Downloaded version " .. shortVersion .. " (" .. math.floor(#source / 1000) .. " KB). Compiling, this can freeze for a bit...")
task.wait(0.5)
local chunk, compileErr = loadstring(source)
if type(chunk) ~= "function" then return stop("compile error: " .. tostring(compileErr)) end

_G.loading = true
local before = _G.atlas
local finished = false
task.spawn(function()
    local started = os.clock()
    while not finished do
        say("4/4 Starting Atlas... " .. math.floor(os.clock() - started) .. "s"
            .. "\nIf this passes 60s it's stuck. Send a pic.")
        task.wait(5)
    end
end)
local ok, err = xpcall(chunk, function(e)
    return tostring(e) .. "\n" .. string.sub(debug.traceback(), 1, 250)
end)
finished = true
if not ok then return stop("Atlas error: " .. err) end

_G.loading = false
if _G.atlas and _G.atlas ~= before then
    say("Done, Atlas started (version " .. shortVersion .. "). If you don't see the menu, send a pic.\nTap to close.")
    task.wait(8)
    gui:Destroy()
else
    say("Atlas quit by itself with no error and no menu. Send a pic of this.")
end
