while not game do
    break
end
while not game do
end
if not (debug.info(debug.info, "n") == "info") then
    error("Invalid debug.info Name")
end
if not (table.pack(debug.info(pcall, "slnaf")).n == 6) then
    error("Invalid table.pack or debug.info Implementation")
end
if not ypcall then
    error("Missing Global ypcall")
end
if not _G then
    error("Missing Global _G")
end
if not shared then
    error("Missing Global shared")
end
local v0 = coroutine.wrap(function()
    return 1
end)
local v1, v2 = pcall(v0)
if not v1 then
    error("Invalid Stack Level")
end
if not (v2 == 1) then
    error("Invalid Coroutine Implementation")
end
v0 = task.spawn(function()
    task.wait()
end)
xpcall(function()
    if not (coroutine.status(a) == "suspended") then
        error("[1] Invalid Thread Implementation")
    end
    local v0 = game:GetService("ReplicatedFirst")
    v0.Name = "ReplicatedFirst"
    task.cancel(a)
    if coroutine.status(a) == "dead" then
        return
    end
    error("[2] Invalid Thread Implementation")
end, function()
    error("Thread Test Errored")
    return
end)
v0 = 0
task.spawn(function()
    return
end)
task.defer(function()
    return
end)
if not (v0 == 1) then
    error("Invalid Task Scheduler Implementation")
end
function a()
    if math.random() <= 1 then
        return 1
    end
    return 2
end
setfenv(a, {math = {random = function()
    return 2
end}})
if not (a() == 2) then
    error("Invalid setfenv Implementation")
end
error("Invalid DataModel Type")
if not (Instance.new("Actor").GetChildren == game.GetChildren) then
    error("Invalid __index for Methods Implementation")
end
a, v1 = pcall(function()
    return game.isA
end)
if not a then
    error("Invalid DataModel Index")
end
if v1 == game.IsA then
    error("Invalid Instance.isA Implementation")
end
a, v1 = pcall(function()
    return game.getService
end)
if not a then
    error("Invalid DataModel Index")
end
if v1 == game.GetService then
    error("Invalid ServiceProvider.getService Implementation")
end
a, v1 = pcall(function()
    return game.getAttribute
end)
if not a then
    error("[1] Invalid __index First Letter Case-Sensitivity Implementation")
end
if not (v1 == game.GetAttribute) then
    error("[2] Invalid __index First Letter Case-Sensitivity Implementation")
end
a, v1 = pcall(function()
    return game.Service
end)
if a then
    if type(v1) == "function" then
        error("[3] Invalid __index First Letter Case-Sensitivity Implementation")
    end
end
if not pcall(function()
    return game.QueryDescendants
end) then
    error("Missing QueryDescendants Method")
end
if not game:QueryDescendants("ReplicatedFirst")[1] then
    error("[1] Invalid QueryDescendants Implementation")
end
if not (game:QueryDescendants("ReplicatedFirst")[1] == game:GetService("ReplicatedFirst")) then
    error("[2] Invalid QueryDescendants Implementation")
end
if game:QueryDescendants("ReplicatedFirst")[2] then
    error("[3] Invalid QueryDescendants Implementation")
end
a = nil
xpcall(function()
    return game[nil]
end, function()
    local a = debug.info(2, "f")
    return
end)
if not a then
    error("Invalid DataModel Metamethod")
end
if not (game:GetService("RunService").Name == "Run Service") then
    error("Invalid RunService Name")
end
if not (game:GetService("TeleportService").Name == "Teleport Service") then
    error("Invalid TeleportService Name")
end
if not (game:GetService("ScriptContext").Name == "Script Context") then
    error("Invalid ScriptContext Name")
end
if not pcall(Instance.new, "Actor\0Hello World!") then
    error("Invalid Null-Terminating String Implementation")
end
a = Random.new(1)
v1 = Random.new(1)
if not (a:NextNumber() == v1:NextNumber()) then
    error("[1] Invalid Random Class Implementation")
end
if not (a:NextUnitVector() == v1:NextUnitVector()) then
    error("[2] Invalid Random Class Implementation")
end
v2 = a:NextInteger(67, 6767)
local v5 = 67
if not (v2 == v1:NextInteger(v5, 6767)) then
    error("[3] Invalid Random Class Implementation")
end
a = Instance.new("BindableEvent")
if not (a.Event == a.Event) then
    error("Invalid BindableEvent Implementation")
end
v1 = a.Event
if v1.Connect == v1.Connect then
    error("[1] Invalid RBXScriptSignal Implementation")
end
if v1.Wait == v1.Wait then
    error("[2] Invalid RBXScriptSignal Implementation")
end
if v1.Once == v1.Once then
    error("[3] Invalid RBXScriptSignal Implementation")
end
if not pcall(function()
    return v1.ConnectParallel
end) then
    error("[4.1] Invalid RBXScriptSignal Implementation")
end
if v1.ConnectParallel == v1.ConnectParallel then
    error("[4.2] Invalid RBXScriptSignal Implementation")
end
if v1.connect == v1.connect then
    error("[5] Invalid RBXScriptSignal Implementation")
end
if not pcall(function()
    return v1.wait
end) then
    error("[6.1] Invalid RBXScriptSignal Implementation")
end
if not pcall(function()
    return v1.connectParallel
end) then
    error("[6.2] Invalid RBXScriptSignal Implementation")
end
if pcall(function()
    return v1.once
end) then
    error("[6.3] Invalid RBXScriptSignal Implementation")
end
local function v4()
    error("RBXScriptSignal Wait Test Errored")
    return
end
xpcall(function()
    local v0 = task.spawn(function()
        if v1:Wait() == 67 then
            return
        end
        error("[1] Invalid RBXScriptSignal:Wait() Implementation")
    end)
    a:Fire(67)
    if coroutine.status(v0) == "dead" then
        return
    end
    error("[2] Invalid RBXScriptSignal:Wait() Implementation")
end, v4)
v2 = "Actor"
a = script.Parent:IsA(v2)
if not a then
    v1 = script.Name
    script:Destroy()
    script = nil
    v2 = game:GetService("CollectionService")
    v3 = game:GetService("ReplicatedStorage")
    v4 = game:GetService("ReplicatedFirst")
    v5 = game:GetService("ContentProvider")
    v6 = game:GetService("TextChatService")
    v7 = game:GetService("NetworkClient")
    v8 = game:GetService("ScriptContext")
    v9 = game:GetService("LogService")
    v10 = game:GetService("RunService")
    v12 = assert(game:GetService("Players").LocalPlayer, "Missing LocalPlayer")
    v13 = v12:WaitForChild("PlayerGui")
    v12:WaitForChild("PlayerScripts").ChildAdded:Connect(function(p0)
        if p0.Name == "ChatScript" then
            p0:Destroy()
        end
        if p0.Name == "BubbleChat" then
            p0:Destroy()
        end
        return
    end)
    function v15()
        pcall(function()
            return
        end)
        return 1
    end
    function v16()
        pcall(function()
            return
        end)
        return 1
    end
    v17 = nil
    v18 = nil
    xpcall(function()
        return game[nil]
    end, function()
        local v0 = debug.info(2, "f")
        local v17 = debug.info(2, "f")
        return
    end)
    xpcall(function()
        return game:GetService(nil)
    end, function()
        local v0 = debug.info(2, "f")
        local v18 = debug.info(2, "f")
        return
    end)
    v19 = false
    v20 = false
    xpcall(function()
        task.wait()
        local v1 = v2:GetTagged("Loaded")
        while not v2:GetTagged("Loaded")[1] do
        end
        v1 = v2:GetTagged("AC RemoteFunction")
        local v0 = v2:GetTagged("AC RemoteFunction")[1]
        local v2 = v2:GetTagged("AC RemoteEvent")
        v1 = v2:GetTagged("AC RemoteEvent")[1]
        assert(v0 and v1, "Missing RemoteEvent and RemoteFunction")
        local v3 = v0:IsA("RemoteFunction")
        if v3 then
            v3 = v1:IsA("RemoteEvent")
        end
        assert(v3, "Invalid RemoteEvent and RemoteFunction Types")
        task.delay(1, v0.RemoveTag, v0, "AC RemoteFunction")
        task.delay(1, v1.RemoveTag, v1, "AC RemoteEvent")
        function v2(p0, p1, p2)
            if v20 then
                return function()
                    return
                end()
            end
            if v19 then
                return
            end
            task.defer(function()
                local v2 = v15()
                local v1 = v15() - 1
                if xpcall(function()
                    v1:FireServer("Kick", p0, p1, p2, a)
                    return
                end, function()
                end) then
                    return
                end
                v1:FireServer("Kick", p0, p1, p2, a)
            end)
            if p2 then
                coroutine.yield(task.defer(function()
                    coroutine.yield()
                    return
                end))
            end
            return
        end
        task.spawn(function()
            local v0 = v13:WaitForChild("ScreenGui", 10)
            v0 = v13:WaitForChild("ScreenGui", 10).Frame
            v0 = v13:WaitForChild("ScreenGui", 10).Frame.TextButton
            if not v0 then
                return
            end
            while task.wait() do
                if v0.Name == "" then
                    v2("Pressed Detected Button", nil, true)
                end
            end
            return
        end)
        task.delay(0, function()
            local v0 = getfenv()
            v0._G = nil
            v0.shared = nil
            task.wait()
            while not _G do
                if shared then
                    break
                end
            end
            v2("Reinitialisation Of Globals", "{_G/shared}", true)
            return
        end)
        local v4 = "?"
        local v9 = v16()
        local v6 = v16() - 1
        v6 = task.defer(xpcall, function(p0)
            local v1 = nil
            local v2 = nil
            local v3 = nil
            local v4 = nil
            local v5 = nil
            local v9 = "%*HandleAdornment":format(v11)
            local v8 = "%*HandleAdornment":format(v11)
            local v6 = v4:WaitForChild("%*HandleAdornment":format(v11))
            v4:WaitForChild("%*HandleAdornment":format(v11)):Destroy()
            function()
                shared.__thread = nil
                return
            end()
            function()
                function()
                    task.defer(function()
                        local v0 = v13:WaitForChild("Chat")
                        if v0:HasTag("Ignore") then
                            return
                        end
                        v0:AddTag("Ignore")
                        local v1 = v0:WaitForChild("Frame")
                        v1 = v0:WaitForChild("Frame"):WaitForChild("ChatBarParentFrame")
                        v1 = v0:WaitForChild("Frame"):WaitForChild("ChatBarParentFrame"):WaitForChild("Frame")
                        v1 = v0:WaitForChild("Frame"):WaitForChild("ChatBarParentFrame"):WaitForChild("Frame"):WaitForChild("BoxFrame")
                        v1 = v0:WaitForChild("Frame"):WaitForChild("ChatBarParentFrame"):WaitForChild("Frame"):WaitForChild("BoxFrame"):WaitForChild("Frame")
                        v1.ChatBar:Destroy()
                        local v2 = Instance.new("Folder", v1)
                        v2.Name = "ChatBar"
                        return
                    end)
                    v8.Error:Connect(function(p0, p1, p2)
                        if p0:find("Focused is not a valid member of Folder") then
                            p0("Infinite Yield", nil, true)
                        end
                        if p2 then
                            return
                        end
                        local v6 = "{%*}":format(p1)
                        local v5 = "{%*}":format(p1)
                        p0("AC/Null Error", "{%*}":format(p1), true)
                    end)
                    v9.MessageOut:Connect(function(p0, p1)
                        if p1 == Enum.MessageType.MessageError then
                            if p0:find("Focused is not a valid member of Folder") then
                                p0("Infinite Yield", nil, true)
                            end
                        end
                        local v2 = p0:lower()
                        if p0:lower():find("spy", nil, true) then
                            v7 = p0:gsub("[\n\r]", "; ")
                            v7 = p0:gsub("[\n\r]", "; "):gsub("; $", "")
                            v5 = "{spy, %*}":format(p0:gsub("[\n\r]", "; "):gsub("; $", ""))
                            v4 = "{spy, %*}":format(p0:gsub("[\n\r]", "; "):gsub("; $", ""))
                            p0("Suspicious Output", "{spy, %*}":format(p0:gsub("[\n\r]", "; "):gsub("; $", "")))
                        end
                        return
                    end)
                    v7.ChildRemoved:Connect(function()
                        if v19 then
                            task.delay(20, function()
                            end)
                        end
                        return
                    end)
                    local v3 = {["Modified Dex"] = "5642383285", ["Babyhamsta's Dex"] = "9352453730", ["Dex V4"] = "418957341", SimpleSpy = "6065775281", ["IY Old's Dex"] = "10055842438", GCViewerV2 = "136099134579794", Hydroxide = "11389137937", F3X = "6695644299", ["Kavo UI"] = "3926305904", ["Rayfield UI"] = "10804731440", ["Dex V3"] = "765660635", Dex = "483448923", CobaltSpy = "12187365364", ReGui = "71968920594655", TrueSecureDex = "17769765246", ["Owl Hub"] = "14806252030", ["Infinite Yield"] = "14806239733", ["Unnamed ESP"] = "14806221310", ["Krnl Icon"] = "11671355800", UnknownUI1 = "14806221310", UnknownUI2 = "14806229032", UnknownUI3 = "14806239733", UnknownUI4 = "14806252030", UnknownUI5 = "11559270573", UnknownUI6 = "13363121645", UnknownUI7 = "11558444554", UnknownUI8 = "12730597972", UnknownUI9 = "11702779517", UnknownUI10 = "13462268450", UnknownUI11 = "13462270380", UnknownUI12 = "13462271348", UnknownUI13 = "13462269327", UnknownUI14 = "13569242972", UnknownUI15 = "13365407660", UnknownUI16 = "1204397029", UnknownUI17 = "3523243755", UnknownUI18 = "4911962991", UnknownUI19 = "129697930", UnknownUI20 = "5147488658", UnknownUI21 = "5147488592", UnknownUI22 = "5147695474", UnknownUI24 = "6234691350", UnknownUI25 = "1352543873", UnknownUI26 = "4113050383", UnknownUI27 = "2406617031", ["Sirius Client"] = "14183548964", JJSploit = "137842439297855", Platoboost = "75920162824531", Luarmor = "130918283130165"}
                    local v5 = "10631034770507"
                    v3["Junkie Development"] = v5
                    for v5, v6 in next, v3, nil do
                        local v7 = v5:GetAssetFetchStatusChangedSignal(v6)
                        v5:GetAssetFetchStatusChangedSignal(v6):Connect(function()
                            local v3 = "{%*}":format(v5)
                            local v2 = "{%*}":format(v5)
                            p0("Suspicious Asset Loaded", "{%*}":format(v5), true)
                            return
                        end)
                    end
                    local v2 = getfenv()
                    local v3 = getfenv()
                    math.randomseed(v12.UserId)
                    v5 = tonumber(table.concat(table.pack(v1:byte(1, #v1))))
                    local v4 = tonumber(table.concat(table.pack(v1:byte(1, #v1)))) ^ 0.2
                    v3 = tonumber(table.concat(table.pack(v1:byte(1, #v1)))) ^ 0.2 // 1
                    v2 = tonumber(table.concat(table.pack(v1:byte(1, #v1)))) ^ 0.2 // 1 % 2.14748e+09
                    local v4 = tonumber(table.concat(table.pack(v1:byte(1, #v1)))) ^ 0.2 // 1 % 2.14748e+09
                    v3 = math.random(1, 2.14748e+09)
                    v2 = bit32.band(math.random(1, 2.14748e+09), 4.29497e+09)
                    v6 = math.random(2, 12)
                    v3 = math.random(2, 12)
                    v4 = math.random(1, v4 % 2.14748e+09)
                    v3 = v4 % math.random(1, v4 % 2.14748e+09)
                    v4 = v4 % math.random(1, v4 % 2.14748e+09)
                    v3 = Random.new(v4 % math.random(1, v4 % 2.14748e+09))
                    local v5 = Random.new(v4 % math.random(1, v4 % 2.14748e+09))
                    v3 = {Axes = {new = {[2] = Enum.NormalId.Top}, __index = "X"}, BrickColor = {Black = {}, Blue = {}, DarkGray = {}, Gray = {}, Green = {}, new = {[2] = 1}, palette = {[2] = 1}, Random = {}, random = {}, Red = {}, White = {}, Yellow = {}, __index = "Name"}, CatalogSearchParams = {new = {}, __index = "Limit"}, CFrame = {Angles = {[2] = 1, [3] = 1, [4] = 1}, fromAxisAngle = {[2] = Vector3.zero, [3] = 1}, fromEulerAngles = {[2] = 1, [3] = 1, [4] = 1}, fromEulerAnglesXYZ = {[2] = 1, [3] = 1, [4] = 1}, fromEulerAnglesYXZ = {[2] = 1, [3] = 1, [4] = 1}, fromMatrix = {[2] = Vector3.zero, [3] = Vector3.zero, [4] = Vector3.zero}, fromOrientation = {[2] = 1, [3] = 1, [4] = 1}, fromRotationBetweenVectors = {[2] = Vector3.zero, [3] = Vector3.zero}, lookAlong = {[2] = Vector3.zero, [3] = Vector3.zero}, lookAt = {[2] = Vector3.zero, [3] = Vector3.zero, [4] = Vector3.zero}, new = {}, __index = "Position"}, Color3 = {fromHex = {[2] = "000"}, fromHSV = {[2] = 1, [3] = 1, [4] = 1}, fromRGB = {}, new = {}, __index = "R"}, ColorSequence = {new = {Color3.new(), Color3.new()}, __index = "Keypoints"}, Content = {fromUri = {[2] = "rbxassetid://7229442422"}, __indexFunc = "fromUri", __index = "Object"}, DateTime = {now = {}, fromUnixTimestamp = {[2] = 1}, fromUnixTimestampMillis = {[2] = 1}, fromUniversalTime = {}, fromLocalTime = {}, fromIsoDate = {[2] = "2026-01-28T02:32:35Z"}, __indexName = "now", __index = "UnixTimestamp"}, DockWidgetPluginGuiInfo = {new = {}}, Faces = {new = {}, __index = "Top"}, FloatCurveKey = {new = {[2] = 1, [3] = 1, [4] = Enum.KeyInterpolationMode.Linear}, __index = "Interpolation"}, Font = {fromEnum = {[2] = Enum.Font.Code}, fromId = {[2] = 1}, fromName = {[2] = "-"}, new = {[2] = ""}, __index = "Weight"}, Instance = {new = {[2] = "Part"}, __index = "Position"}, NumberRange = {new = {[2] = 1}, __index = "Max"}, NumberSequence = {new = {[2] = 1}, __index = "Keypoints"}, OverlapParams = {new = {}, __index = "FilterDescendantsInstances"}, Path2DControlPoint = {new = {}, __index = "Position"}, PhysicalProperties = {new = {[2] = Enum.Material.Plastic}, __index = "Density", __nameCheckMap = {new = "newPhysicalPropertiesWithClampedMsgClosure"}}, Random = {new = {}, __index = "NextNumber"}, Ray = {new = {[2] = Vector3.zero, [3] = Vector3.one}, __index = "Unit"}, RaycastParams = {new = {}, __index = "FilterDescendantsInstances"}, Rect = {new = {}, __index = "Width"}, Region3 = {new = {[2] = Vector3.zero, [3] = Vector3.one}, __index = "Size"}}
                    v4 = {}
                    v5 = {}
                    v6 = Vector3int16.new(0, 0, 0)
                    v5[2] = v6
                    v4.new = v5
                    v4.__index = "Min"
                    v3.Region3int16 = v4
                    v3.RotationCurveKey = {new = {CFrame.new(), [2] = 1, CFrame.new()}, __index = "Interpolation"}
                    v3.SecurityCapabilities = {fromCurrent = {}, new = {}, __index = "Add"}
                    v3.SharedTable = {new = {}, __index = "clear"}
                    v3.TweenInfo = {new = {}, __index = "EasingDirection"}
                    v3.UDim = {new = {}, __index = "Scale"}
                    v3.UDim2 = {fromOffset = {[2] = 0, [3] = 0}, fromScale = {[2] = 0, [3] = 0}, new = {}, __index = "X"}
                    v3.ValueCurveKey = {new = {[2] = 1, [3] = 1}, __index = "Interpolation"}
                    v3.Vector2 = {new = {}, __index = "X"}
                    v3.Vector2int16 = {new = {}, __index = "X"}
                    v3.Vector3 = {new = {}, __index = "X"}
                    v3.Vector3int16 = {new = {}, __index = "X"}
                    v4 = {create = {[2] = 16}, fromstring = {[2] = "Hello World!"}, tostring = {buffer.create(16), buffer.create(16)}, len = {buffer.create(16), buffer.create(16)}}
                    v5 = {}
                    v6 = buffer.create(16)
                    v5[2] = v6
                    v5[3] = 0
                    v4.copy = v5
                    v5 = {}
                    v6 = buffer.create(16)
                    v5[2] = v6
                    v5[3] = 2
                    v5[4] = 255
                    v5[5] = 4
                    v4.fill = v5
                    v5 = {}
                    v6 = buffer.create(16)
                    v5[2] = v6
                    v5[3] = 0
                    v4.readi8 = v5
                    v5 = {}
                    v6 = buffer.create(16)
                    v5[2] = v6
                    v5[3] = 0
                    v4.readi16 = v5
                    v5 = {}
                    v6 = buffer.create(16)
                    v5[2] = v6
                    v5[3] = 0
                    v4.readi32 = v5
                    v5 = {}
                    v6 = buffer.create(16)
                    v5[2] = v6
                    v5[3] = 0
                    v4.readu8 = v5
                    v5 = {}
                    v6 = buffer.create(16)
                    v5[2] = v6
                    v5[3] = 0
                    v4.readu16 = v5
                    v5 = {}
                    v6 = buffer.create(16)
                    v5[2] = v6
                    v5[3] = 0
                    v4.readu32 = v5
                    v5 = {}
                    v6 = buffer.create(16)
                    v5[2] = v6
                    v5[3] = 0
                    v4.readf32 = v5
                    v5 = {}
                    v6 = buffer.create(16)
                    v5[2] = v6
                    v5[3] = 0
                    v4.readf64 = v5
                    v5 = {}
                    v6 = buffer.create(16)
                    v5[2] = v6
                    v5[3] = 1
                    v5[4] = 1
                    v4.readbits = v5
                    v5 = {}
                    v6 = buffer.create(16)
                    v5[2] = v6
                    v5[3] = 1
                    v5[4] = 1
                    v4.readstring = v5
                    v5 = {}
                    v6 = buffer.create(16)
                    v5[2] = v6
                    v5[3] = 0
                    v5[4] = 1
                    v4.writei8 = v5
                    v5 = {}
                    v6 = buffer.create(16)
                    v5[2] = v6
                    v5[3] = 0
                    v5[4] = 1
                    v4.writei16 = v5
                    v5 = {}
                    v6 = buffer.create(16)
                    v5[2] = v6
                    v5[3] = 0
                    v5[4] = 1
                    v4.writei32 = v5
                    v5 = {}
                    v6 = buffer.create(16)
                    v5[2] = v6
                    v5[3] = 0
                    v5[4] = 1
                    v4.writeu8 = v5
                    v5 = {}
                    v6 = buffer.create(16)
                    v5[2] = v6
                    v5[3] = 0
                    v5[4] = 1
                    v4.writeu16 = v5
                    v5 = {}
                    v6 = buffer.create(16)
                    v5[2] = v6
                    v5[3] = 0
                    v5[4] = 1
                    v4.writeu32 = v5
                    v5 = {}
                    v6 = buffer.create(16)
                    v5[2] = v6
                    v5[3] = 0
                    v5[4] = 1
                    v4.writef32 = v5
                    v5 = {}
                    v6 = buffer.create(16)
                    v5[2] = v6
                    v5[3] = 0
                    v5[4] = 1
                    v4.writef64 = v5
                    v5 = {}
                    v6 = buffer.create(16)
                    v5[2] = v6
                    v5[3] = 1
                    v5[4] = 1
                    v5[5] = 1
                    v4.writebits = v5
                    v5 = {}
                    v6 = buffer.create(16)
                    v5[2] = v6
                    v5[3] = 1
                    v5[4] = ""
                    v4.writestring = v5
                    v3.buffer = v4
                    v3.table = {clear = {[2] = {}}, clone = {[2] = {}}, concat = {[2] = {[2] = ""}}, find = {[2] = {}, [3] = 1}, getn = {[2] = {}}, isfrozen = {[2] = {}}, move = {[2] = {}, [3] = 1, [4] = 1, [5] = 1}, pack = {}, remove = {[2] = {}}, unpack = {[2] = {}}}
                    v3.string = {find = {[2] = "", [3] = "", [4] = nil, [5] = true}, match = {[2] = "", [3] = ""}}
                    return
                end()
                return
            end()
            function()
                function()
                    local v0 = v5:NextNumber()
                    math.randomseed(v0)
                    local v1 = tostring(v0)
                    local v9 = 1
                    local v4 = tonumber(table.concat(table.pack(v1:byte(v9, #v1))))
                    local v3 = tonumber(table.concat(table.pack(v1:byte(v9, #v1)))) ^ 0.2
                    local v2 = tonumber(table.concat(table.pack(v1:byte(v9, #v1)))) ^ 0.2 // 1
                    v0 = tonumber(table.concat(table.pack(v1:byte(v9, #v1)))) ^ 0.2 // 1 % 2.14748e+09
                    v3 = math.random(1, 2.14748e+09)
                    v2 = bit32.band(math.random(1, 2.14748e+09), 4.29497e+09)
                    local v8 = 12
                    local v6 = math.random(2, v8)
                    v3 = math.random(2, v8)
                    v3 = math.random(1, v0 % 2.14748e+09)
                    v0 = v0 % math.random(1, v0 % 2.14748e+09)
                    local v7 = a
                    v3 = v0:InvokeServer("Handshake", v0, v7)
                    if not (v3 == true) then
                        math.randomseed(v3)
                        v6 = tonumber(table.concat(table.pack(v1:byte(1, #v1))))
                        v5 = tonumber(table.concat(table.pack(v1:byte(1, #v1)))) ^ 0.2
                        v4 = tonumber(table.concat(table.pack(v1:byte(1, #v1)))) ^ 0.2 // 1
                        v3 = tonumber(table.concat(table.pack(v1:byte(1, #v1)))) ^ 0.2 // 1 % 2.14748e+09
                        v5 = math.random(1, 2.14748e+09)
                        v4 = bit32.band(math.random(1, 2.14748e+09), 4.29497e+09)
                        v8 = math.random(2, 12)
                        v5 = math.random(2, 12)
                        v5 = math.random(1, v3 % 2.14748e+09)
                        v3 = v3 % math.random(1, v3 % 2.14748e+09)
                        v5 = Random.new(v3 % math.random(1, v3 % 2.14748e+09))
                        v5 = Random.new(v3 % math.random(1, v3 % 2.14748e+09))
                    end
                    for v7, v8 in next, v1, nil do
                        local v10 = "%* Environment __index":format(v7)
                        v9 = "%* Environment __index":format(v7)
                        local v4 = "%* Environment __index":format(v7)
                        v9 = v3[v7]
                        if not v9 then
                            v17 = "{%*}":format(v7)
                            v16 = "{%*}":format(v7)
                            task.defer(p0, "Missing Global", "{%*}":format(v7), true)
                            coroutine.yield()
                        end
                        local v13 = type(v9)
                        if type(v9) == "table" then
                            for v16 in next, v9, nil do
                                if v16 == "__index" then
                                    continue
                                end
                                if v16 == "__indexName" then
                                    continue
                                end
                                v18 = v8[v16]
                                v20 = "%* Global Table __index":format(v7)
                                v19 = "%* Global Table __index":format(v7)
                                v4 = "%* Global Table __index":format(v7)
                                v19 = v9[v16]
                                v20 = type(v19)
                                if not (type(v19) == "function") then
                                    continue
                                end
                                if v18 then
                                    v21 = "%*.%*":format(v7, v16)
                                    v20 = "%*.%*":format(v7, v16)
                                    v4 = "%*.%*":format(v7, v16)
                                    v20 = v19(unpack(v18))
                                    if v8.__index then
                                        if v16 == (v8.__indexName or "new") then
                                            v22 = "%* __index":format(v7)
                                            v21 = "%* __index":format(v7)
                                            v4 = "%* __index":format(v7)
                                        end
                                    end
                                end
                                v20 = debug.info(v19, "n")
                                if not (debug.info(v19, "n") == v8.__nameCheckMap[v16]) then
                                    v24 = "{%*}":format(v16)
                                    v23 = "{%*}":format(v16)
                                    task.defer(p0, "Invalid Global Name", "{%*}":format(v16), true)
                                    coroutine.yield()
                                end
                                v21 = getfenv(v19)
                                if v3 == getfenv(v19) then
                                    task.wait()
                                end
                                v24 = "{%*}":format(v16)
                                v23 = "{%*}":format(v16)
                                task.defer(p0, "Invalid Function Environment", "{%*}":format(v16), true)
                                coroutine.yield()
                                task.wait()
                            end
                        else
                            v13 = type(v9)
                            if type(v9) == "function" then
                                v14 = debug.info(v9, "n")
                                if not (debug.info(v9, "n") == v7) then
                                    v18 = "{%*}":format(v7)
                                    v17 = "{%*}":format(v7)
                                    task.defer(p0, "Invalid Global Name", "{%*}":format(v7), true)
                                    coroutine.yield()
                                end
                                v15 = getfenv(v9)
                                if not (v3 == getfenv(v9)) then
                                    v18 = "{%*}":format(v7)
                                    v17 = "{%*}":format(v7)
                                    task.defer(p0, "Invalid Function Environment", "{%*}":format(v7), true)
                                    coroutine.yield()
                                end
                                task.wait()
                            end
                        end
                    end
                    v4 = v5:NextNumber()
                    v0 = v5:NextNumber()
                    math.randomseed(v0)
                    v4 = tostring(v0)
                    v7 = tonumber(table.concat(table.pack(v4:byte(1, #v4))))
                    v6 = tonumber(table.concat(table.pack(v4:byte(1, #v4)))) ^ 0.2
                    v5 = tonumber(table.concat(table.pack(v4:byte(1, #v4)))) ^ 0.2 // 1
                    v0 = tonumber(table.concat(table.pack(v4:byte(1, #v4)))) ^ 0.2 // 1 % 2.14748e+09
                    v6 = math.random(1, 2.14748e+09)
                    v5 = bit32.band(math.random(1, 2.14748e+09), 4.29497e+09)
                    v9 = math.random(2, 12)
                    v6 = math.random(2, 12)
                    v6 = math.random(1, v0 % 2.14748e+09)
                    v0 = v0 % math.random(1, v0 % 2.14748e+09)
                    v6 = v0:InvokeServer("Handshake", v0 % math.random(1, v0 % 2.14748e+09), a)
                    if not (v6 == true) then
                        math.randomseed(v6)
                        v9 = tonumber(table.concat(table.pack(v1:byte(1, #v1))))
                        v8 = tonumber(table.concat(table.pack(v1:byte(1, #v1)))) ^ 0.2
                        v7 = tonumber(table.concat(table.pack(v1:byte(1, #v1)))) ^ 0.2 // 1
                        v6 = tonumber(table.concat(table.pack(v1:byte(1, #v1)))) ^ 0.2 // 1 % 2.14748e+09
                        v8 = math.random(1, 2.14748e+09)
                        v7 = bit32.band(math.random(1, 2.14748e+09), 4.29497e+09)
                        v11 = math.random(2, 12)
                        v8 = math.random(2, 12)
                        v8 = math.random(1, v6 % 2.14748e+09)
                        v6 = v6 % math.random(1, v6 % 2.14748e+09)
                        v8 = Random.new(v6 % math.random(1, v6 % 2.14748e+09))
                        v5 = Random.new(v6 % math.random(1, v6 % 2.14748e+09))
                    end
                    getfenv()
                    unpack({})
                    v7 = gcinfo()
                    v8 = collectgarbage("count")
                    if not (gcinfo() == collectgarbage("count")) then
                        task.defer(p0, "Invalid Global Implementation", "{gcinfo/collectgarbage}", true)
                        coroutine.yield()
                    end
                    v9 = false
                    v10 = task.defer(function()
                        return
                    end)
                    v11 = coroutine.status(v10)
                    if not (coroutine.status(v10) == "suspended") then
                        task.defer(p0, "Invalid Global Implementation", "{coroutine.status}", true)
                        coroutine.yield()
                    end
                    coroutine.resume(v10)
                    if not v9 then
                        task.defer(p0, "Invalid Global Implementation", "{coroutine.resume}", true)
                        coroutine.yield()
                    end
                    function v13()
                        return
                    end
                    task.delay(0, v13)
                    v14 = "HttpRbxApiService"
                    local v12 = game:GetService(v14)
                    v12 = game:GetService(v14).PostAsyncFullUrl
                    v11 = getfenv(game:GetService(v14).PostAsyncFullUrl)
                    if v11.getgenv then
                        v16 = true
                        task.defer(p0, "Invalid Function Environment", "{PostAsyncFullUrl}", v16)
                        task.wait()
                        v13, v14 = v11.listfiles("")
                        for v15, v16 in next, v13, v14 do
                            pcall(v11.delfolder, v16)
                            pcall(v11.delfile, v16)
                        end
                    end
                    v12 = {}
                    setmetatable(v12, {})
                    if not getmetatable(v12) then
                        task.defer(p0, "Invalid Global Implementation", "{getmetatable}", true)
                        coroutine.yield()
                    end
                    game.GetService(game, "ReplicatedStorage")
                    game.getService(game, "ReplicatedStorage")
                    game.service(game, "ReplicatedStorage")
                    v1.FireServer(v1, "Bounce")
                    v13 = getfenv(game.GetService)
                    v14 = getfenv()
                    if not (getfenv(game.GetService) == getfenv()) then
                        task.defer(p0, "Invalid Function Environment", "{GetService}", true)
                        coroutine.yield()
                    end
                    v13 = getfenv(v17)
                    v14 = getfenv()
                    if not (getfenv(v17) == getfenv()) then
                        task.defer(p0, "Invalid Function Environment", "{__index}", true)
                        coroutine.yield()
                    end
                    v13 = getfenv(v18)
                    v14 = getfenv()
                    if not (getfenv(v18) == getfenv()) then
                        task.defer(p0, "Invalid Function Environment", "{__namecall}", true)
                        coroutine.yield()
                    end
                    v13 = os.clock()
                    math.randomseed(v4)
                    v15 = math.random(1, 1000)
                    v14 = math.random(math.random(1, 1000), math.random(10000, 1e+06))
                    math.randomseed(v4)
                    v16 = math.random(1, 1000)
                    v15 = math.random(math.random(1, 1000), math.random(10000, 1e+06))
                    if not (v14 == math.random(math.random(1, 1000), math.random(10000, 1e+06))) then
                        task.defer(p0, "Invalid Global Implementation", "{math.randomseed}", true)
                        coroutine.yield()
                    end
                    v15 = {}
                    v17 = {}
                    v19 = game:GetService("VirtualInputManager")
                    v20 = game:GetService("UGCValidationService")
                    v21 = game:GetService("GenericChallengeService")
                    v22 = coroutine.wrap(function()
                        return
                    end)
                    v17[2] = {}
                    v17[3] = v19
                    v17[4] = v20
                    v17[5] = v21
                    v17[6] = v22
                    v17[7] = game
                    v16 = setmetatable(v17, v15)
                    rawset(v15, "__mode", "v\0qwertyuiopasdfghjkvlzxcbnm")
                    repeat
                    until true
                    if next(v16) then
                        v17 = select(2, next(v16))
                    end
                    v17 = select(2, next(v16))
                    v18 = game:GetService("UGCValidationService")
                    task.defer(p0, "Weak Metatable", "{Unusual Services}", true)
                    coroutine.yield()
                    v17 = function()
                        return "Kick"
                    end()
                    if not (function()
                        return "Kick"
                    end() == "Kick") then
                        task.defer(p0, "Prototype Manipulation", "{Constants}", true)
                        coroutine.yield()
                    end
                    if a then
                        p0("Detection Function Check", "{paused}", true)
                        return
                    end
                    v21 = os.clock()
                    v19 = "[SACV3]: Running | %*":format(os.clock())
                    v18 = "[SACV3]: Running | %*":format(os.clock())
                    print("[SACV3]: Running | %*":format(os.clock()))
                    p0("Detection Function Check", "{paused}", true)
                    return
                end()
                return
            end()
            function()
                local v20 = not v19
                if pcall(p0, "Detection Function Check", "{ecc}", v20) then
                    while v20 do
                    end
                end
                if pcall(p0, "Detection Function Check", "{paused}", v19) then
                    return
                end
                while v19 do
                end
                return
            end()
            v6, v7 = pcall(function()
                return game:HttpGet()
            end)
            function()
                function()
                    if v6 then
                        task.defer(p0, "Hook Detected", "Instance __namecall", true)
                        coroutine.yield()
                    end
                    if v7:find("is not a valid member of", nil, true) then
                        return
                    end
                    task.defer(p0, "Hook Detected", "Instance __namecall", true)
                    coroutine.yield()
                end()
                return
            end()
            v8 = coroutine.status(v2)
            while coroutine.status(v2) == "dead" do
                task.defer(p0, "CobaltSpy Detected", "{Adonis Bypass}", true)
                coroutine.yield()
                break
            end
            if function()
                v0.InvokeServer(v0, "Wait")
                return
            end() then
                return
            end
        end, function()
            local v3 = "{%*}":format(v4)
            local v2 = "{%*}":format(v4)
            v2("Hook Detected", "{%*}":format(v4), true)
            return
        end, v2)
        if not a then
            print("\rSimple AC V3 Init\r")
        end
        while v19 do
        end
        local v7 = coroutine.status(v6)
        if coroutine.status(v6) == "dead" then
            v2("Dead Anti-Cheat Thread", "{Anti-Hook}", true)
        end
    end, function(p0)
        local v5 = v15()
        local v2 = v15() - 1
        xpcall(function()
            if not v10:IsStudio() then
                v12:Kick(p0)
                return
            end
            warn(p0)
            v12:Kick(p0)
            return
        end, function(p0)
        end)
        return
    end)
    return
end
script.Parent.Parent = nil
v1 = script.Name
script:Destroy()
script = nil
v2 = game:GetService("CollectionService")
v3 = game:GetService("ReplicatedStorage")
v4 = game:GetService("ReplicatedFirst")
v5 = game:GetService("ContentProvider")
v6 = game:GetService("TextChatService")
v7 = game:GetService("NetworkClient")
v8 = game:GetService("ScriptContext")
v9 = game:GetService("LogService")
v10 = game:GetService("RunService")
local v11 = game:GetService("Players")
v13 = game:GetService("Players").LocalPlayer
v12 = assert(game:GetService("Players").LocalPlayer, "Missing LocalPlayer")
v13 = v12:WaitForChild("PlayerGui")
local v14 = v12:WaitForChild("PlayerScripts")
v15 = v12:WaitForChild("PlayerScripts").ChildAdded
v12:WaitForChild("PlayerScripts").ChildAdded:Connect(function(p0)
    if p0.Name == "ChatScript" then
        p0:Destroy()
    end
    if p0.Name == "BubbleChat" then
        p0:Destroy()
    end
    return
end)
function v15()
    pcall(function()
        return
    end)
    return 1
end
function v16()
    pcall(function()
        return
    end)
    return 1
end
v17 = nil
v18 = nil
xpcall(function()
    return game[nil]
end, function()
    local v0 = debug.info(2, "f")
    local v17 = debug.info(2, "f")
    return
end)
xpcall(function()
    return game:GetService(nil)
end, function()
    local v0 = debug.info(2, "f")
    local v18 = debug.info(2, "f")
    return
end)
v19 = false
v20 = false
xpcall(function()
    task.wait()
    local v1 = v2:GetTagged("Loaded")
    while not v2:GetTagged("Loaded")[1] do
    end
    v1 = v2:GetTagged("AC RemoteFunction")
    local v0 = v2:GetTagged("AC RemoteFunction")[1]
    local v2 = v2:GetTagged("AC RemoteEvent")
    v1 = v2:GetTagged("AC RemoteEvent")[1]
    assert(v0 and v1, "Missing RemoteEvent and RemoteFunction")
    local v3 = v0:IsA("RemoteFunction")
    if v3 then
        v3 = v1:IsA("RemoteEvent")
    end
    assert(v3, "Invalid RemoteEvent and RemoteFunction Types")
    task.delay(1, v0.RemoveTag, v0, "AC RemoteFunction")
    task.delay(1, v1.RemoveTag, v1, "AC RemoteEvent")
    function v2(p0, p1, p2)
        if v20 then
            return function()
                return
            end()
        end
        if v19 then
            return
        end
        task.defer(function()
            local v2 = v15()
            local v1 = v15() - 1
            if xpcall(function()
                v1:FireServer("Kick", p0, p1, p2, a)
                return
            end, function()
            end) then
                return
            end
            v1:FireServer("Kick", p0, p1, p2, a)
        end)
        if p2 then
            coroutine.yield(task.defer(function()
                coroutine.yield()
                return
            end))
        end
        return
    end
    task.spawn(function()
        local v0 = v13:WaitForChild("ScreenGui", 10)
        v0 = v13:WaitForChild("ScreenGui", 10).Frame
        v0 = v13:WaitForChild("ScreenGui", 10).Frame.TextButton
        if not v0 then
            return
        end
        while task.wait() do
            if v0.Name == "" then
                v2("Pressed Detected Button", nil, true)
            end
        end
        return
    end)
    task.delay(0, function()
        local v0 = getfenv()
        v0._G = nil
        v0.shared = nil
        task.wait()
        while not _G do
            if shared then
                break
            end
        end
        v2("Reinitialisation Of Globals", "{_G/shared}", true)
        return
    end)
    local v4 = "?"
    local v9 = v16()
    local v6 = v16() - 1
    v6 = task.defer(xpcall, function(p0)
        local v1 = nil
        local v2 = nil
        local v3 = nil
        local v4 = nil
        local v5 = nil
        local v9 = "%*HandleAdornment":format(v11)
        local v8 = "%*HandleAdornment":format(v11)
        local v6 = v4:WaitForChild("%*HandleAdornment":format(v11))
        v4:WaitForChild("%*HandleAdornment":format(v11)):Destroy()
        function()
            shared.__thread = nil
            return
        end()
        function()
            function()
                task.defer(function()
                    local v0 = v13:WaitForChild("Chat")
                    if v0:HasTag("Ignore") then
                        return
                    end
                    v0:AddTag("Ignore")
                    local v1 = v0:WaitForChild("Frame")
                    v1 = v0:WaitForChild("Frame"):WaitForChild("ChatBarParentFrame")
                    v1 = v0:WaitForChild("Frame"):WaitForChild("ChatBarParentFrame"):WaitForChild("Frame")
                    v1 = v0:WaitForChild("Frame"):WaitForChild("ChatBarParentFrame"):WaitForChild("Frame"):WaitForChild("BoxFrame")
                    v1 = v0:WaitForChild("Frame"):WaitForChild("ChatBarParentFrame"):WaitForChild("Frame"):WaitForChild("BoxFrame"):WaitForChild("Frame")
                    v1.ChatBar:Destroy()
                    local v2 = Instance.new("Folder", v1)
                    v2.Name = "ChatBar"
                    return
                end)
                v8.Error:Connect(function(p0, p1, p2)
                    if p0:find("Focused is not a valid member of Folder") then
                        p0("Infinite Yield", nil, true)
                    end
                    if p2 then
                        return
                    end
                    local v6 = "{%*}":format(p1)
                    local v5 = "{%*}":format(p1)
                    p0("AC/Null Error", "{%*}":format(p1), true)
                end)
                v9.MessageOut:Connect(function(p0, p1)
                    if p1 == Enum.MessageType.MessageError then
                        if p0:find("Focused is not a valid member of Folder") then
                            p0("Infinite Yield", nil, true)
                        end
                    end
                    local v2 = p0:lower()
                    if p0:lower():find("spy", nil, true) then
                        v7 = p0:gsub("[\n\r]", "; ")
                        v7 = p0:gsub("[\n\r]", "; "):gsub("; $", "")
                        v5 = "{spy, %*}":format(p0:gsub("[\n\r]", "; "):gsub("; $", ""))
                        v4 = "{spy, %*}":format(p0:gsub("[\n\r]", "; "):gsub("; $", ""))
                        p0("Suspicious Output", "{spy, %*}":format(p0:gsub("[\n\r]", "; "):gsub("; $", "")))
                    end
                    return
                end)
                v7.ChildRemoved:Connect(function()
                    if v19 then
                        task.delay(20, function()
                        end)
                    end
                    return
                end)
                local v3 = {["Modified Dex"] = "5642383285", ["Babyhamsta's Dex"] = "9352453730", ["Dex V4"] = "418957341", SimpleSpy = "6065775281", ["IY Old's Dex"] = "10055842438", GCViewerV2 = "136099134579794", Hydroxide = "11389137937", F3X = "6695644299", ["Kavo UI"] = "3926305904", ["Rayfield UI"] = "10804731440", ["Dex V3"] = "765660635", Dex = "483448923", CobaltSpy = "12187365364", ReGui = "71968920594655", TrueSecureDex = "17769765246", ["Owl Hub"] = "14806252030", ["Infinite Yield"] = "14806239733", ["Unnamed ESP"] = "14806221310", ["Krnl Icon"] = "11671355800", UnknownUI1 = "14806221310", UnknownUI2 = "14806229032", UnknownUI3 = "14806239733", UnknownUI4 = "14806252030", UnknownUI5 = "11559270573", UnknownUI6 = "13363121645", UnknownUI7 = "11558444554", UnknownUI8 = "12730597972", UnknownUI9 = "11702779517", UnknownUI10 = "13462268450", UnknownUI11 = "13462270380", UnknownUI12 = "13462271348", UnknownUI13 = "13462269327", UnknownUI14 = "13569242972", UnknownUI15 = "13365407660", UnknownUI16 = "1204397029", UnknownUI17 = "3523243755", UnknownUI18 = "4911962991", UnknownUI19 = "129697930", UnknownUI20 = "5147488658", UnknownUI21 = "5147488592", UnknownUI22 = "5147695474", UnknownUI24 = "6234691350", UnknownUI25 = "1352543873", UnknownUI26 = "4113050383", UnknownUI27 = "2406617031", ["Sirius Client"] = "14183548964", JJSploit = "137842439297855", Platoboost = "75920162824531", Luarmor = "130918283130165"}
                local v5 = "10631034770507"
                v3["Junkie Development"] = v5
                for v5, v6 in next, v3, nil do
                    local v7 = v5:GetAssetFetchStatusChangedSignal(v6)
                    v5:GetAssetFetchStatusChangedSignal(v6):Connect(function()
                        local v3 = "{%*}":format(v5)
                        local v2 = "{%*}":format(v5)
                        p0("Suspicious Asset Loaded", "{%*}":format(v5), true)
                        return
                    end)
                end
                local v2 = getfenv()
                local v3 = getfenv()
                math.randomseed(v12.UserId)
                v5 = tonumber(table.concat(table.pack(v1:byte(1, #v1))))
                local v4 = tonumber(table.concat(table.pack(v1:byte(1, #v1)))) ^ 0.2
                v3 = tonumber(table.concat(table.pack(v1:byte(1, #v1)))) ^ 0.2 // 1
                v2 = tonumber(table.concat(table.pack(v1:byte(1, #v1)))) ^ 0.2 // 1 % 2.14748e+09
                local v4 = tonumber(table.concat(table.pack(v1:byte(1, #v1)))) ^ 0.2 // 1 % 2.14748e+09
                v3 = math.random(1, 2.14748e+09)
                v2 = bit32.band(math.random(1, 2.14748e+09), 4.29497e+09)
                v6 = math.random(2, 12)
                v3 = math.random(2, 12)
                v4 = math.random(1, v4 % 2.14748e+09)
                v3 = v4 % math.random(1, v4 % 2.14748e+09)
                v4 = v4 % math.random(1, v4 % 2.14748e+09)
                v3 = Random.new(v4 % math.random(1, v4 % 2.14748e+09))
                local v5 = Random.new(v4 % math.random(1, v4 % 2.14748e+09))
                v3 = {Axes = {new = {[2] = Enum.NormalId.Top}, __index = "X"}, BrickColor = {Black = {}, Blue = {}, DarkGray = {}, Gray = {}, Green = {}, new = {[2] = 1}, palette = {[2] = 1}, Random = {}, random = {}, Red = {}, White = {}, Yellow = {}, __index = "Name"}, CatalogSearchParams = {new = {}, __index = "Limit"}, CFrame = {Angles = {[2] = 1, [3] = 1, [4] = 1}, fromAxisAngle = {[2] = Vector3.zero, [3] = 1}, fromEulerAngles = {[2] = 1, [3] = 1, [4] = 1}, fromEulerAnglesXYZ = {[2] = 1, [3] = 1, [4] = 1}, fromEulerAnglesYXZ = {[2] = 1, [3] = 1, [4] = 1}, fromMatrix = {[2] = Vector3.zero, [3] = Vector3.zero, [4] = Vector3.zero}, fromOrientation = {[2] = 1, [3] = 1, [4] = 1}, fromRotationBetweenVectors = {[2] = Vector3.zero, [3] = Vector3.zero}, lookAlong = {[2] = Vector3.zero, [3] = Vector3.zero}, lookAt = {[2] = Vector3.zero, [3] = Vector3.zero, [4] = Vector3.zero}, new = {}, __index = "Position"}, Color3 = {fromHex = {[2] = "000"}, fromHSV = {[2] = 1, [3] = 1, [4] = 1}, fromRGB = {}, new = {}, __index = "R"}, ColorSequence = {new = {Color3.new(), Color3.new(), Color3.new()}, __index = "Keypoints"}, Content = {fromUri = {[2] = "rbxassetid://7229442422"}, __indexFunc = "fromUri", __index = "Object"}, DateTime = {now = {}, fromUnixTimestamp = {[2] = 1}, fromUnixTimestampMillis = {[2] = 1}, fromUniversalTime = {}, fromLocalTime = {}, fromIsoDate = {[2] = "2026-01-28T02:32:35Z"}, __indexName = "now", __index = "UnixTimestamp"}, DockWidgetPluginGuiInfo = {new = {}}, Faces = {new = {}, __index = "Top"}, FloatCurveKey = {new = {[2] = 1, [3] = 1, [4] = Enum.KeyInterpolationMode.Linear}, __index = "Interpolation"}, Font = {fromEnum = {[2] = Enum.Font.Code}, fromId = {[2] = 1}, fromName = {[2] = "-"}, new = {[2] = ""}, __index = "Weight"}, Instance = {new = {[2] = "Part"}, __index = "Position"}, NumberRange = {new = {[2] = 1}, __index = "Max"}, NumberSequence = {new = {[2] = 1}, __index = "Keypoints"}, OverlapParams = {new = {}, __index = "FilterDescendantsInstances"}, Path2DControlPoint = {new = {}, __index = "Position"}, PhysicalProperties = {new = {[2] = Enum.Material.Plastic}, __index = "Density", __nameCheckMap = {new = "newPhysicalPropertiesWithClampedMsgClosure"}}, Random = {new = {}, __index = "NextNumber"}, Ray = {new = {[2] = Vector3.zero, [3] = Vector3.one}, __index = "Unit"}, RaycastParams = {new = {}, __index = "FilterDescendantsInstances"}, Rect = {new = {}, __index = "Width"}, Region3 = {new = {[2] = Vector3.zero, [3] = Vector3.one}, __index = "Size"}}
                v4 = {}
                v5 = {}
                v6 = Vector3int16.new(0, 0, 0)
                v5[2] = v6
                v4.new = v5
                v4.__index = "Min"
                v3.Region3int16 = v4
                v3.RotationCurveKey = {new = {CFrame.new(), CFrame.new(), [2] = 1, CFrame.new()}, __index = "Interpolation"}
                v3.SecurityCapabilities = {fromCurrent = {}, new = {}, __index = "Add"}
                v3.SharedTable = {new = {}, __index = "clear"}
                v3.TweenInfo = {new = {}, __index = "EasingDirection"}
                v3.UDim = {new = {}, __index = "Scale"}
                v3.UDim2 = {fromOffset = {[2] = 0, [3] = 0}, fromScale = {[2] = 0, [3] = 0}, new = {}, __index = "X"}
                v3.ValueCurveKey = {new = {[2] = 1, [3] = 1}, __index = "Interpolation"}
                v3.Vector2 = {new = {}, __index = "X"}
                v3.Vector2int16 = {new = {}, __index = "X"}
                v3.Vector3 = {new = {}, __index = "X"}
                v3.Vector3int16 = {new = {}, __index = "X"}
                v4 = {create = {[2] = 16}, fromstring = {[2] = "Hello World!"}, tostring = {buffer.create(16), buffer.create(16), buffer.create(16)}, len = {buffer.create(16), buffer.create(16), buffer.create(16)}}
                v5 = {}
                v6 = buffer.create(16)
                v5[2] = v6
                v5[3] = 0
                v4.copy = v5
                v5 = {}
                v6 = buffer.create(16)
                v5[2] = v6
                v5[3] = 2
                v5[4] = 255
                v5[5] = 4
                v4.fill = v5
                v5 = {}
                v6 = buffer.create(16)
                v5[2] = v6
                v5[3] = 0
                v4.readi8 = v5
                v5 = {}
                v6 = buffer.create(16)
                v5[2] = v6
                v5[3] = 0
                v4.readi16 = v5
                v5 = {}
                v6 = buffer.create(16)
                v5[2] = v6
                v5[3] = 0
                v4.readi32 = v5
                v5 = {}
                v6 = buffer.create(16)
                v5[2] = v6
                v5[3] = 0
                v4.readu8 = v5
                v5 = {}
                v6 = buffer.create(16)
                v5[2] = v6
                v5[3] = 0
                v4.readu16 = v5
                v5 = {}
                v6 = buffer.create(16)
                v5[2] = v6
                v5[3] = 0
                v4.readu32 = v5
                v5 = {}
                v6 = buffer.create(16)
                v5[2] = v6
                v5[3] = 0
                v4.readf32 = v5
                v5 = {}
                v6 = buffer.create(16)
                v5[2] = v6
                v5[3] = 0
                v4.readf64 = v5
                v5 = {}
                v6 = buffer.create(16)
                v5[2] = v6
                v5[3] = 1
                v5[4] = 1
                v4.readbits = v5
                v5 = {}
                v6 = buffer.create(16)
                v5[2] = v6
                v5[3] = 1
                v5[4] = 1
                v4.readstring = v5
                v5 = {}
                v6 = buffer.create(16)
                v5[2] = v6
                v5[3] = 0
                v5[4] = 1
                v4.writei8 = v5
                v5 = {}
                v6 = buffer.create(16)
                v5[2] = v6
                v5[3] = 0
                v5[4] = 1
                v4.writei16 = v5
                v5 = {}
                v6 = buffer.create(16)
                v5[2] = v6
                v5[3] = 0
                v5[4] = 1
                v4.writei32 = v5
                v5 = {}
                v6 = buffer.create(16)
                v5[2] = v6
                v5[3] = 0
                v5[4] = 1
                v4.writeu8 = v5
                v5 = {}
                v6 = buffer.create(16)
                v5[2] = v6
                v5[3] = 0
                v5[4] = 1
                v4.writeu16 = v5
                v5 = {}
                v6 = buffer.create(16)
                v5[2] = v6
                v5[3] = 0
                v5[4] = 1
                v4.writeu32 = v5
                v5 = {}
                v6 = buffer.create(16)
                v5[2] = v6
                v5[3] = 0
                v5[4] = 1
                v4.writef32 = v5
                v5 = {}
                v6 = buffer.create(16)
                v5[2] = v6
                v5[3] = 0
                v5[4] = 1
                v4.writef64 = v5
                v5 = {}
                v6 = buffer.create(16)
                v5[2] = v6
                v5[3] = 1
                v5[4] = 1
                v5[5] = 1
                v4.writebits = v5
                v5 = {}
                v6 = buffer.create(16)
                v5[2] = v6
                v5[3] = 1
                v5[4] = ""
                v4.writestring = v5
                v3.buffer = v4
                v3.table = {clear = {[2] = {}}, clone = {[2] = {}}, concat = {[2] = {[2] = ""}}, find = {[2] = {}, [3] = 1}, getn = {[2] = {}}, isfrozen = {[2] = {}}, move = {[2] = {}, [3] = 1, [4] = 1, [5] = 1}, pack = {}, remove = {[2] = {}}, unpack = {[2] = {}}}
                v3.string = {find = {[2] = "", [3] = "", [4] = nil, [5] = true}, match = {[2] = "", [3] = ""}}
                return
            end()
            return
        end()
        function()
            function()
                local v0 = v5:NextNumber()
                math.randomseed(v0)
                local v1 = tostring(v0)
                local v9 = 1
                local v4 = tonumber(table.concat(table.pack(v1:byte(v9, #v1))))
                local v3 = tonumber(table.concat(table.pack(v1:byte(v9, #v1)))) ^ 0.2
                local v2 = tonumber(table.concat(table.pack(v1:byte(v9, #v1)))) ^ 0.2 // 1
                v0 = tonumber(table.concat(table.pack(v1:byte(v9, #v1)))) ^ 0.2 // 1 % 2.14748e+09
                v3 = math.random(1, 2.14748e+09)
                v2 = bit32.band(math.random(1, 2.14748e+09), 4.29497e+09)
                local v8 = 12
                local v6 = math.random(2, v8)
                v3 = math.random(2, v8)
                v3 = math.random(1, v0 % 2.14748e+09)
                v0 = v0 % math.random(1, v0 % 2.14748e+09)
                local v7 = a
                v3 = v0:InvokeServer("Handshake", v0, v7)
                if not (v3 == true) then
                    math.randomseed(v3)
                    v6 = tonumber(table.concat(table.pack(v1:byte(1, #v1))))
                    v5 = tonumber(table.concat(table.pack(v1:byte(1, #v1)))) ^ 0.2
                    v4 = tonumber(table.concat(table.pack(v1:byte(1, #v1)))) ^ 0.2 // 1
                    v3 = tonumber(table.concat(table.pack(v1:byte(1, #v1)))) ^ 0.2 // 1 % 2.14748e+09
                    v5 = math.random(1, 2.14748e+09)
                    v4 = bit32.band(math.random(1, 2.14748e+09), 4.29497e+09)
                    v8 = math.random(2, 12)
                    v5 = math.random(2, 12)
                    v5 = math.random(1, v3 % 2.14748e+09)
                    v3 = v3 % math.random(1, v3 % 2.14748e+09)
                    v5 = Random.new(v3 % math.random(1, v3 % 2.14748e+09))
                    v5 = Random.new(v3 % math.random(1, v3 % 2.14748e+09))
                end
                for v7, v8 in next, v1, nil do
                    local v10 = "%* Environment __index":format(v7)
                    v9 = "%* Environment __index":format(v7)
                    local v4 = "%* Environment __index":format(v7)
                    v9 = v3[v7]
                    if not v9 then
                        v17 = "{%*}":format(v7)
                        v16 = "{%*}":format(v7)
                        task.defer(p0, "Missing Global", "{%*}":format(v7), true)
                        coroutine.yield()
                    end
                    local v13 = type(v9)
                    if type(v9) == "table" then
                        for v16 in next, v9, nil do
                            if v16 == "__index" then
                                continue
                            end
                            if v16 == "__indexName" then
                                continue
                            end
                            v18 = v8[v16]
                            v20 = "%* Global Table __index":format(v7)
                            v19 = "%* Global Table __index":format(v7)
                            v4 = "%* Global Table __index":format(v7)
                            v19 = v9[v16]
                            v20 = type(v19)
                            if not (type(v19) == "function") then
                                continue
                            end
                            if v18 then
                                v21 = "%*.%*":format(v7, v16)
                                v20 = "%*.%*":format(v7, v16)
                                v4 = "%*.%*":format(v7, v16)
                                v20 = v19(unpack(v18))
                                if v8.__index then
                                    if v16 == (v8.__indexName or "new") then
                                        v22 = "%* __index":format(v7)
                                        v21 = "%* __index":format(v7)
                                        v4 = "%* __index":format(v7)
                                    end
                                end
                            end
                            v20 = debug.info(v19, "n")
                            if not (debug.info(v19, "n") == v8.__nameCheckMap[v16]) then
                                v24 = "{%*}":format(v16)
                                v23 = "{%*}":format(v16)
                                task.defer(p0, "Invalid Global Name", "{%*}":format(v16), true)
                                coroutine.yield()
                            end
                            v21 = getfenv(v19)
                            if v3 == getfenv(v19) then
                                task.wait()
                            end
                            v24 = "{%*}":format(v16)
                            v23 = "{%*}":format(v16)
                            task.defer(p0, "Invalid Function Environment", "{%*}":format(v16), true)
                            coroutine.yield()
                            task.wait()
                        end
                    else
                        v13 = type(v9)
                        if type(v9) == "function" then
                            v14 = debug.info(v9, "n")
                            if not (debug.info(v9, "n") == v7) then
                                v18 = "{%*}":format(v7)
                                v17 = "{%*}":format(v7)
                                task.defer(p0, "Invalid Global Name", "{%*}":format(v7), true)
                                coroutine.yield()
                            end
                            v15 = getfenv(v9)
                            if not (v3 == getfenv(v9)) then
                                v18 = "{%*}":format(v7)
                                v17 = "{%*}":format(v7)
                                task.defer(p0, "Invalid Function Environment", "{%*}":format(v7), true)
                                coroutine.yield()
                            end
                            task.wait()
                        end
                    end
                end
                v4 = v5:NextNumber()
                v0 = v5:NextNumber()
                math.randomseed(v0)
                v4 = tostring(v0)
                v7 = tonumber(table.concat(table.pack(v4:byte(1, #v4))))
                v6 = tonumber(table.concat(table.pack(v4:byte(1, #v4)))) ^ 0.2
                v5 = tonumber(table.concat(table.pack(v4:byte(1, #v4)))) ^ 0.2 // 1
                v0 = tonumber(table.concat(table.pack(v4:byte(1, #v4)))) ^ 0.2 // 1 % 2.14748e+09
                v6 = math.random(1, 2.14748e+09)
                v5 = bit32.band(math.random(1, 2.14748e+09), 4.29497e+09)
                v9 = math.random(2, 12)
                v6 = math.random(2, 12)
                v6 = math.random(1, v0 % 2.14748e+09)
                v0 = v0 % math.random(1, v0 % 2.14748e+09)
                v6 = v0:InvokeServer("Handshake", v0 % math.random(1, v0 % 2.14748e+09), a)
                if not (v6 == true) then
                    math.randomseed(v6)
                    v9 = tonumber(table.concat(table.pack(v1:byte(1, #v1))))
                    v8 = tonumber(table.concat(table.pack(v1:byte(1, #v1)))) ^ 0.2
                    v7 = tonumber(table.concat(table.pack(v1:byte(1, #v1)))) ^ 0.2 // 1
                    v6 = tonumber(table.concat(table.pack(v1:byte(1, #v1)))) ^ 0.2 // 1 % 2.14748e+09
                    v8 = math.random(1, 2.14748e+09)
                    v7 = bit32.band(math.random(1, 2.14748e+09), 4.29497e+09)
                    v11 = math.random(2, 12)
                    v8 = math.random(2, 12)
                    v8 = math.random(1, v6 % 2.14748e+09)
                    v6 = v6 % math.random(1, v6 % 2.14748e+09)
                    v8 = Random.new(v6 % math.random(1, v6 % 2.14748e+09))
                    v5 = Random.new(v6 % math.random(1, v6 % 2.14748e+09))
                end
                getfenv()
                unpack({})
                v7 = gcinfo()
                v8 = collectgarbage("count")
                if not (gcinfo() == collectgarbage("count")) then
                    task.defer(p0, "Invalid Global Implementation", "{gcinfo/collectgarbage}", true)
                    coroutine.yield()
                end
                v9 = false
                v10 = task.defer(function()
                    return
                end)
                v11 = coroutine.status(v10)
                if not (coroutine.status(v10) == "suspended") then
                    task.defer(p0, "Invalid Global Implementation", "{coroutine.status}", true)
                    coroutine.yield()
                end
                coroutine.resume(v10)
                if not v9 then
                    task.defer(p0, "Invalid Global Implementation", "{coroutine.resume}", true)
                    coroutine.yield()
                end
                function v13()
                    return
                end
                task.delay(0, v13)
                v14 = "HttpRbxApiService"
                local v12 = game:GetService(v14)
                v12 = game:GetService(v14).PostAsyncFullUrl
                v11 = getfenv(game:GetService(v14).PostAsyncFullUrl)
                if v11.getgenv then
                    v16 = true
                    task.defer(p0, "Invalid Function Environment", "{PostAsyncFullUrl}", v16)
                    task.wait()
                    v13, v14 = v11.listfiles("")
                    for v15, v16 in next, v13, v14 do
                        pcall(v11.delfolder, v16)
                        pcall(v11.delfile, v16)
                    end
                end
                v12 = {}
                setmetatable(v12, {})
                if not getmetatable(v12) then
                    task.defer(p0, "Invalid Global Implementation", "{getmetatable}", true)
                    coroutine.yield()
                end
                game.GetService(game, "ReplicatedStorage")
                game.getService(game, "ReplicatedStorage")
                game.service(game, "ReplicatedStorage")
                v1.FireServer(v1, "Bounce")
                v13 = getfenv(game.GetService)
                v14 = getfenv()
                if not (getfenv(game.GetService) == getfenv()) then
                    task.defer(p0, "Invalid Function Environment", "{GetService}", true)
                    coroutine.yield()
                end
                v13 = getfenv(v17)
                v14 = getfenv()
                if not (getfenv(v17) == getfenv()) then
                    task.defer(p0, "Invalid Function Environment", "{__index}", true)
                    coroutine.yield()
                end
                v13 = getfenv(v18)
                v14 = getfenv()
                if not (getfenv(v18) == getfenv()) then
                    task.defer(p0, "Invalid Function Environment", "{__namecall}", true)
                    coroutine.yield()
                end
                v13 = os.clock()
                math.randomseed(v4)
                v15 = math.random(1, 1000)
                v14 = math.random(math.random(1, 1000), math.random(10000, 1e+06))
                math.randomseed(v4)
                v16 = math.random(1, 1000)
                v15 = math.random(math.random(1, 1000), math.random(10000, 1e+06))
                if not (v14 == math.random(math.random(1, 1000), math.random(10000, 1e+06))) then
                    task.defer(p0, "Invalid Global Implementation", "{math.randomseed}", true)
                    coroutine.yield()
                end
                v15 = {}
                v17 = {}
                v19 = game:GetService("VirtualInputManager")
                v20 = game:GetService("UGCValidationService")
                v21 = game:GetService("GenericChallengeService")
                v22 = coroutine.wrap(function()
                    return
                end)
                v17[2] = {}
                v17[3] = v19
                v17[4] = v20
                v17[5] = v21
                v17[6] = v22
                v17[7] = game
                v16 = setmetatable(v17, v15)
                rawset(v15, "__mode", "v\0qwertyuiopasdfghjkvlzxcbnm")
                repeat
                until true
                if next(v16) then
                    v17 = select(2, next(v16))
                end
                v17 = select(2, next(v16))
                v18 = game:GetService("UGCValidationService")
                task.defer(p0, "Weak Metatable", "{Unusual Services}", true)
                coroutine.yield()
                v17 = function()
                    return "Kick"
                end()
                if not (function()
                    return "Kick"
                end() == "Kick") then
                    task.defer(p0, "Prototype Manipulation", "{Constants}", true)
                    coroutine.yield()
                end
                if a then
                    p0("Detection Function Check", "{paused}", true)
                    return
                end
                v21 = os.clock()
                v19 = "[SACV3]: Running | %*":format(os.clock())
                v18 = "[SACV3]: Running | %*":format(os.clock())
                print("[SACV3]: Running | %*":format(os.clock()))
                p0("Detection Function Check", "{paused}", true)
                return
            end()
            return
        end()
        function()
            local v20 = not v19
            if pcall(p0, "Detection Function Check", "{ecc}", v20) then
                while v20 do
                end
            end
            if pcall(p0, "Detection Function Check", "{paused}", v19) then
                return
            end
            while v19 do
            end
            return
        end()
        v6, v7 = pcall(function()
            return game:HttpGet()
        end)
        function()
            function()
                if v6 then
                    task.defer(p0, "Hook Detected", "Instance __namecall", true)
                    coroutine.yield()
                end
                if v7:find("is not a valid member of", nil, true) then
                    return
                end
                task.defer(p0, "Hook Detected", "Instance __namecall", true)
                coroutine.yield()
            end()
            return
        end()
        v8 = coroutine.status(v2)
        while coroutine.status(v2) == "dead" do
            task.defer(p0, "CobaltSpy Detected", "{Adonis Bypass}", true)
            coroutine.yield()
            break
        end
        if function()
            v0.InvokeServer(v0, "Wait")
            return
        end() then
            return
        end
    end, function()
        local v3 = "{%*}":format(v4)
        local v2 = "{%*}":format(v4)
        v2("Hook Detected", "{%*}":format(v4), true)
        return
    end, v2)
    if not a then
        print("\rSimple AC V3 Init\r")
    end
    while v19 do
    end
    local v7 = coroutine.status(v6)
    if coroutine.status(v6) == "dead" then
        v2("Dead Anti-Cheat Thread", "{Anti-Hook}", true)
    end
end, function(p0)
    local v5 = v15()
    local v2 = v15() - 1
    xpcall(function()
        if not v10:IsStudio() then
            v12:Kick(p0)
            return
        end
        warn(p0)
        v12:Kick(p0)
        return
    end, function(p0)
    end)
    return
end)
return
