local
    tick, workspace, TweenInfo, xpcall, builtinTonumber, string,
    NumberSequence, error, NumberRange, math, NumberSequenceKeypoint, builtinGetmetatable,
    table, rawequal, ColorSequenceKeypoint, coroutine, os, rawset,
    tostring, UserSettings, CFrame, Color3, UDim2, assert,
    builtinNext, Vector2, pairs, setmetatable, UDim, Enum,
    typeof, Instance, builtinType, pcall, RaycastParams, task,
    builtinSelect, ColorSequence, bit32, ipairs, Vector3, unpack,
    game, builtinRawget
=
    tick, workspace, TweenInfo, xpcall, tonumber, string,
    NumberSequence, error, NumberRange, math, NumberSequenceKeypoint, getmetatable,
    table, rawequal, ColorSequenceKeypoint, coroutine, os, rawset,
    tostring, UserSettings, CFrame, Color3, UDim2, assert,
    next, Vector2, pairs, setmetatable, UDim, Enum,
    typeof, Instance, type, pcall, RaycastParams, task,
    select, ColorSequence, bit32, ipairs, Vector3, (unpack or table.unpack),
    game, rawget


local scriptGlobals = {}
local environment = (getfenv and getfenv(0)) or _G

local function lookupGlobal(name)
    local value = rawget(scriptGlobals, name)
    if value ~= nil then return value end
    value = environment and environment[name]
    if value ~= nil then return value end
    local getGlobal = environment and environment.getgenv
    if getGlobal then
        local shared = getGlobal()
        value = shared and shared[name]
        if value ~= nil then return value end
    end
    return _G[name]
end

local function packArguments(...)
    return {n = select("#", ...), ...}
end

local function resolveIterator(iterator, state, key)
    if type(iterator) == "table" then
        local meta = getmetatable(iterator)
        local iterate = type(meta) == "table" and rawget(meta, "__iter")
        if type(iterate) == "function" then
            iterator, state, key = iterate(iterator)
        else
            iterator, state, key = next, iterator, nil
        end
    end


    local function advance(currentState, currentKey)
        return iterator(currentState, currentKey)
    end
    return advance, state, key
end


task.spawn(function()
    repeat
        task.wait(0.2)
    until game:IsLoaded()
    local players = lookupGlobal("cloneref")(game:GetService("Players"))
    local replicatedStorage = lookupGlobal("cloneref")(game:GetService("ReplicatedStorage"))
    local userInputService = lookupGlobal("cloneref")(game:GetService("UserInputService"))
    local runService = lookupGlobal("cloneref")(game:GetService("RunService"))
    local tweenService = lookupGlobal("cloneref")(game:GetService("TweenService"))
    local stats = lookupGlobal("cloneref")(game:GetService("Stats"))
    local debris = lookupGlobal("cloneref")(game:GetService("Debris"))
    local coreGui = lookupGlobal("cloneref")(game:GetService("CoreGui"))
    local httpService = lookupGlobal("cloneref")(game:GetService("HttpService"))
    local workspace2 = lookupGlobal("cloneref")(game:GetService("Workspace"))
    local player = players.LocalPlayer
    local signal
    if not player then
        signal = players:GetPropertyChangedSignal("LocalPlayer")
        signal:Wait()
        player = players.LocalPlayer
    end
    local startedAt = os.clock()
    while player:GetAttribute("Loaded") ~= true and os.clock() - startedAt < 8 do
        task.wait(0.15)
    end
    local character = player.Character
    local startedAt2 = os.clock()
    while not character and os.clock() - startedAt2 < 5 do
        task.wait(0.1)
        character = player.Character
    end
    local startedAt3
    if character then
        startedAt3 = os.clock()
        while character:GetAttribute("AntiExploitLoaded") ~= true and os.clock() - startedAt3 < 5 do
            task.wait(0.15)
        end
    end
    local function safeRequire(moduleScript)
        local result = lookupGlobal("getthreadidentity") and lookupGlobal("getthreadidentity")()
        local result2 = lookupGlobal("require")
        local success, result3 = pcall(result2, moduleScript)
        local result4 = result
        if result then
            result4 = lookupGlobal("setthreadidentity")
        end
        if result4 then
            local result5 = lookupGlobal("setthreadidentity")
            pcall(result5, result)
        end
        local result6 = success
        if success then
            result6 = result3
        end
        if not result6 then
            result6 = nil
        end
        return result6
    end
    local logoId = "rbxassetid://84528526044551"
    local discordLink = "https://discord.gg/zmclonetab"
    local validKey = "bLidikBol"
    local keyExpirySeconds = 86400
    local dataFolder = "Aeris"
    local keySessionPath = "Aeris/key_session.json"
    local configsFolder = "Aeris/configs"
    local windUI = "ad"
    local autoloadPath = "Aeris/configs/_autoload.txt"
    local function ensureDataFolders()
        if lookupGlobal("isfolder") and lookupGlobal("makefolder") then
            if not lookupGlobal("isfolder")(dataFolder) then
                lookupGlobal("makefolder")(dataFolder)
            end
            if not lookupGlobal("isfolder")(configsFolder) then
                lookupGlobal("makefolder")(configsFolder)
            end
        end
    end
    pcall(ensureDataFolders)
    local function getGuiParent()
        local function handler()
            return lookupGlobal("gethui")()
        end
        local success, result = pcall(handler)
        local result2 = success
        if success then
            result2 = result
        end
        if not result2 then
            result2 = coreGui
        end
        return result2
    end
    local gradientItems = {}
    local connection = nil
    local function startGradientUpdates()
        if not connection and #gradientItems ~= 0 then
            local renderStepped = runService.RenderStepped
            connection = renderStepped:Connect(function(value)
                local result = #gradientItems
                local result2 = tonumber(result) - -1
                local result3, gradient
                for index = result2 + -1, 1, -1 do
                    result3 = gradientItems[index]
                    gradient = result3.gradient
                    if gradient and gradient.Parent then
                        gradient.Rotation = (gradient.Rotation + value * result3.speed) % 360
                    else
                        gradientItems[index] = gradientItems[#gradientItems]
                        gradientItems[#gradientItems] = nil
                    end
                end
                if #gradientItems == 0 and connection then
                    local connection2 = connection
                    connection2:Disconnect()
                    connection = nil
                end
            end)
        end
    end
    local function registerGradient(gradient, value)
        local insert = not gradient
        if not insert then
            local result = gradientItems
            local result2
            insert, result, result2 = ipairs(result)
            insert, result, result2 = resolveIterator(insert, result, result2)
            local matched = false
            for key, item in insert, result, result2 do
                if item.gradient == gradient then
                    matched = true
                    break
                end
            end
            if not matched then
                insert = table.insert
                result = gradientItems
                local result3 = {gradient = gradient}
                local result4 = value
                if not value then
                    result4 = 95
                end
                result3.speed = result4
                insert(result, result3)
                startGradientUpdates()
            end
        end
    end
    local function applyShimmerStroke(parent, value)
        local stroke = Instance.new("UIStroke")
        local stroke2 = stroke
        local thickness = value
        if not value then
            thickness = 2
        end
        stroke2.Thickness = thickness
        stroke.Color = Color3.fromRGB(255, 255, 255)
        stroke.Transparency = 0.1
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        stroke.Parent = parent
        local gradient = Instance.new("UIGradient")
        local gradient2 = gradient
        local new = ColorSequence.new
        local result = ColorSequenceKeypoint.new(0, Color3.fromRGB(160, 60, 255))
        local result2 = ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255))
        local new2 = ColorSequenceKeypoint.new
        gradient2.Color = new({result, result2, new2(1, Color3.fromRGB(160, 60, 255))})
        gradient.Rotation = 0
        gradient.Parent = stroke
        registerGradient(gradient, 95)
        return stroke, gradient
    end
    if (function()
        local result = function()
            local result = {}
            local function loadStoredData()
                local decodedData = lookupGlobal("isfile") and lookupGlobal("isfile")(keySessionPath)
                if decodedData then
                    local httpService2 = httpService
                    decodedData = httpService2:JSONDecode(lookupGlobal("readfile")(keySessionPath))
                    if builtinType(decodedData) == "table" then
                        result = decodedData
                    end
                end
            end
            pcall(loadStoredData)
            return result
        end
        local result2 = function(value)
            local result = value
            local function saveStoredData()
                if lookupGlobal("isfolder") and lookupGlobal("makefolder") and not lookupGlobal("isfolder")(dataFolder) then
                    lookupGlobal("makefolder")(dataFolder)
                end
                local result2 = lookupGlobal("writefile")
                if result2 then
                    result2 = lookupGlobal("writefile")
                    local keySessionPath2 = keySessionPath
                    local httpService2 = httpService
                    result2(keySessionPath2, httpService2:JSONEncode(result or {}))
                end
            end
            pcall(saveStoredData)
        end
        local result3 = function()
            local userId = player.UserId
            local result3 = tostring(userId)
            local result4 = result()
            local result5 = result4
            local result6 = result4[result3]
            local result7 = result6
            local result8 = builtinType(result6) == "table" and result6.key == validKey
            local timestamp
            if result8 then
                timestamp = result6.timestamp
                result8 = builtinType(timestamp) == "number"
            end
            if result8 then
                if os.time() - result7.timestamp < keyExpirySeconds then
                    return true
                end
                result5[result3] = nil
                result2(result5)
            end
            return false
        end
        local result4 = function()
            local userId = player.UserId
            local result3 = tostring(userId)
            local result4 = result()
            result4[result3] = {key = validKey, timestamp = os.time()}
            result2(result4)
        end
        local result5 = function()
            local function showSplashScreen()
                local result = getGuiParent()
                local child = result:FindFirstChild("Aeris_SplashScreen")
                if child then
                    child:Destroy()
                end
            end
            pcall(showSplashScreen)
            local aerisSplashScreen = Instance.new("ScreenGui")
            aerisSplashScreen.Name = "Aeris_SplashScreen"
            aerisSplashScreen.ResetOnSpawn = false
            aerisSplashScreen.IgnoreGuiInset = true
            aerisSplashScreen.DisplayOrder = 999999
            aerisSplashScreen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            aerisSplashScreen.Parent = getGuiParent()
            local whiteOverlay = Instance.new("Frame")
            whiteOverlay.Name = "WhiteOverlay"
            whiteOverlay.Size = UDim2.fromScale(1, 1)
            whiteOverlay.Position = UDim2.fromScale(0, 0)
            whiteOverlay.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            whiteOverlay.BackgroundTransparency = 1
            whiteOverlay.BorderSizePixel = 0
            whiteOverlay.ZIndex = 10
            whiteOverlay.Parent = aerisSplashScreen
            local topShadow = Instance.new("Frame")
            topShadow.Name = "TopShadow"
            topShadow.Size = UDim2.new(1, 0, 0, 120)
            topShadow.Position = UDim2.fromScale(0, 0)
            topShadow.BackgroundColor3 = Color3.fromRGB(165, 120, 230)
            topShadow.BackgroundTransparency = 1
            topShadow.BorderSizePixel = 0
            topShadow.ZIndex = 11
            topShadow.Parent = whiteOverlay
            local gradient = Instance.new("UIGradient")
            gradient.Rotation = 90
            local gradient2 = gradient
            local new = NumberSequence.new
            local result = NumberSequenceKeypoint.new(0, 0.35)
            gradient2.Transparency = new({result, NumberSequenceKeypoint.new(1, 1)})
            gradient.Parent = topShadow
            local parent = Instance.new("Frame")
            parent.Size = UDim2.fromOffset(320, 280)
            parent.Position = UDim2.fromScale(0.5, 0.5)
            parent.AnchorPoint = Vector2.new(0.5, 0.5)
            parent.BackgroundTransparency = 1
            parent.ZIndex = 12
            parent.Parent = whiteOverlay
            local aerisLogo = Instance.new("ImageLabel")
            aerisLogo.Name = "AerisLogo"
            aerisLogo.Size = UDim2.fromOffset(150, 150)
            aerisLogo.Position = UDim2.new(0.5, 0, 0, 80)
            aerisLogo.AnchorPoint = Vector2.new(0.5, 0.5)
            aerisLogo.BackgroundTransparency = 1
            aerisLogo.Image = logoId
            aerisLogo.ImageTransparency = 1
            aerisLogo.ScaleType = Enum.ScaleType.Fit
            aerisLogo.ZIndex = 13
            aerisLogo.Parent = parent
            local title = Instance.new("TextLabel")
            title.Name = "Title"
            title.Size = UDim2.new(1, 0, 0, 48)
            title.Position = UDim2.new(0.5, 0, 0, 195)
            title.AnchorPoint = Vector2.new(0.5, 0.5)
            title.BackgroundTransparency = 1
            title.Text = "Aeris."
            title.Font = Enum.Font.GothamBlack
            title.TextSize = 42
            title.TextColor3 = Color3.fromRGB(120, 40, 210)
            title.TextTransparency = 1
            title.ZIndex = 13
            title.Parent = parent
            local subtitle = Instance.new("TextLabel")
            subtitle.Name = "Subtitle"
            subtitle.Size = UDim2.new(1, 0, 0, 30)
            subtitle.Position = UDim2.new(0.5, 0, 0, 235)
            subtitle.AnchorPoint = Vector2.new(0.5, 0.5)
            subtitle.BackgroundTransparency = 1
            subtitle.Text = "All for you"
            subtitle.Font = Enum.Font.GothamBold
            subtitle.TextSize = 22
            subtitle.TextColor3 = Color3.fromRGB(60, 20, 110)
            subtitle.TextTransparency = 1
            subtitle.ZIndex = 13
            subtitle.Parent = parent
            local result2 = TweenInfo.new(0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
            local tweenService2 = tweenService
            local create = tweenService2.Create
            local result3 = create(tweenService2, whiteOverlay, result2, {BackgroundTransparency = 0})
            local tweenService3 = tweenService
            local create2 = tweenService3.Create
            local result4 = create2(tweenService3, topShadow, result2, {BackgroundTransparency = 0.15})
            result4:Play()
            local tweenService4 = tweenService
            local create3 = tweenService4.Create
            local result5 = create3(tweenService4, aerisLogo, result2, {ImageTransparency = 0, Size = UDim2.fromOffset(175, 175)})
            result5:Play()
            local tweenService5 = tweenService
            local create4 = tweenService5.Create
            local result6 = create4(tweenService5, title, result2, {TextTransparency = 0})
            result6:Play()
            local tweenService6 = tweenService
            local create5 = tweenService6.Create
            local result7 = create5(tweenService6, subtitle, result2, {TextTransparency = 0})
            result7:Play()
            result3:Play()
            local completed = result3.Completed
            completed:Wait()
            task.wait(1)
            local result8 = TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
            local tweenService7 = tweenService
            local create6 = tweenService7.Create
            local result9 = create6(tweenService7, whiteOverlay, result8, {BackgroundTransparency = 1})
            local tweenService8 = tweenService
            local create7 = tweenService8.Create
            local result10 = create7(tweenService8, topShadow, result8, {BackgroundTransparency = 1})
            result10:Play()
            local tweenService9 = tweenService
            local create8 = tweenService9.Create
            local result11 = create8(tweenService9, aerisLogo, result8, {ImageTransparency = 1, Size = UDim2.fromOffset(145, 145)})
            result11:Play()
            local tweenService10 = tweenService
            local create9 = tweenService10.Create
            local result12 = create9(tweenService10, title, result8, {TextTransparency = 1})
            result12:Play()
            local tweenService11 = tweenService
            local create10 = tweenService11.Create
            local result13 = create10(tweenService11, subtitle, result8, {TextTransparency = 1})
            result13:Play()
            result9:Play()
            local completed2 = result9.Completed
            completed2:Wait()
            aerisSplashScreen:Destroy()
        end
        local result6 = function()
            local result = false
            local function handler()
                local result = getGuiParent()
                local child = result:FindFirstChild("Aeris_KeySystem")
                if child then
                    child:Destroy()
                end
            end
            pcall(handler)
            result4()
            result = true
            while true do
                task.wait(0.1)
                if result then
                    break
                end
            end
        end
        local result7 = function()
            local result = ""
            local success = lookupGlobal("identifyexecutor")
            local result2, result3
            if success then
                result2 = lookupGlobal("identifyexecutor")
                success, result2 = pcall(result2)
                local result4 = result2
                if success then
                    success = result2 ~= nil
                end
                if success then
                    result = tostring(result4)
                end
                success = result == ""
                if not success then
                    if success then
                        result2 = lookupGlobal("getexecutorname")
                        success, result2 = pcall(result2)
                        result3 = result2
                        if success then
                            success = result2 ~= nil
                        end
                        if success then
                            result = tostring(result3)
                        end
                    end
                    return string.lower(result)
                end
            end
            local success2 = lookupGlobal("getexecutorname")
            if success2 then
                result2 = lookupGlobal("getexecutorname")
                success2, result2 = pcall(result2)
                result3 = result2
                if success2 then
                    success2 = result2 ~= nil
                end
                if success2 then
                    result = tostring(result3)
                end
            end
            return string.lower(result)
        end
        local result8 = function()
            local function handler()
                local result = getGuiParent()
                local child = result:FindFirstChild("Aeris_UnsupportedExecutor")
                if child then
                    child:Destroy()
                end
            end
            pcall(handler)
            local aerisUnsupportedExecutor = Instance.new("ScreenGui")
            local aerisUnsupportedExecutor2 = aerisUnsupportedExecutor
            aerisUnsupportedExecutor.Name = "Aeris_UnsupportedExecutor"
            aerisUnsupportedExecutor.ResetOnSpawn = false
            aerisUnsupportedExecutor.IgnoreGuiInset = true
            aerisUnsupportedExecutor.DisplayOrder = 999999
            aerisUnsupportedExecutor.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            aerisUnsupportedExecutor.Parent = getGuiParent()
            local mainFrame = Instance.new("Frame")
            local parent = mainFrame
            mainFrame.Name = "MainFrame"
            parent.Size = UDim2.fromOffset(0, 0)
            parent.Position = UDim2.fromScale(0.5, 0.5)
            parent.AnchorPoint = Vector2.new(0.5, 0.5)
            parent.BackgroundColor3 = Color3.fromRGB(35, 18, 58)
            parent.BackgroundTransparency = 1
            parent.ClipsDescendants = true
            parent.Active = true
            parent.Draggable = true
            parent.Parent = aerisUnsupportedExecutor2
            Instance.new("UICorner", parent).CornerRadius = UDim.new(0, 14)
            local gradient = Instance.new("UIGradient")
            local gradient2 = gradient
            local new = ColorSequence.new
            local result = ColorSequenceKeypoint.new(0, Color3.fromRGB(165, 110, 245))
            local new2 = ColorSequenceKeypoint.new
            gradient.Color = new({result, new2(1, Color3.fromRGB(245, 235, 255))})
            gradient2.Rotation = 45
            gradient2.Parent = parent
            applyShimmerStroke(parent, 2.5)
            local textLabel = Instance.new("TextLabel")
            textLabel.Size = UDim2.new(1, -30, 0, 36)
            textLabel.Position = UDim2.fromOffset(15, 18)
            textLabel.BackgroundTransparency = 1
            textLabel.Text = "MINZ | UNSUPPORTED EXECUTOR"
            textLabel.Font = Enum.Font.GothamBlack
            textLabel.TextSize = 19
            textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            textLabel.TextStrokeTransparency = 0.6
            textLabel.TextStrokeColor3 = Color3.fromRGB(90, 30, 160)
            textLabel.Parent = parent
            local textLabel2 = Instance.new("TextLabel")
            textLabel2.Size = UDim2.new(1, -44, 0, 56)
            textLabel2.Position = UDim2.fromOffset(22, 64)
            textLabel2.BackgroundTransparency = 1
            textLabel2.Text = "Aeris Hub is not supported on Xeno and Solara. Please use another executor."
            textLabel2.Font = Enum.Font.GothamBold
            textLabel2.TextSize = 14
            textLabel2.TextWrapped = true
            textLabel2.TextColor3 = Color3.fromRGB(245, 230, 255)
            textLabel2.TextStrokeTransparency = 0.75
            textLabel2.Parent = parent
            local closeButton = Instance.new("TextButton")
            closeButton.Name = "CloseButton"
            closeButton.Size = UDim2.new(0.5, 0, 0, 42)
            closeButton.Position = UDim2.new(0.25, 0, 0, 140)
            closeButton.BackgroundColor3 = Color3.fromRGB(130, 60, 220)
            closeButton.BackgroundTransparency = 0.45
            closeButton.Text = "Close"
            closeButton.Font = Enum.Font.GothamBold
            closeButton.TextSize = 15
            closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
            closeButton.AutoButtonColor = true
            closeButton.Parent = parent
            Instance.new("UICorner", closeButton).CornerRadius = UDim.new(0, 10)
            applyShimmerStroke(closeButton, 1.8)
            local tweenService2 = tweenService
            local create = tweenService2.Create
            local result2 = TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
            local result3 = {Size = UDim2.fromOffset(450, 204), BackgroundTransparency = 0.22}
            local result4 = create(tweenService2, parent, result2, result3)
            result4:Play()
            local mouseButton1Click = closeButton.MouseButton1Click
            mouseButton1Click:Connect(function()
                local tweenService2 = tweenService
                local create = tweenService2.Create
                local parent2 = parent
                local result = TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In)
                local result2 = create(tweenService2, parent2, result, {Size = UDim2.fromOffset(0, 0), BackgroundTransparency = 1})
                result2:Play()
                local completed = result2.Completed
                completed:Wait()
                local aerisUnsupportedExecutor = aerisUnsupportedExecutor2
                aerisUnsupportedExecutor:Destroy()
            end)
        end
        if not result3() then
            result6()
        end
        local result9 = result7()
        if not result9:find("xeno", 1, true) and not result9:find("solara", 1, true) then
            result5()
            task.spawn(function()
                local result
                while true do
                    if task.wait(60) then
                        if not result3() then
                            result = 9
                            break
                        end
                    else
                        result = 15
                        break
                    end
                end
                if result == 9 then
                    local function handler()
                        local player2 = player
                        player2:Kick("[Aeris] Your 24-hour key session has expired. Please re-inject and enter your key again.")
                    end
                    pcall(handler)
                end
            end)
            return true
        end
        result8()
        return false
    end)() then
        windUI = lookupGlobal("loadstring")(game:HttpGet("https://github.com/Footagesus/WindUI/releases/download/1.6.66/main.lua"))()
        local windUI2 = windUI
        local function handler()
            local windUI2 = windUI
            local addTheme = windUI2.AddTheme
            addTheme(windUI2, {
                Name = "Aeris Purple",
                Accent = Color3.fromRGB(170, 85, 255),
                Background = Color3.fromRGB(24, 14, 38),
                Outline = Color3.fromRGB(235, 215, 255),
                Text = Color3.fromRGB(255, 255, 255),
                Button = Color3.fromRGB(52, 28, 82),
                Icon = Color3.fromRGB(200, 140, 255),
            })
        end
        pcall(handler)
        local createWindow = windUI.CreateWindow
        local result = {}
        result.Title = "MinZ HUB | MinZ"
        result.Icon = "rbxassetid://84528526044551"
        result.Author = "Aeris. All for you"
        result.Folder = "AERIS_WINDUI"
        result.Size = UDim2.fromOffset(600, 480)
        result.Theme = "Aeris Purple"
        result.Transparent = true
        result.HasOutline = true
        createWindow = createWindow(windUI, result)
        local function handler2()
            local result = createWindow
            local editOpenButton = result.EditOpenButton
            editOpenButton(result, {Enabled = false})
        end
        pcall(handler2)
        task.spawn(function()
            task.wait(0.5)
            local function handler()
                local result = getGuiParent()
                local getChildren = result.GetChildren
                local result2, result3, result4 = pairs(getChildren(result))
                result2, result3, result4 = resolveIterator(result2, result3, result4)
                local listValues, result5, name, result6, result7, result8, new, result9, result10, result11, new2, fromRGB, result12
                for key, item in result2, result3, result4 do
                    result12 = item
                    result5 = item:IsA("ScreenGui") and item.Name ~= "Aeris_WindUI_Toggle"
                    if result5 then
                        result5 = item.Name == "WindUI"
                        if not result5 then
                            name = item.Name
                            result5 = name:find("WindUI", 1, true)
                        end
                        if not result5 then
                            name = result12.Name
                            result5 = name:find("Aeris", 1, true)
                        end
                    end
                    if result5 then
                        name = result12.GetDescendants
                        result5, name, result6 = pairs(name(result12))
                        result5, name, result6 = resolveIterator(result5, name, result6)
                        for key2, item2 in result5, name, result6 do
                            result7 = item2:IsA("UIStroke") and item2.Thickness >= 1
                            if result7 then
                                result7 = item2:FindFirstChildOfClass("UIGradient") or Instance.new("UIGradient", item2)
                                result8 = result7
                                new = ColorSequence.new
                                result9 = {}
                                result10 = ColorSequenceKeypoint.new(0, Color3.fromRGB(160, 60, 255))
                                result11 = ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255))
                                new2 = ColorSequenceKeypoint.new
                                fromRGB = Color3.fromRGB
                                listValues = packArguments(result10, result11, new2(1, fromRGB(160, 60, 255)))
                                for listIndex = 1, listValues.n do
                                    result9[1 + listIndex - 1] = listValues[listIndex]
                                end
                                result8.Color = new(result9)
                                registerGradient(result7, 66)
                            end
                        end
                    end
                end
            end
            pcall(handler)
        end);
        (function()
            local function handler()
                local result = getGuiParent()
                local child = result:FindFirstChild("Aeris_WindUI_Toggle")
                if child then
                    child:Destroy()
                end
            end
            pcall(handler)
            local aerisWindUIToggle = Instance.new("ScreenGui")
            aerisWindUIToggle.Name = "Aeris_WindUI_Toggle"
            aerisWindUIToggle.ResetOnSpawn = false
            aerisWindUIToggle.IgnoreGuiInset = true
            aerisWindUIToggle.Parent = getGuiParent()
            local menuToggle = Instance.new("TextButton")
            menuToggle.Name = "MenuToggle"
            menuToggle.Size = UDim2.fromOffset(56, 56)
            menuToggle.Position = UDim2.new(0, 15, 0.5, -28)
            menuToggle.BackgroundColor3 = Color3.fromRGB(235, 220, 255)
            menuToggle.BackgroundTransparency = 0.15
            menuToggle.Text = ""
            menuToggle.AutoButtonColor = true
            menuToggle.ZIndex = 100
            menuToggle.Parent = aerisWindUIToggle
            Instance.new("UICorner", menuToggle).CornerRadius = UDim.new(0, 14)
            applyShimmerStroke(menuToggle, 2.2)
            local logoIcon = Instance.new("ImageLabel")
            logoIcon.Name = "LogoIcon"
            logoIcon.Size = UDim2.fromScale(0.76, 0.76)
            logoIcon.Position = UDim2.fromScale(0.5, 0.5)
            logoIcon.AnchorPoint = Vector2.new(0.5, 0.5)
            logoIcon.BackgroundTransparency = 1
            logoIcon.Image = logoId
            logoIcon.ScaleType = Enum.ScaleType.Fit
            logoIcon.ZIndex = 101
            logoIcon.Parent = menuToggle
            local result = true
            local function handler2(value)
                if value ~= nil then
                    result = value == true
                else
                    result = not result
                end
                local function handler()
                    local result2
                    if result then
                        result2 = createWindow
                        result2:Open()
                    else
                        result2 = createWindow
                        result2:Close()
                    end
                end
                pcall(handler)
            end
            lookupGlobal("getgenv")().AerisToggleMenu = handler2
            local result2 = false
            local result3 = nil
            local result4 = nil
            local position = nil
            local result5 = false
            local inputBegan = menuToggle.InputBegan
            inputBegan:Connect(function(value)
                local position2 = value.UserInputType == Enum.UserInputType.MouseButton1 or value.UserInputType == Enum.UserInputType.Touch
                if position2 then
                    result5 = false
                    result2 = true
                    position2 = value.Position
                    position = menuToggle.Position
                    result4 = position2
                end
            end)
            local inputChanged = menuToggle.InputChanged
            inputChanged:Connect(function(value)
                if value.UserInputType == Enum.UserInputType.MouseMovement or value.UserInputType == Enum.UserInputType.Touch then
                    result3 = value
                end
            end)
            local inputEnded = menuToggle.InputEnded
            inputEnded:Connect(function(value)
                if value.UserInputType == Enum.UserInputType.MouseButton1 or value.UserInputType == Enum.UserInputType.Touch then
                    result2 = false
                    if not result5 then
                        handler2()
                    end
                end
            end)
            local inputChanged2 = userInputService.InputChanged
            inputChanged2:Connect(function(value)
                local result = value == result3 and result2
                if result then
                    result = value.Position - result4
                    if math.abs(result.X) > 4 or math.abs(result.Y) > 4 then
                        result5 = true
                    end
                    menuToggle.Position = UDim2.new(position.X.Scale, position.X.Offset + result.X, position.Y.Scale, position.Y.Offset + result.Y)
                end
            end)
            lookupGlobal("getgenv")().Aeris_WindUI_ToggleButton = menuToggle
        end)()
        local result2 = {}
        handler2 = {}
        result = 0
        local function handler3(item, value)
            local title = not value and builtinType(item) == "table"
            if title then
                if item[1] == nil then
                    if item.Title == nil then
                        title = builtinNext(item)
                        if builtinType(title) ~= "string" then
                            if not value and builtinType(item) == "table" and item.Title ~= nil then
                                item = item.Title
                            end
                            return item
                        end
                    else
                        title = item.Title
                    end
                else
                    title = item[1]
                end
                item = title
            end
            if not value and builtinType(item) == "table" and item.Title ~= nil then
                item = item.Title
            end
            return item
        end
        local function handler4(value, value2, value3, handler, value4, value5)
            local result = not value or value == ""
            if not result then
                result2[value] = value3
                result = handler2
                local result3 = value
                local result4 = {kind = value2, callback = handler, control = value4}
                local multi = value5
                if value5 then
                    multi = value5.multi
                end
                if not multi then
                    multi = false
                end
                result4.multi = multi
                result[result3] = result4
            end
        end
        local function handler5(key, item)
            local result = handler2[key]
            local result3 = not result
            if not result3 then
                local result4 = item
                result3 = result.kind == "dropdown"
                if result3 then
                    result3 = handler3(result4, result.multi)
                    result4 = result3
                    result3 = result3 == nil
                    if result3 then
                        return
                    end
                end
                result2[key] = result4
                result3 = false
                result._onSet = function()
                    result3 = true
                end
                local callback
                if result.control then
                    callback = function()
                        local control = result.kind
                        local select, result2
                        if control ~= "dropdown" then
                            control = result.control
                            if control.Set then
                                control = result.control
                                select = control.Set
                                result2 = result4
                            else
                                control = result.control
                                if control.SetValue then
                                    control = result.control
                                    select = control.SetValue
                                    result2 = result4
                                else
                                    control = result.control
                                    if control.Select then
                                        control = result.control
                                        select = control.Select
                                        result2 = result4
                                    else
                                        return
                                    end
                                end
                            end
                        else
                            control = result.control
                            if control.Select then
                                control = result.control
                                select = control.Select
                                result2 = result4
                            else
                                control = result.control
                                if control.Set then
                                    control = result.control
                                    select = control.Set
                                    result2 = result4
                                else
                                    control = result.control
                                    if control.SetValue then
                                        control = result.control
                                        select = control.SetValue
                                        result2 = result4
                                    else
                                        return
                                    end
                                end
                            end
                        end
                        select(control, result2)
                    end
                    pcall(callback)
                end
                result._onSet = nil
                if not result3 and result.callback then
                    callback = result.callback
                    pcall(callback, result4)
                end
            end
        end
        createWindow.AddTab = function(value, value2)
            local tab = value.Tab
            local result3 = tab(value, {Title = value2.Title, Icon = value2.Icon})
            result3.AddSection = function(value, value2, value3)
                local result4 = value
                local result5 = value2
                local result6 = value3
                local function handler()
                    local result = result4
                    local section = result.Section
                    section(result, {Title = result5, Icon = result6})
                end
                pcall(handler)
                return {
                    AddToggle = function(value, value2, value3)
                        local result = value2
                        local callback = value3.Callback
                        local function handler(value)
                            local result3 = result
                            if result3 then
                                result2[result] = value
                                result3 = handler2[result]
                                local onSet = result3
                                if result3 then
                                    onSet = result3._onSet
                                end
                                if onSet then
                                    result3._onSet()
                                end
                            end
                            if callback then
                                callback(value)
                            end
                        end
                        local result4 = result3
                        local toggle = result4.Toggle
                        local result5 = toggle(result4, {Title = value3.Title, Desc = value3.Description, Value = value3.Default, Callback = handler})
                        handler4(result, "toggle", value3.Default or false, handler, result5)
                        return result5
                    end,
                    AddDropdown = function(value, value2, value3)
                        local result = value2
                        local result4 = value3
                        local callback = result4.Callback
                        local function handler(value)
                            local result3 = handler3(value, result4.Multi)
                            value = result3
                            if result3 ~= nil then
                                result3 = result and result ~= ""
                                if result3 then
                                    result2[result] = value
                                    result3 = handler2[result]
                                    local onSet = result3
                                    if result3 then
                                        onSet = result3._onSet
                                    end
                                    if onSet then
                                        result3._onSet()
                                    end
                                end
                                if callback then
                                    callback(value)
                                end
                            end
                        end
                        local result5 = result3
                        local dropdown = result5.Dropdown
                        local result6 = dropdown(result5, {
                            Title = result4.Title,
                            Desc = result4.Description,
                            Values = result4.Values,
                            Value = result4.Default,
                            Multi = result4.Multi,
                            Callback = handler,
                        })
                        local result7 = handler4
                        local result8 = handler3(result4.Default, result4.Multi)
                        local result9 = {multi = result4.Multi}
                        result7(result, "dropdown", result8, handler, result6, result9)
                        return result6
                    end,
                    AddSlider = function(value, value2, value3)
                        local result = value2
                        local callback = value3.Callback
                        local function callback2(value)
                            local result3 = result
                            if result3 then
                                result2[result] = value
                                result3 = handler2[result]
                                local onSet = result3
                                if result3 then
                                    onSet = result3._onSet
                                end
                                if onSet then
                                    result3._onSet()
                                end
                            end
                            if callback then
                                callback(value)
                            end
                        end
                        local step = value3.Step
                        local result4 = not step
                        local rounding
                        if result4 then
                            rounding = value3.Rounding
                            result4 = builtinTonumber(rounding) or 0
                            step = result4 > 0 and 10 ^ (-result4) or 1
                        end
                        local result5 = result3
                        local slider = result5.Slider
                        local result6 = {Title = value3.Title, Desc = value3.Description, Step = step}
                        result6.Value = {Min = value3.Min, Max = value3.Max, Default = value3.Default}
                        result6.Callback = callback2
                        local result7 = slider(result5, result6)
                        local result8 = handler4
                        local default = value3.Default
                        result8(result, "slider", default, callback2, result7)
                        return result7
                    end,
                    AddInput = function(value, value2, value3)
                        local result = value2
                        local callback = value3.Callback
                        local function handler(value)
                            local result3 = result
                            if result3 then
                                result2[result] = value
                                result3 = handler2[result]
                                local onSet = result3
                                if result3 then
                                    onSet = result3._onSet
                                end
                                if onSet then
                                    result3._onSet()
                                end
                            end
                            if callback then
                                callback(value)
                            end
                        end
                        local result4 = result3
                        local input = result4.Input
                        local result5 = input(result4, {
                            Title = value3.Title,
                            Desc = value3.Description,
                            Placeholder = value3.Placeholder,
                            Value = value3.Default,
                            Callback = handler,
                        })
                        handler4(result, "input", value3.Default or "", handler, result5)
                        return result5
                    end,
                    AddKeybind = function(value, value2, value3)
                        local result4 = value2
                        local changedCallback = value3.ChangedCallback
                        local function handler(value, value2)
                            local result3 = value == nil or builtinType(value) == "boolean"
                            if not result3 then
                                local result5 = tostring(value)
                                result3 = result5:match("Enum%.KeyCode%.(.+)") or tostring(value)
                                result5 = result3 ~= "" and Enum.KeyCode[result3]
                                if result5 then
                                    result5 = value2
                                    if not value2 then
                                        result5 = result2[result4] ~= result3
                                    end
                                    if result5 then
                                        if not value2 then
                                            result = tick()
                                        end
                                        if result4 then
                                            result2[result4] = result3
                                        end
                                        if changedCallback then
                                            changedCallback(result3)
                                        end
                                    end
                                end
                            end
                        end
                        local result5 = result3
                        local keybind = result5.Keybind
                        local result6 = keybind(result5, {
                            Title = value3.Title,
                            Desc = value3.Description,
                            Value = value3.Default,
                            Callback = handler,
                            ChangedCallback = handler,
                        })
                        local result7 = handler4
                        local default = value3.Default
                        result7(result4, "keybind", default, handler, result6)
                        return result6
                    end,
                    AddButton = function(value, value2, value3)
                        local result = result3
                        local button = result.Button
                        return button(result, {Title = value3.Title, Desc = value3.Description, Icon = value3.Icon, Callback = value3.Callback})
                    end,
                }
            end
            return result3
        end
        local child = {}
        local addTab = createWindow.AddTab
        local result3 = {}
        result3.Title = "Autoparry"
        result3.Icon = "sword"
        child.Rage = addTab(createWindow, result3)
        addTab = createWindow.AddTab
        result3 = {}
        result3.Title = "Spam"
        result3.Icon = "skull"
        child.Spam = addTab(createWindow, result3)
        addTab = createWindow.AddTab
        result3 = {}
        result3.Title = "Detection"
        result3.Icon = "eye"
        child.Detection = addTab(createWindow, result3)
        addTab = createWindow.AddTab
        result3 = {}
        result3.Title = "Visuals"
        result3.Icon = "monitor"
        child.Visuals = addTab(createWindow, result3)
        addTab = createWindow.AddTab
        result3 = {}
        result3.Title = "Sets"
        result3.Icon = "sparkles"
        child.Sets = addTab(createWindow, result3)
        addTab = createWindow.AddTab
        result3 = {}
        result3.Title = "Misc"
        result3.Icon = "settings"
        child.Misc = addTab(createWindow, result3)
        addTab = createWindow.AddTab
        result3 = {}
        result3.Title = "Dash"
        result3.Icon = "zap"
        child.Dash = addTab(createWindow, result3)
        local addTab2 = createWindow.AddTab
        local result4 = {}
        result4.Title = "Discord"
        result4.Icon = "message-circle"
        child.Discord = addTab2(createWindow, result4)
        addTab = createWindow.AddTab
        result3 = {}
        result3.Title = "Settings"
        result3.Icon = "sliders-horizontal"
        child.Settings = addTab(createWindow, result3)
        local child2 = child;
        (function()
            lookupGlobal("getgenv")().Aeris_DashEnabled = lookupGlobal("getgenv")().Aeris_DashEnabled ~= false
            lookupGlobal("getgenv")().Aeris_DashPower = lookupGlobal("getgenv")().Aeris_DashPower or 45
            lookupGlobal("getgenv")().Aeris_DashVertical = lookupGlobal("getgenv")().Aeris_DashVertical or 0
            lookupGlobal("getgenv")().Aeris_DashKey = lookupGlobal("getgenv")().Aeris_DashKey or Enum.KeyCode.Q
            lookupGlobal("getgenv")().Aeris_DashCooldown = lookupGlobal("getgenv")().Aeris_DashCooldown or 0.25
            lookupGlobal("getgenv")().Aeris_dashLast = lookupGlobal("getgenv")().Aeris_dashLast or 0
            lookupGlobal("getgenv")().Aeris_DoDash = function()
                local child = tick() - lookupGlobal("getgenv")().Aeris_dashLast
                local aerisDashCooldown = lookupGlobal("getgenv")().Aeris_DashCooldown
                if not (child < aerisDashCooldown) then
                    lookupGlobal("getgenv")().Aeris_dashLast = tick()
                    local character = player.Character
                    child = character
                    if character then
                        child = character:FindFirstChild("HumanoidRootPart")
                    end
                    aerisDashCooldown = workspace2.CurrentCamera
                    local result = not child or not aerisDashCooldown
                    if not result then
                        result = Vector3.new(aerisDashCooldown.CFrame.LookVector.X, 0, aerisDashCooldown.CFrame.LookVector.Z)
                        if not (result.Magnitude < 0.01) then
                            local bodyVelocity = Instance.new("BodyVelocity")
                            bodyVelocity.MaxForce = Vector3.new(1000000, 1000000, 1000000)
                            bodyVelocity.Velocity = result.Unit * lookupGlobal("getgenv")().Aeris_DashPower + Vector3.new(0, lookupGlobal("getgenv")().Aeris_DashVertical, 0)
                            bodyVelocity.P = 20000
                            bodyVelocity.Parent = child
                            local debris2 = debris
                            debris2:AddItem(bodyVelocity, 0.15)
                        end
                    end
                end
            end
            local inputBegan = userInputService.InputBegan
            inputBegan:Connect(function(value, value2)
                if not value2 and lookupGlobal("getgenv")().Aeris_DashEnabled and value.KeyCode == lookupGlobal("getgenv")().Aeris_DashKey then
                    lookupGlobal("getgenv")().Aeris_DoDash()
                end
            end)
            local dash = child2.Dash
            local result = dash:AddSection("Dash Settings", "zap")
            local addToggle = result.AddToggle
            addToggle(result, "AerisDashEnabled", {
                Title = "Dash Enabled",
                Description = "Enable dash hotkey",
                Default = true,
                Callback = function(value)
                    lookupGlobal("getgenv")().Aeris_DashEnabled = value
                end,
            })
            local addSlider = result.AddSlider
            addSlider(result, "AerisDashPower", {
                Title = "Dash Power",
                Description = "Movement strength",
                Default = 45,
                Min = 10,
                Max = 200,
                Rounding = 0,
                Callback = function(value)
                    lookupGlobal("getgenv")().Aeris_DashPower = value
                end,
            })
            local addSlider2 = result.AddSlider
            addSlider2(result, "AerisDashVertical", {
                Title = "Dash Height",
                Description = "Vertical force",
                Default = 0,
                Min = 0,
                Max = 100,
                Rounding = 0,
                Callback = function(value)
                    lookupGlobal("getgenv")().Aeris_DashVertical = value
                end,
            })
            local addSlider3 = result.AddSlider
            addSlider3(result, "AerisDashCooldown", {
                Title = "Dash Cooldown",
                Description = "Delay between dashes",
                Default = 0.25,
                Min = 0,
                Max = 2,
                Rounding = 2,
                Callback = function(value)
                    lookupGlobal("getgenv")().Aeris_DashCooldown = value
                end,
            })
            local addDropdown = result.AddDropdown
            local result2 = {Title = "Dash Key"}
            result2.Values = {[1] = "Q", [2] = "E", [3] = "F", [4] = "LeftShift", [5] = "C", [6] = "V", [7] = "X"}
            result2.Default = "Q"
            result2.Multi = false
            result2.Callback = function(value)
                lookupGlobal("getgenv")().Aeris_DashKey = Enum.KeyCode[value] or Enum.KeyCode.Q
            end
            addDropdown(result, "AerisDashKey", result2)
            local discord = child2.Discord
            discord:AddSection("Aeris Community", "message-circle")
            local discord2 = child2.Discord
            local paragraph = discord2.Paragraph
            paragraph(discord2, {Title = "Aeris.", Desc = "All for you — Unified WindUI Interface"})
            local discord3 = child2.Discord
            local paragraph2 = discord3.Paragraph
            paragraph2(discord3, {Title = "Discord Invite", Desc = discordLink})
            local discord4 = child2.Discord
            local button = discord4.Button
            button(discord4, {
                Title = "Copy Discord Invite",
                Icon = "copy",
                Callback = function()
                    local function handler()
                        lookupGlobal("setclipboard")(discordLink)
                    end
                    pcall(handler)
                    local windUI2 = windUI
                    local notify = windUI2.Notify
                    notify(windUI2, {Title = "Discord", Content = "Invite link copied to clipboard!", Duration = 3})
                end,
            })
        end)()
        child = not player.Character
        if child then
            addTab = player.CharacterAdded
            addTab:Wait()
        end
        child = player.Character
        local result5
        if child then
            addTab = os.clock()
            while true do
                result5 = child
                result3 = child.GetAttribute(result5, "AntiExploitLoaded") ~= true
                if result3 then
                    result3 = os.clock() - addTab < 5
                end
                if result3 then
                    task.wait(0.15)
                else
                    break
                end
            end
        end
        child = workspace2:FindFirstChild("Alive")
        if not child then
            child = workspace2:WaitForChild("Alive")
        end
        addTab = workspace2.Runtime
        addTab2 = function()
            local touchEnabled = userInputService.TouchEnabled
            local mouseEnabled = userInputService.MouseEnabled
            local keyboardEnabled = userInputService.KeyboardEnabled
            local result = touchEnabled
            if touchEnabled then
                result = not keyboardEnabled
            end
            if not result then
                result = touchEnabled
                if touchEnabled then
                    result = not mouseEnabled
                end
                if not result then
                    return false
                end
            end
            return true
        end
        result3 = {}
        result5 = {}
        result5.__autoparry_enabled = false
        result5.__triggerbot_enabled = false
        result5.__manual_spam_enabled = false
        result5.__auto_spam_enabled = false
        result5.__play_animation = false
        result5.__accuracy = 50
        result5.__divisor_multiplier = 1.1
        result5.__parried = false
        result5.__training_parried = false
        result5.__spam_threshold = 1.5
        result5.__parries = 0
        result5.__parry_key = nil
        result5.__grab_animation = nil
        result5.__tornado_time = tick()
        result5.__first_parry_done = false
        result5.__connections = {}
        result5.__reverted_remotes = {}
        result5.__spam_accumulator = 0
        result5.__spam_rate = 340
        result5.__infinity_active = false
        result5.__deathslash_active = false
        result5.__timehole_active = false
        result5.__slashesoffury_active = false
        result5.__slashesoffury_count = 0
        result5.__is_mobile = addTab2()
        result5.__mobile_guis = {}
        result5.__randomized_accuracy_enabled = false
        result5.__speed_display_enabled = false
        result5.__auto_jump_enabled = false
        result5.__ball_speed = 0
        result5.__peak_ball_speed = 0
        result5.__headless_enabled = false
        result5.__korblox_enabled = false
        result5.__thunder_dash_enabled = false
        result5.__ball_velocity_gui = nil
        result5.__ball_velocity_enabled = false
        result5.__peak_velocity = 0
        result5.__last_ball_id = nil
        result5.__ping_label = nil
        result3.__properties = result5
        result5 = {}
        local handler6 = {}
        handler6[1] = "Camera"
        handler6[2] = "Random"
        handler6[3] = "Accelerated"
        handler6[4] = "Backwards"
        handler6[5] = "Slow"
        handler6[6] = "High"
        handler6[7] = "Normal"
        handler6[8] = "Speed"
        handler6[9] = "Down"
        result5.__curve_names = handler6
        handler6 = {}
        handler6.__infinity = false
        handler6.__deathslash = false
        handler6.__timehole = false
        handler6.__slashesoffury = false
        handler6.__phantom = false
        result5.__detections = handler6
        result3.__config = result5
        result5 = {}
        result5.__enabled = false
        result5.__is_parrying = false
        result5.__parries = 0
        result5.__max_parries = 10000
        result5.__parry_delay = 0.05
        result3.__triggerbot = result5
        local result6 = result3
        result4 = {}
        local result7 = result4
        result4[1] = "Camera"
        result7[2] = "Random"
        result7[3] = "Accelerated"
        result7[4] = "Backwards"
        result7[5] = "Slow"
        result7[6] = "High"
        result7[7] = "Normal"
        result7[8] = "Speed"
        result7[9] = "Down"
        result7[10] = "Left"
        result7[11] = "Right"
        result3 = result4
        result4 = "Camera"
        result5 = "Camera"
        local function handler7()
            result6.__properties.__divisor_multiplier = 0.7 + (result6.__properties.__accuracy - 1) * 0.00909090909090909
        end
        handler6 = function()
            local result = not result6.__properties.__randomized_accuracy_enabled
            if not result then
                local dataPing = stats.Network.ServerStatsItem["Data Ping"]
                result = dataPing:GetValueString()
                local match = result.match
                dataPing = builtinTonumber(match(result, "%d+")) or 0
                if dataPing >= 90 then
                    match = 4
                else
                    local accuracy
                    if dataPing <= 50 then
                        accuracy = math.random(70, 100)
                    else
                        accuracy = result6.__properties.__accuracy
                    end
                    match = accuracy
                end
                if match then
                    result6.__properties.__accuracy = match
                    handler7()
                end
            end
        end
        task.spawn(function()
            while task.wait(1) do
                if result6.__properties.__randomized_accuracy_enabled then
                    handler6()
                end
            end
        end)
        local replicatedStorage2 = lookupGlobal("cloneref")(game:GetService("ReplicatedStorage"))
        local workspace3 = lookupGlobal("cloneref")(game:GetService("Workspace"))
        local result8 = nil
        local result9 = false
        local handler8, result10, notify = lookupGlobal("getgc")(true)
        if type(handler8) == "table" then
            local result11 = getmetatable(handler8)
            local result12 = type(result11) == "table" and rawget(result11, "__iter")
            if type(result12) == "function" then
                handler8, result10, notify = result12(handler8)
            else
                handler8, result10, notify = next, handler8, nil
            end
        end
        local result13, child3, result14, handler9, child4, result15, result16, result17, result18, result19, result20, result21, result22, result23
        while true do
            result19, result23 = handler8(result10, notify)
            if result19 ~= nil then
                notify = result19
                result13 = result23
                handler9 = builtinType(result23) ~= "function"
                if not handler9 then
                    child3 = lookupGlobal("debug").info(result13, "s")
                    handler9 = not child3.find(child3, "PRY", 1, true)
                end
                if not handler9 then
                    handler9, child4, child3 = lookupGlobal("debug").getupvalues(result13)
                    if type(handler9) == "table" then
                        result21 = getmetatable(handler9)
                        result20 = type(result21) == "table" and rawget(result21, "__iter")
                        if type(result20) == "function" then
                            handler9, child4, child3 = result20(handler9)
                        else
                            handler9, child4, child3 = next, handler9, nil
                        end
                    end
                    while true do
                        result18, result22 = handler9(child4, child3)
                        if result18 ~= nil then
                            child3 = result18
                            result15 = result22
                            result14 = builtinType(result22) == "function"
                            if result14 then
                                result17 = 53
                                break
                            end
                        else
                            result17 = 48
                            break
                        end
                    end
                    if result17 ~= 48 then
                        result8 = result15
                        result9 = true
                    end
                    if result8 then
                        result16 = 54
                        break
                    end
                end
            else
                result16 = 34
                break
            end
        end
        if result16 ~= 34 then
        end
        handler8 = not result9
        local result24, handler10, handler11, result25, result26, result27, handler12, result28, handler13, handler14, result29, result30, result31, handler15, handler16, handler17, result32, handler18, handler19, onClientEvent, result33, handler20, result34, result35, handler21, handler22, result36, result37, result38, handler23, result39, result40, result41, characterAdded, handler24, handler25, handler26, handler27, result42, result43, result44, result45, result46, result47, result48, result49, result50, result51, result52, handler28, result53, result54, handler29
        if handler8 then
            result24 = windUI2
            notify = windUI2.Notify
            notify(result24, {Title = "Aeris Hub", Content = "Token not found! Re-inject and try again.", Duration = 5})
        else
            handler8 = function(value)
                local floor = math.floor
                local workspace2 = workspace3
                local result = workspace2:GetServerTimeNow() * 100
                local result2 = tostring(floor(result))
                local result3 = result8(value, "TIME")
                local result4 = table.create(#result2)
                local result5 = #result2
                local result6 = 0
                local result7 = tonumber(result5)
                for index = result6 + 1, result7 do
                    result4[index] = string.char(bit32.bxor((string.byte(result2, index) + index) % 256, string.byte(result3, (index - 1) % #result3 + 1)))
                end
                return table.concat(result4)
            end
            scriptGlobals._tokenize = handler8
            handler8 = {}
            result10 = {}
            notify = nil
            result24 = nil
            result13 = nil
            handler9 = function(value)
                if value and not (#value < 8) then
                    return true
                end
                return false
            end
            scriptGlobals._is_valid = handler9
            local value, value2 = handler8, result10
            handler9 = function(value3)
                local result = not value3
                if not result then
                    local index = value
                    if not index[value3] then
                        index = value2
                        local handler = lookupGlobal("getrawmetatable")(value3)
                        if not index[handler] then
                            value2[lookupGlobal("getrawmetatable")(value3)] = true
                            result = lookupGlobal("getrawmetatable")(value3)
                            lookupGlobal("setreadonly")(result, false)
                            index = result.__index
                            handler = function(value2, value3)
                                local result = value2
                                local result2 = value3
                                if (result2 ~= "FireServer" or not result:IsA("RemoteEvent")) and (result2 ~= "InvokeServer" or not result:IsA("RemoteFunction")) then
                                    return index(result, result2)
                                end
                                return function(value2, ...)
                                    local result3 = {...}
                                    local result4 = result3
                                    if result2 ~= "FireServer" or result.Name ~= "FireSwordInfo" or not lookupGlobal("getgenv")().skinChanger or result3[1] == lookupGlobal("getgenv")()._aerisOriginalSword then
                                        if lookupGlobal("_is_valid")(result3) and not value[result] then
                                            value[result] = result3
                                            notify = {remote = result, args = result3}
                                            result24 = result
                                            result13 = result3
                                        end
                                        return index(result, result2)(value2, unpack(result4))
                                    end
                                end
                            end
                            result.__index = lookupGlobal("newcclosure") and lookupGlobal("newcclosure")(handler) or handler
                            lookupGlobal("setreadonly")(result, true)
                        end
                    end
                end
            end
            scriptGlobals._hook = handler9
            child3 = replicatedStorage2
            child4 = replicatedStorage2.GetDescendants
            handler9, child4, child3 = pairs(child4(child3))
            if type(handler9) == "table" then
                local result55 = getmetatable(handler9)
                local result56 = type(result55) == "table" and rawget(result55, "__iter")
                if type(result56) == "function" then
                    handler9, child4, child3 = result56(handler9)
                else
                    handler9, child4, child3 = next, handler9, nil
                end
            end
            local result57, result58
            while true do
                result57, result58 = handler9(child4, child3)
                if result57 ~= nil then
                    child3 = result57
                    result15 = result58
                    result14 = result58:IsA("RemoteEvent")
                    if not result14 then
                        result14 = result58:IsA("RemoteFunction")
                    end
                    if result14 then
                        lookupGlobal("_hook")(result15)
                    end
                else
                    break
                end
            end
            task.spawn(function()
                local result = 0
                while not result24 and result < 30 do
                    task.wait(1)
                    result = result + 1
                end
                local windUI
                if result24 then
                    windUI = windUI2
                    windUI:Notify({Title = "Aeris Hub", Content = "Anti-cheat Bypassed ✓", Duration = 3})
                else
                    local windUI3 = windUI2
                    windUI3:Notify({Title = "Aeris Hub", Content = "Remote not found! Please parry once manually.", Duration = 5})
                end
            end)
            handler9 = function(child2)
                local currentCamera = not result24
                if not currentCamera then
                    currentCamera = not result13
                end
                if currentCamera then
                    return false
                end
                currentCamera = workspace2.CurrentCamera
                local handler, floor, success, cFrame, result, success2, getChildren, handler2, floor2
                if result6.__properties.__is_mobile then
                    success2 = currentCamera.ViewportSize
                    getChildren = {}
                    handler2 = math.floor(success2.X / 2)
                    floor2 = math.floor
                    floor = success2.Y / 2
                    local listValues = packArguments(handler2, floor2(floor))
                    for listIndex = 1, listValues.n do
                        getChildren[1 + listIndex - 1] = listValues[listIndex]
                    end
                    result = getChildren
                else
                    handler = function()
                        local userInputService2 = userInputService
                        return userInputService2:GetMouseLocation()
                    end
                    success2, handler = pcall(handler)
                    getChildren = success2
                    if success2 then
                        getChildren = handler
                    end
                    if getChildren then
                        handler2 = {}
                        floor2 = math.floor(handler.X)
                        floor = math.floor
                        success = handler.Y
                        local listValues2 = packArguments(floor2, floor(success))
                        for listIndex2 = 1, listValues2.n do
                            handler2[1 + listIndex2 - 1] = listValues2[listIndex2]
                        end
                        result = handler2
                    else
                        getChildren = currentCamera.ViewportSize
                        floor2 = {}
                        floor = math.floor(getChildren.X / 2)
                        success = math.floor
                        cFrame = getChildren.Y / 2
                        local listValues3 = packArguments(floor, success(cFrame))
                        for listIndex3 = 1, listValues3.n do
                            floor2[1 + listIndex3 - 1] = listValues3[listIndex3]
                        end
                        result = floor2
                    end
                end
                success2 = {}
                handler = child
                if handler then
                    handler2 = child
                    getChildren = handler2.GetChildren
                    handler, getChildren, handler2 = pairs(getChildren(handler2))
                    if type(handler) == "table" then
                        local result2 = getmetatable(handler)
                        local result3 = type(result2) == "table" and rawget(result2, "__iter")
                        if type(result3) == "function" then
                            handler, getChildren, handler2 = result3(handler)
                        else
                            handler, getChildren, handler2 = next, handler, nil
                        end
                    end
                    local result4, result5
                    while true do
                        result4, result5 = handler(getChildren, handler2)
                        if result4 ~= nil then
                            handler2 = result4
                            success = result5.PrimaryPart
                            if success then
                                local value = result5
                                cFrame = function()
                                    local result = currentCamera
                                    return result:WorldToScreenPoint(value.PrimaryPart.Position)
                                end
                                success, cFrame = pcall(cFrame)
                                if success then
                                    success2[result5.Name] = cFrame
                                end
                            end
                        else
                            break
                        end
                    end
                end
                getChildren = {}
                handler2 = result13[1]
                floor2 = result13[2]
                floor = lookupGlobal("_tokenize")(result13[2])
                cFrame = child2
                if not child2 then
                    cFrame = currentCamera.CFrame
                end
                getChildren[1] = handler2
                getChildren[2] = floor2
                getChildren[3] = floor
                getChildren[4] = 0.5
                getChildren[5] = cFrame
                getChildren[6] = success2
                getChildren[7] = result
                getChildren[8] = false
                handler = getChildren
                handler2 = function()
                    local remote = result24
                    local fireServer = remote:IsA("RemoteEvent")
                    local result, result2
                    if fireServer then
                        remote = result24
                        fireServer = remote.FireServer
                        result = unpack
                        result2 = handler
                    else
                        remote = result24
                        fireServer = remote:IsA("RemoteFunction")
                        if fireServer then
                            remote = result24
                            fireServer = remote.InvokeServer
                            result = unpack
                            result2 = handler
                        else
                            return
                        end
                    end
                    fireServer(remote, result(result2))
                end
                pcall(handler2)
                return true
            end
            result6.animation = {}
            local result59 = replicatedStorage
            child3 = replicatedStorage.WaitForChild(result59, "Shared")
            child4 = child3.WaitForChild(child3, "SwordAPI")
            child3 = 0
            result59 = false
            result15 = 1
            result14 = nil
            local child5, value3 = child4, {}
            handler15 = function(value)
                local result = value
                local success = not result or result == ""
                local default
                if success then
                    default = child5.Collection.Default
                    return default:FindFirstChild("GrabParry")
                end
                default = value3
                if default[result] then
                    return value3[result]
                end
                default = function()
                    local getSword = replicatedStorage.Shared.ReplicatedInstances.Swords.GetSword
                    return getSword:Invoke(result)
                end
                success, default = pcall(default)
                local result2 = not success or not default or builtinType(default) ~= "table" or not default.AnimationType
                local getChildren, child, default2
                if result2 then
                    result2 = value3
                    default2 = child5.Collection.Default
                    child = default2:FindFirstChild("GrabParry")
                    result2[result] = child
                    getChildren = value3
                else
                    child = child5.Collection
                    getChildren = child.GetChildren
                    result2, getChildren, child = pairs(getChildren(child))
                    result2, getChildren, child = resolveIterator(result2, getChildren, child)
                    local matched = false
                    local result3
                    for key, item in result2, getChildren, child do
                        if item.Name == default.AnimationType then
                            result3 = item:FindFirstChild("GrabParry") or item:FindFirstChild("Grab")
                            if result3 then
                                matched = true
                                break
                            end
                        end
                    end
                    if matched then
                        value3[result] = result3
                        return result3
                    end
                    result2 = value3
                    default2 = child5.Collection.Default
                    child = default2:FindFirstChild("GrabParry")
                    result2[result] = child
                    getChildren = value3
                end
                return getChildren[result]
            end
            handler16 = function(value)
                local result = value
                if result then
                    local function handler()
                        local result2 = result
                        local play = result2.Play
                        local result3 = result
                        local result4 = result3:GetAttribute("PlayFadeTime") or 0
                        local result5 = result
                        local result6 = result5:GetAttribute("PlayWeight") or 1
                        local result7 = result
                        play(result2, result4, result6, result7:GetAttribute("PlaySpeed") or 1)
                    end
                    pcall(handler)
                end
            end
            handler17 = function(value)
                local result = value
                if result then
                    local function handler()
                        local result2 = result
                        local stop = result2.Stop
                        local result3 = result
                        stop(result2, result3:GetAttribute("StopFadeTime") or 0.1)
                    end
                    pcall(handler)
                end
            end
            result32 = "_aerisOriginalSword"
            local function handler30(value, value2, handler, handler2, handler3)
                return function()
                    local character = not result6.__properties.__play_animation
                    if not character then
                        character = not (os.clock() - child3 >= value - 0.8 or result59)
                        local result
                        if not character then
                            child3 = os.clock()
                            result59 = false
                            character = player.Character
                            result = not character
                            if not result then
                                result = character:FindFirstChildOfClass("Humanoid")
                                local attribute = not result
                                if not attribute then
                                    attribute = lookupGlobal("getgenv")().skinChanger and lookupGlobal("getgenv")().swordAnimations ~= "" and lookupGlobal("getgenv")().swordAnimations or lookupGlobal("getgenv")()[value2] or character:GetAttribute("CurrentlyEquippedSword")
                                    local result2
                                    if not attribute then
                                        result2 = player
                                        attribute = result2:GetAttribute("CurrentlyEquippedSword")
                                    end
                                    result2 = handler(attribute)
                                    local result3 = not result2
                                    if not result3 then
                                        local animator = result.Animator
                                        local animator2 = animator.GetPlayingAnimationTracks
                                        result3, animator2, animator = pairs(animator2(animator))
                                        result3, animator2, animator = resolveIterator(result3, animator2, animator)
                                        local result4, result5
                                        for key, item in result3, animator2, animator do
                                            result5 = item
                                            result4 = item.Name == "GrabParry" or item.Name == "Grab"
                                            if result4 then
                                                item.TimePosition = 0
                                                result4 = handler2
                                            else
                                                result4 = item.Name == "SuccessParry" or item.Name == "Success"
                                                if result4 then
                                                    result4 = handler2
                                                else
                                                    continue
                                                end
                                            end
                                            result4(result5)
                                        end
                                        animator2 = result.Animator
                                        result14 = animator2:LoadAnimation(result2)
                                        handler3(result14)
                                    end
                                end
                            end
                        end
                    end
                end
            end
            result6.animation.play_grab_parry = handler30(result15, result32, handler15, handler17, handler16)
            local value4 = handler17
            pcall(function()
                local onClientEvent = replicatedStorage.Remotes.ParrySuccessAll.OnClientEvent
                onClientEvent:Connect(function()
                    result59 = true
                    local character = player.Character
                    local result = not character
                    if not result then
                        result = character:FindFirstChildOfClass("Humanoid")
                        local result2 = not result
                        if not result2 then
                            local animator = result.Animator
                            local getPlayingAnimationTracks = animator.GetPlayingAnimationTracks
                            result2, getPlayingAnimationTracks, animator = pairs(getPlayingAnimationTracks(animator))
                            result2, getPlayingAnimationTracks, animator = resolveIterator(result2, getPlayingAnimationTracks, animator)
                            for key, item in result2, getPlayingAnimationTracks, animator do
                                if item.Name == "GrabParry" or item.Name == "Grab" then
                                    value4(item)
                                end
                            end
                        end
                    end
                end)
            end)
            result6.ball = {}
            result6.ball.get = function()
                local workspace3 = workspace2
                local child = workspace3:FindFirstChild("Balls")
                local result = not child
                if not result then
                    local getChildren = child.GetChildren
                    local result2
                    result, getChildren, result2 = pairs(getChildren(child))
                    result, getChildren, result2 = resolveIterator(result, getChildren, result2)
                    local matched = false
                    local result3
                    for key, item in result, getChildren, result2 do
                        result3 = item
                        if item:GetAttribute("realBall") then
                            matched = true
                            break
                        end
                    end
                    if matched then
                        result3.CanCollide = false
                        return result3
                    end
                end
                return nil
            end
            result6.ball.get_all = function()
                local result = {}
                local workspace3 = workspace2
                local child = workspace3:FindFirstChild("Balls")
                local result2 = not child
                if not result2 then
                    local getChildren = child.GetChildren
                    local result3
                    result2, getChildren, result3 = pairs(getChildren(child))
                    result2, getChildren, result3 = resolveIterator(result2, getChildren, result3)
                    for key, item in result2, getChildren, result3 do
                        if item:GetAttribute("realBall") then
                            item.CanCollide = false
                            table.insert(result, item)
                        end
                    end
                end
                return result
            end
            result6.player = {}
            local result60 = nil
            local result61 = 0
            result6.player.get_closest = function()
                local result = tick()
                local result2 = result - result61
                if result2 < 0.1 then
                    return result60
                end
                result61 = result
                local huge = math.huge
                result2 = nil
                local result3 = not child
                if result3 then
                    return nil
                end
                local result4 = child
                local getChildren = result4.GetChildren
                result3, getChildren, result4 = pairs(getChildren(result4))
                result3, getChildren, result4 = resolveIterator(result3, getChildren, result4)
                local player2, result5
                for key, item in result3, getChildren, result4 do
                    result5 = item ~= player.Character and item.PrimaryPart
                    if result5 then
                        player2 = player
                        result5 = player2:DistanceFromCharacter(item.PrimaryPart.Position)
                        if result5 < huge then
                            huge = result5
                            result2 = item
                        end
                    end
                end
                result60 = result2
                return result2
            end
            result6.curve = {}
            result6.curve.get_cframe = function()
                local currentCamera = workspace2.CurrentCamera
                local child2 = player.Character
                local character
                if child2 then
                    character = player.Character
                    child2 = character:FindFirstChild("HumanoidRootPart")
                end
                local position = child2
                if child2 then
                    position = child2.Position
                end
                if not position then
                    position = currentCamera.CFrame.Position
                end
                local primaryPart = nil
                local huge = math.huge
                local result = not result6.__properties.__is_mobile
                local userInputService2
                if result then
                    userInputService2 = userInputService
                    result = userInputService2:GetMouseLocation()
                end
                if not result then
                    result = nil
                end
                local cFrame = child
                local position2, lookVector, result2, new, position3
                if cFrame then
                    position3 = child
                    new = position3.GetChildren
                    cFrame, new, position3 = pairs(new(position3))
                    cFrame, new, position3 = resolveIterator(cFrame, new, position3)
                    local magnitude, result3
                    for key, item in cFrame, new, position3 do
                        position3 = key
                        position2 = item
                        lookVector = item ~= player.Character and item.PrimaryPart
                        if lookVector then
                            lookVector, result2 = currentCamera:WorldToScreenPoint(item.PrimaryPart.Position)
                            if result2 then
                                if result then
                                    magnitude = (Vector2.new(lookVector.X, lookVector.Y) - result).Magnitude
                                else
                                    result3 = Vector2.new(currentCamera.ViewportSize.X / 2, currentCamera.ViewportSize.Y / 2)
                                    magnitude = (Vector2.new(lookVector.X, lookVector.Y) - result3).Magnitude
                                end
                                if magnitude < huge then
                                    huge = magnitude
                                    primaryPart = position2.PrimaryPart
                                end
                            end
                        end
                    end
                end
                local position4 = primaryPart
                if primaryPart then
                    position4 = primaryPart.Position
                end
                if not position4 then
                    position4 = position + currentCamera.CFrame.LookVector * 100
                end
                local result5 = result4
                if result5 ~= "Camera" then
                    local result7
                    if result5 ~= "Random" then
                        if result5 ~= "Accelerated" then
                            if result5 ~= "Backwards" then
                                if result5 ~= "Slow" then
                                    if result5 ~= "High" then
                                        if result5 ~= "Normal" then
                                            if result5 ~= "Speed" then
                                                if result5 ~= "Down" then
                                                    if result5 ~= "Left" then
                                                        if result5 ~= "Right" then
                                                            new = currentCamera.CFrame
                                                        else
                                                            new = CFrame.new(currentCamera.CFrame.Position, currentCamera.CFrame.Position + currentCamera.CFrame.RightVector * 9000000000)
                                                        end
                                                    else
                                                        new = CFrame.new(currentCamera.CFrame.Position, currentCamera.CFrame.Position - currentCamera.CFrame.RightVector * 9000000000)
                                                    end
                                                    return new
                                                end
                                                new = CFrame.new
                                                position3 = currentCamera.CFrame.Position
                                                position2 = currentCamera.CFrame.Position
                                                lookVector = currentCamera.CFrame.UpVector * -9000000000
                                            else
                                                new = CFrame.new
                                                position3 = currentCamera.CFrame.Position
                                                position2 = currentCamera.CFrame.Position
                                                lookVector = currentCamera.CFrame.UpVector * 5
                                            end
                                        else
                                            new = CFrame.new
                                            position3 = position
                                            position2 = position
                                            lookVector = child2
                                            if child2 then
                                                lookVector = child2.CFrame.LookVector
                                            end
                                            if not lookVector then
                                                lookVector = currentCamera.CFrame.LookVector
                                            end
                                        end
                                    else
                                        new = CFrame.new
                                        position3 = position
                                        position2 = position4
                                        lookVector = Vector3.new(0, 9000000000000000000, 0)
                                    end
                                else
                                    new = CFrame.new
                                    position3 = position
                                    position2 = position4
                                    lookVector = Vector3.new(0, -9000000000000000000, 0)
                                end
                                cFrame = new(position3, position2 + lookVector)
                            else
                                position3 = position + (position - position4).Unit * 10000 + Vector3.new(0, 1000, 0)
                                cFrame = CFrame.new(currentCamera.CFrame.Position, position3)
                            end
                            return cFrame
                        end
                        new = CFrame.new
                        position3 = position
                        position2 = position4
                        lookVector = Vector3.new(0, 5, 0)
                        cFrame = new(position3, position2 + lookVector)
                    else
                        new = (position4 - position).Unit
                        result7 = 0
                        while true do
                            position2 = Vector3.new(math.random(-4000, 4000), math.random(-4000, 4000), math.random(-4000, 4000))
                            position3 = position2
                            position2 = (position4 + position2 - position).Unit
                            lookVector = new:Dot(position2)
                            result7 = result7 + 1
                            if lookVector < 0.95 or result7 > 10 then
                                break
                            end
                        end
                        cFrame = CFrame.new(position, position4 + position3)
                    end
                else
                    cFrame = currentCamera.CFrame
                end
                return cFrame
            end
            result6.parry = {}
            local value5 = handler9
            result6.parry.execute = function()
                if not (result6.__properties.__parries > 10000) and player.Character then
                    value5(result6.curve.get_cframe())
                    if not (result6.__properties.__parries > 10000) then
                        result6.__properties.__parries = result6.__properties.__parries + 1
                        task.delay(0.5, function()
                            if result6.__properties.__parries > 0 then
                                result6.__properties.__parries = result6.__properties.__parries - 1
                            end
                        end)
                    end
                end
            end
            result6.parry.keypress = (function(value)
                return function()
                    if not (result6.__properties.__parries > 10000) and player.Character then
                        value(result6.curve.get_cframe())
                        if not (result6.__properties.__parries > 10000) then
                            result6.__properties.__parries = result6.__properties.__parries + 1
                            task.delay(0.5, function()
                                if result6.__properties.__parries > 0 then
                                    result6.__properties.__parries = result6.__properties.__parries - 1
                                end
                            end)
                        end
                    end
                end
            end)(handler9)
            result6.parry.execute_action = function()
                result6.animation.play_grab_parry()
                result6.parry.execute()
            end
            handler18 = function()
                result6.parry.keypress()
                if lookupGlobal("getgenv")().AutoSpamAnimationFix then
                    result6.animation.play_grab_parry()
                end
            end
            handler19 = function(value, value2, value3)
                return value + (value2 - value) * value3
            end
            local result62 = result6
            local result63 = {}
            result63.__ball_properties = {__aerodynamic_time = tick(), __last_warping = tick(), __lerp_radians = 0, __curving = tick()}
            result62.detection = result63
            result6.detection.is_curved = (function(value)
                return function()
                    local ballProperties = result6.detection.__ball_properties
                    local result = result6.ball.get()
                    local child = not result
                    if not child then
                        child = result:FindFirstChild("zoomies")
                        local vectorVelocity = not child
                        if not vectorVelocity then
                            vectorVelocity = child.VectorVelocity
                            local magnitude = vectorVelocity.Magnitude
                            if not (magnitude < 1) then
                                local unit = vectorVelocity.Unit
                                local character = player.Character
                                local position = not character or not character.PrimaryPart
                                if not position then
                                    position = character.PrimaryPart.Position
                                    local unit2 = (position - result.Position).Unit
                                    local result2 = unit2:Dot(unit)
                                    local dataPing = stats.Network.ServerStatsItem["Data Ping"]
                                    local result3 = dataPing:GetValue() / 1000
                                    local magnitude2 = (position - result.Position).Magnitude
                                    dataPing = magnitude2 / magnitude - result3
                                    local result4 = math.clamp(0.55 - result3 * 0.75, -1, 0.45)
                                    local result5 = math.min(magnitude / 100, 45)
                                    local result7 = 15 - math.min(magnitude2 / 1000, 15) + result5
                                    local result8 = math.clamp(result2, -1, 1)
                                    local result9 = math.asin(result8)
                                    ballProperties.__lerp_radians = value(ballProperties.__lerp_radians, result9, 0.85)
                                    if ballProperties.__lerp_radians < 0.016 then
                                        ballProperties.__last_warping = tick()
                                    end
                                    if not (magnitude2 < result7 * 0.85) then
                                        if not (tick() - ballProperties.__last_warping < dataPing / 1.4) and not (tick() - ballProperties.__curving < dataPing / 1.1) then
                                            return result2 < result4
                                        end
                                        return true
                                    end
                                end
                            end
                        end
                    end
                    return false
                end
            end)(handler19)
            local onClientEvent2 = replicatedStorage.Remotes.DeathBall.OnClientEvent
            onClientEvent2.Connect(onClientEvent2, function(value, value2)
                local properties = result6.__properties
                local result = value2
                if not value2 then
                    result = false
                end
                properties.__deathslash_active = result
            end)
            onClientEvent2 = replicatedStorage.Remotes.InfinityBall.OnClientEvent
            onClientEvent2.Connect(onClientEvent2, function(value, value2)
                local properties = result6.__properties
                local result = value2
                if not value2 then
                    result = false
                end
                properties.__infinity_active = result
            end)
            onClientEvent2 = replicatedStorage.Packages._Index["sleitnick_net@0.1.0"].net["RE/TimeHoleActivate"].OnClientEvent
            onClientEvent2.Connect(onClientEvent2, function(...)
                local result = ({...})[1]
                local result2 = result == player or result == player.Name
                if not result2 then
                    result2 = result
                    if result then
                        result2 = result.Name == player.Name
                    end
                end
                if result2 then
                    result6.__properties.__timehole_active = true
                end
            end)
            onClientEvent2 = replicatedStorage.Packages._Index["sleitnick_net@0.1.0"].net["RE/TimeHoleDeactivate"].OnClientEvent
            onClientEvent2.Connect(onClientEvent2, function()
                result6.__properties.__timehole_active = false
            end)
            result62 = 36
            onClientEvent2 = 0.05
            local onClientEvent3 = replicatedStorage.Packages._Index["sleitnick_net@0.1.0"].net["RE/SlashesOfFuryActivate"].OnClientEvent
            onClientEvent3:Connect(function(...)
                local result = ({...})[1]
                local result2 = result == player or result == player.Name
                if not result2 then
                    result2 = result
                    if result then
                        result2 = result.Name == player.Name
                    end
                end
                if result2 then
                    result6.__properties.__slashesoffury_active = true
                    result6.__properties.__slashesoffury_count = 0
                end
            end)
            onClientEvent3 = replicatedStorage.Packages._Index["sleitnick_net@0.1.0"].net["RE/SlashesOfFuryEnd"].OnClientEvent
            onClientEvent3:Connect(function()
                result6.__properties.__slashesoffury_active = false
                result6.__properties.__slashesoffury_count = 0
            end)
            onClientEvent3 = replicatedStorage.Packages._Index["sleitnick_net@0.1.0"].net["RE/SlashesOfFuryParry"].OnClientEvent
            onClientEvent3:Connect(function()
                result6.__properties.__slashesoffury_count = result6.__properties.__slashesoffury_count + 1
            end)
            onClientEvent3 = replicatedStorage.Packages._Index["sleitnick_net@0.1.0"].net["RE/SlashesOfFuryCatch"].OnClientEvent
            onClientEvent3:Connect(function()
                task.spawn(function()
                    local result
                    while true do
                        if not result6.__properties.__slashesoffury_active or not (result6.__properties.__slashesoffury_count < result62) then
                            result = 23
                            break
                        end
                        if result6.__config.__detections.__slashesoffury then
                            result6.parry.execute()
                            task.wait(onClientEvent2)
                        else
                            result = 20
                            break
                        end
                    end
                    if result == 20 then
                    end
                end)
            end)
            onClientEvent3 = addTab.ChildAdded
            onClientEvent3:Connect(function(value)
                local phantom = result6.__config.__detections.__phantom
                if phantom then
                    phantom = value.Name == "maxTransmission" or value.Name == "transmissionpart"
                    if phantom then
                        phantom = value:FindFirstChildWhichIsA("WeldConstraint")
                        if phantom then
                            local character = player.Character
                            local characterAdded
                            if not character then
                                characterAdded = player.CharacterAdded
                                character = characterAdded:Wait()
                            end
                            characterAdded = character
                            if character then
                                characterAdded = phantom.Part1 == character.HumanoidRootPart
                            end
                            if characterAdded then
                                characterAdded = result6.ball.get()
                                phantom:Destroy()
                                if characterAdded then
                                    local connection = nil
                                    local renderStepped = runService.RenderStepped
                                    connection = renderStepped:Connect(function()
                                        local result = characterAdded
                                        local attribute = result:GetAttribute("highlighted")
                                        local abilityButtonPress
                                        if attribute ~= true then
                                            if attribute == false then
                                                abilityButtonPress = connection
                                                abilityButtonPress:Disconnect()
                                            end
                                        else
                                            abilityButtonPress = replicatedStorage.Remotes.AbilityButtonPress
                                            abilityButtonPress:Fire()
                                            result6.__properties.__parried = true
                                            task.delay(1, function()
                                                result6.__properties.__parried = false
                                            end)
                                        end
                                    end)
                                    task.delay(3, function()
                                        if connection and connection.Connected then
                                            local connection2 = connection
                                            connection2:Disconnect()
                                        end
                                    end)
                                end
                            end
                        end
                    end
                end
            end)
            local onClientEvent4 = replicatedStorage.Remotes.ParrySuccessAll.OnClientEvent
            onClientEvent4.Connect(onClientEvent4, function(value, value2)
                if value2.Parent and value2.Parent ~= player.Character and (not child or value2.Parent.Parent ~= child) then
                    return
                end
                local result = result6.player.get_closest()
                local result2 = result6.ball.get()
                local magnitude = not result2 or not result
                if not magnitude then
                    magnitude = (player.Character.PrimaryPart.Position - result.PrimaryPart.Position).Magnitude
                    local magnitude2 = (player.Character.PrimaryPart.Position - result2.Position).Magnitude
                    local unit = (player.Character.PrimaryPart.Position - result2.Position).Unit
                    local result3 = unit:Dot(result2.AssemblyLinearVelocity.Unit)
                    local result4 = result6.detection.is_curved()
                    if magnitude < 15 and magnitude2 < 15 and result3 > -0.25 and result4 then
                        result6.parry.execute_action()
                    end
                    local grabAnimation = result6.__properties
                    if grabAnimation.__grab_animation then
                        grabAnimation = result6.__properties.__grab_animation
                        grabAnimation:Stop()
                    end
                end
            end)
            onClientEvent4 = replicatedStorage.Remotes.ParrySuccess.OnClientEvent
            onClientEvent4.Connect(onClientEvent4, function()
                if child and player.Character.Parent == child then
                    local grabAnimation = result6.__properties
                    if grabAnimation.__grab_animation then
                        grabAnimation = result6.__properties.__grab_animation
                        grabAnimation:Stop()
                    end
                end
            end)
            onClientEvent4 = replicatedStorage.Remotes.ParrySuccessAll.OnClientEvent
            onClientEvent4.Connect(onClientEvent4, function(value, value2)
                local primaryPart = player.Character.PrimaryPart
                local result = result6.ball.get()
                local child = not result
                if not child then
                    child = result:FindFirstChild("zoomies")
                    local magnitude = not child
                    if not magnitude then
                        magnitude = child.VectorVelocity.Magnitude
                        local magnitude2 = (player.Character.PrimaryPart.Position - result.Position).Magnitude
                        local dataPing = stats.Network.ServerStatsItem["Data Ping"]
                        local result2 = dataPing:GetValue()
                        dataPing = math.min(magnitude / 100, 40)
                        local result3 = magnitude2 / magnitude - result2 / 1000
                        local result4 = magnitude > 1
                        local result5 = 15 - math.min(magnitude2 / 1000, 15) + dataPing
                        local result7 = result4
                        if result4 then
                            result7 = result3 > result2 / 10
                        end
                        if result7 then
                            result5 = math.max(result5 - 15, 15)
                        end
                        if value2 ~= primaryPart and magnitude2 > result5 then
                            result6.detection.__ball_properties.__curving = tick()
                        end
                    end
                end
            end)
            onClientEvent4 = {}
            onClientEvent4._childAddedConn = nil
            onClientEvent = onClientEvent4
            onClientEvent4.Enable = function(value)
                local properties = result6.__properties
                if not properties.__thunder_dash_enabled then
                    result6.__properties.__thunder_dash_enabled = true
                    properties = replicatedStorage
                    local child = properties:FindFirstChild("Shared")
                    if not child then
                        properties = replicatedStorage
                        child = properties:WaitForChild("Shared", 10)
                    end
                    properties = child
                    if child then
                        properties = child:FindFirstChild("Abilities") or child:WaitForChild("Abilities", 10)
                    end
                    local handler = not properties
                    if not handler then
                        handler = function(item)
                            local result = not result6.__properties.__thunder_dash_enabled or not item or not item:IsA("ModuleScript")
                            if not result then
                                result = safeRequire(item)
                                if builtinType(result) == "table" then
                                    if result.cooldown ~= nil then
                                        result.cooldown = 0
                                    end
                                    if result.cooldownReductionPerUpgrade ~= nil then
                                        result.cooldownReductionPerUpgrade = 0
                                    end
                                end
                            end
                        end
                        local childAddedConn = properties.GetChildren
                        local childAdded, result
                        result, childAddedConn, childAdded = ipairs(childAddedConn(properties))
                        result, childAddedConn, childAdded = resolveIterator(result, childAddedConn, childAdded)
                        for key, item in result, childAddedConn, childAdded do
                            handler(item)
                        end
                        if value._childAddedConn then
                            childAddedConn = value._childAddedConn
                            childAddedConn:Disconnect()
                            value._childAddedConn = nil
                        end
                        childAdded = properties.ChildAdded
                        value._childAddedConn = childAdded:Connect(handler)
                    end
                end
            end
            onClientEvent.Disable = function(value)
                result6.__properties.__thunder_dash_enabled = false
                if value._childAddedConn then
                    local childAddedConn = value._childAddedConn
                    childAddedConn:Disconnect()
                    value._childAddedConn = nil
                end
            end
            result6.triggerbot = {}
            onClientEvent4 = false
            result6.triggerbot.trigger = function(value)
                local child = onClientEvent4
                if not child then
                    local parries = result6.__triggerbot
                    if not parries.__is_parrying then
                        parries = result6.__triggerbot.__parries
                        if not (parries > result6.__triggerbot.__max_parries) then
                            child = player.Character and player.Character.PrimaryPart
                            if child then
                                parries = player.Character.PrimaryPart
                                child = parries:FindFirstChild("SingularityCape")
                            end
                            if not child then
                                onClientEvent4 = true
                                result6.__triggerbot.__is_parrying = true
                                result6.__triggerbot.__parries = result6.__triggerbot.__parries + 1
                                result6.parry.execute()
                                if result6.__properties.__play_animation then
                                    result6.animation.play_grab_parry()
                                end
                                task.delay(0.2, function()
                                    onClientEvent4 = false
                                    if result6.__triggerbot.__parries > 0 then
                                        result6.__triggerbot.__parries = result6.__triggerbot.__parries - 1
                                    end
                                end)
                                task.spawn(function()
                                    local result = tick()
                                    local heartbeat
                                    while true do
                                        heartbeat = runService.Heartbeat
                                        heartbeat:Wait()
                                        if tick() - result >= 0.15 or not result6.__triggerbot.__is_parrying then
                                            break
                                        end
                                    end
                                    result6.__triggerbot.__is_parrying = false
                                end)
                            end
                        end
                    end
                end
            end
            result6.triggerbot.loop = function()
                local child = not result6.__triggerbot.__enabled
                if not child then
                    child = player.Character and player.Character.PrimaryPart
                    local primaryPart
                    if child then
                        primaryPart = player.Character.PrimaryPart
                        child = primaryPart:FindFirstChild("SingularityCape")
                    end
                    if not child then
                        primaryPart = workspace2
                        child = primaryPart:FindFirstChild("Balls")
                        primaryPart = not child
                        if not primaryPart then
                            local getChildren = child.GetChildren
                            local result
                            primaryPart, getChildren, result = pairs(getChildren(child))
                            primaryPart, getChildren, result = resolveIterator(primaryPart, getChildren, result)
                            local matched = false
                            local result2
                            for key, item in primaryPart, getChildren, result do
                                result2 = item
                                if item:IsA("BasePart") and item:GetAttribute("target") == player.Name then
                                    matched = true
                                    break
                                end
                            end
                            if matched then
                                result6.triggerbot.trigger(result2)
                            end
                        end
                    end
                end
            end
            result6.triggerbot.enable = function(value)
                result6.__triggerbot.__enabled = value
                local connections
                if value then
                    connections = not result6.__properties.__connections.__triggerbot
                    if connections then
                        connections = result6.__properties.__connections
                        local heartbeat = runService.Heartbeat
                        connections.__triggerbot = heartbeat:Connect(result6.triggerbot.loop)
                    end
                else
                    if result6.__properties.__connections.__triggerbot then
                        local triggerbot = result6.__properties.__connections.__triggerbot
                        triggerbot:Disconnect()
                        result6.__properties.__connections.__triggerbot = nil
                    end
                    result6.__triggerbot.__is_parrying = false
                    result6.__triggerbot.__parries = 0
                    onClientEvent4 = false
                end
            end
            result6.manual_spam = {}
            local result64 = nil
            local result65 = false
            local result66 = 0
            local result67 = 0
            local result68 = 0
            local result69 = true
            local connection2 = nil
            result33 = (function(value)
                return function()
                    if not connection2 then
                        local heartbeat = runService.Heartbeat
                        connection2 = heartbeat:Connect(function(value2)
                            if result65 then
                                result67 = result67 + value2
                                if result67 >= 0.1 then
                                    result68 = math.floor(result66 / result67)
                                    result66 = 0
                                    result67 = 0
                                end
                                local handler
                                if result24 then
                                    handler = function()
                                        value(result6.curve.get_cframe())
                                        result66 = result66 + 1
                                    end
                                    pcall(handler)
                                    if result69 then
                                        result6.animation.play_grab_parry()
                                    end
                                end
                            end
                        end)
                    end
                end
            end)(handler9)
            handler20 = function()
                if connection2 then
                    local connection = connection2
                    connection:Disconnect()
                    connection2 = nil
                end
                result66 = 0
                result67 = 0
            end
            result6.manual_spam.start = (function(value)
                return function()
                    result6.manual_spam.stop()
                    result6.__properties.__manual_spam_enabled = true
                    result65 = true
                    value()
                    local keypress = result6.parry.keypress
                    local execute = result6.parry.execute
                    local playGrabParry = result6.animation.play_grab_parry
                    local result = 0.015
                    result64 = coroutine.create(function()
                        local result2 = 0
                        local startedAt, properties
                        while true do
                            properties = result6.__properties
                            if properties.__manual_spam_enabled then
                                startedAt = os.clock()
                                if startedAt - result2 >= result then
                                    result2 = startedAt
                                    if lookupGlobal("getgenv")().ManualSpamMode ~= "Keypress" then
                                        execute()
                                        if lookupGlobal("getgenv")().ManualSpamAnimationFix then
                                            properties = playGrabParry
                                        else
                                            coroutine.yield()
                                            continue
                                        end
                                    else
                                        properties = keypress
                                    end
                                    properties()
                                end
                                coroutine.yield()
                            else
                                break
                            end
                        end
                    end)
                    task.spawn(function()
                        while result6.__properties.__manual_spam_enabled and result64 and coroutine.status(result64) ~= "dead" do
                            coroutine.resume(result64)
                            task.wait()
                        end
                    end)
                end
            end)(result33)
            result6.manual_spam.stop = (function(value)
                return function()
                    result6.__properties.__manual_spam_enabled = false
                    result65 = false
                    result64 = nil
                    value()
                end
            end)(handler20)
            result6.auto_spam = {}
            result6.auto_spam.get_entity_properties = function(value)
                result6.player.get_closest()
                if result60 and player.Character and player.Character.PrimaryPart and result60.PrimaryPart then
                    return {
                        Velocity = result60.PrimaryPart.AssemblyLinearVelocity,
                        Direction = (player.Character.PrimaryPart.Position - result60.PrimaryPart.Position).Unit,
                        Distance = (player.Character.PrimaryPart.Position - result60.PrimaryPart.Position).Magnitude,
                    }
                end
                return false
            end
            result6.auto_spam.get_ball_properties = function(value)
                local result = result6.ball.get()
                local assemblyLinearVelocity = not result or not player.Character or not player.Character.PrimaryPart
                if assemblyLinearVelocity then
                    return false
                end
                assemblyLinearVelocity = result.AssemblyLinearVelocity
                local unit = (player.Character.PrimaryPart.Position - result.Position).Unit
                return {
                    Velocity = assemblyLinearVelocity,
                    Direction = unit,
                    Distance = (player.Character.PrimaryPart.Position - result.Position).Magnitude,
                    Dot = assemblyLinearVelocity.Magnitude > 0 and unit:Dot(assemblyLinearVelocity.Unit) or 0,
                }
            end
            result6.auto_spam.spam_service = function(value)
                local result = result6.ball.get()
                local result2 = result6.player.get_closest()
                local assemblyLinearVelocity = not result or not result2 or not result2.PrimaryPart or not player.Character or not player.Character.PrimaryPart
                if not assemblyLinearVelocity then
                    assemblyLinearVelocity = result.AssemblyLinearVelocity
                    local magnitude = assemblyLinearVelocity.Magnitude
                    local unit = (player.Character.PrimaryPart.Position - result.Position).Unit
                    local result3 = magnitude > 0 and unit:Dot(assemblyLinearVelocity.Unit) or 0
                    local result4 = player
                    local result5 = result4:DistanceFromCharacter(result2.PrimaryPart.Position)
                    result4 = value.Ping + math.min(magnitude / 6, 255)
                    local result7 = value.Entity_Properties.Distance > result4 or value.Ball_Properties.Distance > result4 or result5 > result4
                    if not result7 then
                        result7 = 5 - math.min(magnitude / 5, 5)
                        return result4 - math.clamp(result3, -1, 0) * result7
                    end
                end
                return 0
            end
            result6.auto_spam.start = (function(value)
                return function()
                    if result6.__properties.__connections.__auto_spam then
                        local autoSpam = result6.__properties.__connections.__auto_spam
                        autoSpam:Disconnect()
                    end
                    result6.__properties.__auto_spam_enabled = true
                    local connections = result6.__properties.__connections
                    local preSimulation = runService.PreSimulation
                    connections.__auto_spam = preSimulation:Connect(function()
                        local result = not result6.__properties.__auto_spam_enabled
                        if not result then
                            result = result6.ball.get()
                            if result and not result6.__properties.__slashesoffury_active then
                                local result2 = not result:FindFirstChild("zoomies")
                                if not result2 then
                                    result6.player.get_closest()
                                    local autoSpam = result6.auto_spam
                                    result2 = autoSpam:get_ball_properties()
                                    local autoSpam2 = result6.auto_spam
                                    autoSpam = autoSpam2:get_entity_properties()
                                    autoSpam2 = not result2 or not autoSpam or not result60 or not result60.PrimaryPart
                                    if not autoSpam2 then
                                        local dataPing = stats.Network.ServerStatsItem["Data Ping"]
                                        autoSpam2 = dataPing:GetValue()
                                        dataPing = math.clamp(autoSpam2 / 10, 1, 16)
                                        local result3 = result6.auto_spam.spam_service({Ball_Properties = result2, Entity_Properties = autoSpam, Ping = dataPing})
                                        local result4 = player
                                        local result5 = result4:DistanceFromCharacter(result60.PrimaryPart.Position)
                                        local attribute = player
                                        result4 = attribute:DistanceFromCharacter(result.Position)
                                        attribute = result:GetAttribute("target")
                                        if attribute and not (result5 > result3) and not (result4 > result3) then
                                            local character = player.Character
                                            if not character:GetAttribute("Pulsed") and ((attribute ~= player.Name or not (result5 > 30) or not (result4 > 30)) and (result4 <= result3 and result6.__properties.__parries > result6.__properties.__spam_threshold)) then
                                                if lookupGlobal("getgenv")().AutoSpamMode ~= "Keypress" then
                                                    result6.parry.execute()
                                                    if lookupGlobal("getgenv")().AutoSpamAnimationFix and value then
                                                        value()
                                                    end
                                                else
                                                    if value then
                                                        value()
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end)
                end
            end)(handler18)
            result6.auto_spam.stop = function()
                result6.__properties.__auto_spam_enabled = false
                if result6.__properties.__connections.__auto_spam then
                    local autoSpam = result6.__properties.__connections.__auto_spam
                    autoSpam:Disconnect()
                    result6.__properties.__connections.__auto_spam = nil
                end
            end
            result6.autoparry = {}
            result6.autoparry.start = function()
                if result6.__properties.__connections.__autoparry then
                    local autoparry = result6.__properties.__connections.__autoparry
                    autoparry:Disconnect()
                end
                local connections = result6.__properties.__connections
                local preSimulation = runService.PreSimulation
                connections.__autoparry = preSimulation:Connect(function()
                    local result = not result6.__properties.__autoparry_enabled or not player.Character or not player.Character.PrimaryPart
                    if not result then
                        result = result6.ball.get_all()
                        local result2 = result6.ball.get()
                        local result3 = nil
                        local attribute = workspace2
                        local child = attribute:FindFirstChild("TrainingBalls")
                        local trainingBalls, magnitude
                        if child then
                            trainingBalls = workspace2.TrainingBalls
                            attribute = trainingBalls.GetChildren
                            child, attribute, trainingBalls = pairs(attribute(trainingBalls))
                            child, attribute, trainingBalls = resolveIterator(child, attribute, trainingBalls)
                            local matched = false
                            for key, item in child, attribute, trainingBalls do
                                magnitude = item
                                if item:GetAttribute("realBall") then
                                    matched = true
                                    break
                                end
                            end
                            if matched then
                                result3 = magnitude
                            end
                        end
                        child, attribute, trainingBalls = pairs(result)
                        child, attribute, trainingBalls = resolveIterator(child, attribute, trainingBalls)
                        local matched2 = false
                        local attribute2, dataPing, magnitude2, result4, result5, dataPing2, result7, result8, result9, child2, child3, character, child4, child5, replicatedStorage2, child6
                        for key2, item2 in child, attribute, trainingBalls do
                            magnitude = item2
                            child6 = result6.__triggerbot.__enabled
                            if child6 then
                                matched2 = true
                                break
                            end
                            attribute2 = lookupGlobal("getgenv")()
                            if attribute2.BallVelocityAbove800 then
                                matched2 = true
                                break
                            end
                            child6 = not item2
                            if not child6 then
                                child6 = item2:FindFirstChild("zoomies")
                                attribute2 = not child6
                                if not attribute2 then
                                    dataPing = item2:GetAttributeChangedSignal("target")
                                    dataPing:Once(function()
                                        result6.__properties.__parried = false
                                    end)
                                    attribute2 = result6.__properties.__parried
                                    if not attribute2 then
                                        attribute2 = item2:GetAttribute("target")
                                        dataPing = child6.VectorVelocity
                                        magnitude2 = (player.Character.PrimaryPart.Position - item2.Position).Magnitude
                                        dataPing2 = stats.Network.ServerStatsItem["Data Ping"]
                                        result4 = dataPing2:GetValue() / 10
                                        result5 = math.clamp(result4 / 10, 5, 17)
                                        dataPing2 = dataPing.Magnitude
                                        result7 = (2.4 + math.min(math.max(dataPing2 - 9.5, 0), 650) * 0.002) * result6.__properties.__divisor_multiplier
                                        result8 = result5 + math.max(dataPing2 / result7, 9.5)
                                        result9 = result6.detection.is_curved()
                                        if item2:FindFirstChild("AeroDynamicSlashVFX") then
                                            child3 = item2.AeroDynamicSlashVFX
                                            child3:Destroy()
                                            result6.__properties.__tornado_time = tick()
                                        end
                                        child3 = addTab
                                        if child3:FindFirstChild("Tornado") then
                                            child3 = tick() - result6.__properties.__tornado_time
                                            child5 = addTab.Tornado
                                            if child3 < (child5:GetAttribute("TornadoTime") or 1) + 0.314159 then
                                                continue
                                            end
                                        end
                                        child2 = result2
                                        if result2 then
                                            child2 = result2:GetAttribute("target") == player.Name
                                        end
                                        if child2 then
                                            child2 = result9
                                        end
                                        if not child2 then
                                            child2 = magnitude:FindFirstChild("ComboCounter")
                                            if not child2 then
                                                child3 = player.Character.PrimaryPart
                                                child2 = child3:FindFirstChild("SingularityCape")
                                                if not child2 then
                                                    child2 = result6.__config.__detections.__infinity and result6.__properties.__infinity_active
                                                    if not child2 then
                                                        child2 = result6.__config.__detections.__deathslash and result6.__properties.__deathslash_active
                                                        if not child2 then
                                                            child2 = result6.__config.__detections.__timehole and result6.__properties.__timehole_active
                                                            if not child2 then
                                                                child2 = result6.__config.__detections.__slashesoffury and result6.__properties.__slashesoffury_active
                                                                if not child2 then
                                                                    child2 = attribute2 == player.Name and magnitude2 <= result8
                                                                    if child2 then
                                                                        child3 = lookupGlobal("getgenv")()
                                                                        if child3.AutoAbility then
                                                                            child2 = player.PlayerGui.Hotbar.Ability.UIGradient
                                                                            child3 = child2
                                                                            if child2 then
                                                                                child3 = child2.Offset.Y == 0.5
                                                                            end
                                                                            if child3 then
                                                                                child3 = player.Character
                                                                                if child3 then
                                                                                    character = player.Character
                                                                                    child3 = character:FindFirstChild("Abilities")
                                                                                end
                                                                                if child3 then
                                                                                    child3 = player.Character.Abilities
                                                                                    if child3:FindFirstChild("Raging Deflection") and child3["Raging Deflection"].Enabled or child3:FindFirstChild("Rapture") and child3.Rapture.Enabled or child3:FindFirstChild("Calming Deflection") and child3["Calming Deflection"].Enabled or child3:FindFirstChild("Aerodynamic Slash") and child3["Aerodynamic Slash"].Enabled or child3:FindFirstChild("Fracture") and child3.Fracture.Enabled or child3:FindFirstChild("Death Slash") and child3["Death Slash"].Enabled then
                                                                                        result6.__properties.__parried = true
                                                                                        child4 = replicatedStorage.Remotes.AbilityButtonPress
                                                                                        child4:Fire()
                                                                                        task.wait(2.432)
                                                                                        replicatedStorage2 = replicatedStorage
                                                                                        child5 = replicatedStorage2:WaitForChild("Remotes")
                                                                                        child4 = child5:WaitForChild("DeathSlashShootActivation")
                                                                                        child4:FireServer(true)
                                                                                        continue
                                                                                    end
                                                                                end
                                                                            end
                                                                        end
                                                                    end
                                                                    if attribute2 == player.Name and magnitude2 <= result8 then
                                                                        if lookupGlobal("getgenv")().AutoParryMode ~= "Keypress" then
                                                                            result6.parry.execute_action()
                                                                        else
                                                                            result6.parry.keypress()
                                                                        end
                                                                        result6.__properties.__parried = true
                                                                    end
                                                                    child2 = tick()
                                                                    while true do
                                                                        character = runService.Stepped
                                                                        character:Wait()
                                                                        if tick() - child2 >= 1 or not result6.__properties.__parried then
                                                                            break
                                                                        end
                                                                    end
                                                                    result6.__properties.__parried = false
                                                                    continue
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                        if not matched2 and result3 then
                            child = result3:FindFirstChild("zoomies")
                            if child then
                                trainingBalls = result3:GetAttributeChangedSignal("target")
                                trainingBalls:Once(function()
                                    result6.__properties.__training_parried = false
                                end)
                                attribute = not result6.__properties.__training_parried
                                if attribute then
                                    attribute = result3:GetAttribute("target")
                                    trainingBalls = child.VectorVelocity
                                    magnitude = player
                                    local result10 = magnitude:DistanceFromCharacter(result3.Position)
                                    magnitude = trainingBalls.Magnitude
                                    dataPing = stats.Network.ServerStatsItem["Data Ping"]
                                    child6 = dataPing:GetValue() / 10
                                    attribute2 = math.clamp(child6 / 10, 5, 17)
                                    magnitude2 = (2.4 + math.min(math.max(magnitude - 9.5, 0), 650) * 0.002) * result6.__properties.__divisor_multiplier
                                    result4 = attribute2 + math.max(magnitude / magnitude2, 9.5)
                                    result5 = attribute == player.Name and result10 <= result4
                                    if result5 then
                                        if lookupGlobal("getgenv")().AutoParryMode ~= "Keypress" then
                                            result6.parry.execute_action()
                                        else
                                            result6.parry.keypress()
                                        end
                                        result6.__properties.__training_parried = true
                                        result5 = tick()
                                        local stepped
                                        while true do
                                            stepped = runService.Stepped
                                            stepped:Wait()
                                            if tick() - result5 >= 1 or not result6.__properties.__training_parried then
                                                break
                                            end
                                        end
                                        result6.__properties.__training_parried = false
                                    end
                                end
                            end
                        end
                    end
                end)
            end
            result6.autoparry.stop = function()
                if result6.__properties.__connections.__autoparry then
                    local autoparry = result6.__properties.__connections.__autoparry
                    autoparry:Disconnect()
                    result6.__properties.__connections.__autoparry = nil
                end
            end
            lookupGlobal("getgenv")().AutoParryMode = lookupGlobal("getgenv")().AutoParryMode or "Remote"
            lookupGlobal("getgenv")().ManualSpamMode = lookupGlobal("getgenv")().ManualSpamMode or "Remote"
            lookupGlobal("getgenv")().AutoSpamMode = lookupGlobal("getgenv")().AutoSpamMode or "Remote"
            lookupGlobal("getgenv")().AutoSpamAnimationFix = lookupGlobal("getgenv")().AutoSpamAnimationFix ~= false
            lookupGlobal("getgenv")().AutoSpamNotify = true
            lookupGlobal("getgenv")().AutoParryNotify = true
            lookupGlobal("getgenv")().ManualSpamNotify = true
            lookupGlobal("getgenv")().TriggerbotNotify = true
            lookupGlobal("getgenv")().ManualSpamAnimationFix = true
            result69 = true
            result34 = "_aerisFinisherPoseLock"
            result35 = (function(value)
                return function()
                    local character = not lookupGlobal("getgenv")().CharacterModifierEnabled
                    if not character then
                        character = player.Character
                        local result = not character
                        if not result then
                            result = character:FindFirstChildOfClass("Humanoid")
                            local child = character:FindFirstChild("HumanoidRootPart")
                            local result2, customGravity
                            if result then
                                if not lookupGlobal("getgenv")().OriginalValues or lookupGlobal("getgenv")().OriginalValues.Character ~= character then
                                    lookupGlobal("getgenv")().OriginalValues = {
                                        Character = character,
                                        WalkSpeed = result.WalkSpeed,
                                        JumpPower = result.JumpPower,
                                        JumpHeight = result.JumpHeight,
                                        HipHeight = result.HipHeight,
                                        AutoRotate = result.AutoRotate,
                                    }
                                end
                                if lookupGlobal("getgenv")().WalkspeedCheckboxEnabled then
                                    customGravity = lookupGlobal("getgenv")().CustomWalkSpeed
                                    result.WalkSpeed = builtinTonumber(customGravity) or 36
                                end
                                if lookupGlobal("getgenv")().JumpPowerCheckboxEnabled then
                                    if result.UseJumpPower then
                                        customGravity = lookupGlobal("getgenv")().CustomJumpPower
                                        result.JumpPower = builtinTonumber(customGravity) or 50
                                    else
                                        customGravity = lookupGlobal("getgenv")().CustomJumpHeight
                                        result.JumpHeight = builtinTonumber(customGravity) or 7.2
                                    end
                                end
                                if lookupGlobal("getgenv")().HipHeightCheckboxEnabled then
                                    customGravity = lookupGlobal("getgenv")().CustomHipHeight
                                    result.HipHeight = builtinTonumber(customGravity) or 0
                                end
                                if lookupGlobal("getgenv")()[value] then
                                    result.AutoRotate = false
                                else
                                    result2 = lookupGlobal("getgenv")().SpinbotCheckboxEnabled and child
                                    if result2 then
                                        result.AutoRotate = false
                                        result2 = lookupGlobal("getgenv")()
                                        local result3 = lookupGlobal("getgenv")().spinAngle or 0
                                        local customSpinSpeed = lookupGlobal("getgenv")().CustomSpinSpeed
                                        result2.spinAngle = (result3 + (builtinTonumber(customSpinSpeed) or 5)) % 360
                                        child.CFrame = CFrame.new(child.Position) * CFrame.Angles(0, math.rad(lookupGlobal("getgenv")().spinAngle), 0)
                                    else
                                        if lookupGlobal("getgenv")().OriginalValues.AutoRotate ~= nil then
                                            result.AutoRotate = lookupGlobal("getgenv")().OriginalValues.AutoRotate
                                        end
                                    end
                                end
                            end
                            if lookupGlobal("getgenv")().GravityCheckboxEnabled then
                                result2 = workspace3
                                customGravity = lookupGlobal("getgenv")().CustomGravity
                                result2.Gravity = builtinTonumber(customGravity) or 196.2
                            end
                        end
                    end
                end
            end)(result34)
            handler21 = function()
                local character = player.Character
                local originalValues = lookupGlobal("getgenv")().OriginalValues
                local result = character
                if character then
                    result = originalValues
                end
                if result then
                    result = originalValues.Character == character
                end
                if result then
                    result = character:FindFirstChildOfClass("Humanoid")
                    if result then
                        if originalValues.WalkSpeed ~= nil then
                            result.WalkSpeed = originalValues.WalkSpeed
                        end
                        if result.UseJumpPower then
                            if originalValues.JumpPower ~= nil then
                                result.JumpPower = originalValues.JumpPower
                            end
                        else
                            if originalValues.JumpHeight ~= nil then
                                result.JumpHeight = originalValues.JumpHeight
                            end
                        end
                        if originalValues.HipHeight ~= nil then
                            result.HipHeight = originalValues.HipHeight
                        end
                        if originalValues.AutoRotate ~= nil then
                            result.AutoRotate = originalValues.AutoRotate
                        end
                    end
                end
                workspace3.Gravity = 196.2
            end
            handler22 = function(value)
                lookupGlobal("getgenv")().InfiniteJumpCheckboxEnabled = value
                local characterModifierEnabled = value
                if value then
                    characterModifierEnabled = lookupGlobal("getgenv")().CharacterModifierEnabled
                end
                if characterModifierEnabled then
                    characterModifierEnabled = not lookupGlobal("getgenv")().InfiniteJumpConnection
                    if characterModifierEnabled then
                        characterModifierEnabled = lookupGlobal("getgenv")()
                        local jumpRequest = userInputService.JumpRequest
                        characterModifierEnabled.InfiniteJumpConnection = jumpRequest:Connect(function()
                            local character = not lookupGlobal("getgenv")().CharacterModifierEnabled or not lookupGlobal("getgenv")().InfiniteJumpCheckboxEnabled
                            if not character then
                                character = player.Character
                                local result = character
                                if character then
                                    result = character:FindFirstChildOfClass("Humanoid")
                                end
                                if result then
                                    result:ChangeState(Enum.HumanoidStateType.Jumping)
                                end
                            end
                        end)
                    end
                else
                    local infiniteJumpConnection = lookupGlobal("getgenv")()
                    if infiniteJumpConnection.InfiniteJumpConnection then
                        infiniteJumpConnection = lookupGlobal("getgenv")().InfiniteJumpConnection
                        infiniteJumpConnection:Disconnect()
                        lookupGlobal("getgenv")().InfiniteJumpConnection = nil
                    end
                end
            end
            result36 = (function(value, value2, value3)
                return function(value4)
                    lookupGlobal("getgenv")().CharacterModifierEnabled = value4
                    local characterAddedConnection
                    if value4 then
                        lookupGlobal("getgenv")().spinAngle = lookupGlobal("getgenv")().spinAngle or 0
                        local result = not lookupGlobal("getgenv")().CharacterConnection
                        local characterAdded
                        if result then
                            result = lookupGlobal("getgenv")()
                            characterAdded = runService.Heartbeat
                            result.CharacterConnection = characterAdded:Connect(function()
                                local result = value
                                pcall(result)
                            end)
                        end
                        result = not lookupGlobal("getgenv")().CharacterAddedConnection
                        if result then
                            result = lookupGlobal("getgenv")()
                            characterAdded = player.CharacterAdded
                            result.CharacterAddedConnection = characterAdded:Connect(function(value3)
                                local result = value3
                                task.spawn(function()
                                    local result2 = result
                                    result2:WaitForChild("Humanoid", 5)
                                    local result3 = result
                                    result3:WaitForChild("HumanoidRootPart", 5)
                                    task.wait(0.1)
                                    if lookupGlobal("getgenv")().CharacterModifierEnabled then
                                        lookupGlobal("getgenv")().OriginalValues = nil
                                        value()
                                        value2(lookupGlobal("getgenv")().InfiniteJumpCheckboxEnabled == true)
                                    end
                                end)
                            end)
                        end
                        value()
                        value2(lookupGlobal("getgenv")().InfiniteJumpCheckboxEnabled == true)
                    else
                        characterAddedConnection = lookupGlobal("getgenv")()
                        if characterAddedConnection.CharacterConnection then
                            characterAddedConnection = lookupGlobal("getgenv")().CharacterConnection
                            characterAddedConnection:Disconnect()
                            lookupGlobal("getgenv")().CharacterConnection = nil
                        end
                        characterAddedConnection = lookupGlobal("getgenv")()
                        if characterAddedConnection.CharacterAddedConnection then
                            characterAddedConnection = lookupGlobal("getgenv")().CharacterAddedConnection
                            characterAddedConnection:Disconnect()
                            lookupGlobal("getgenv")().CharacterAddedConnection = nil
                        end
                        characterAddedConnection = lookupGlobal("getgenv")()
                        if characterAddedConnection.InfiniteJumpConnection then
                            characterAddedConnection = lookupGlobal("getgenv")().InfiniteJumpConnection
                            characterAddedConnection:Disconnect()
                            lookupGlobal("getgenv")().InfiniteJumpConnection = nil
                        end
                        value3()
                        lookupGlobal("getgenv")().OriginalValues = nil
                        lookupGlobal("getgenv")().spinAngle = nil
                    end
                end
            end)(result35, handler22, handler21)
            result37 = {}
            result38 = (function(value, value2)
                return function(value3)
                    local result = value3
                    local animationType = builtinType(result) ~= "string"
                    if not animationType then
                        animationType = result == ""
                    end
                    if animationType then
                        animationType = nil
                    else
                        animationType = value[result]
                        if animationType then
                            animationType = value[result]
                            return animationType
                        end
                        animationType = nil
                        local aerisItemInfosMod = lookupGlobal("getgenv")()._aerisItemInfosMod
                        local child = builtinType(aerisItemInfosMod) == "table"
                        local child2
                        if child then
                            child2 = aerisItemInfosMod.Sword
                            child = builtinType(child2) == "table"
                        end
                        local result2, child3, animationType2, result3
                        if child then
                            child = aerisItemInfosMod.Sword[result]
                            child2 = builtinType(child)
                            if child2 ~= "table" then
                                child3 = string.lower(result)
                                animationType2 = aerisItemInfosMod.Sword
                                child2, animationType2, result3 = pairs(animationType2)
                                child2, animationType2, result3 = resolveIterator(child2, animationType2, result3)
                                local matched = false
                                for key, item in child2, animationType2, result3 do
                                    result2 = item
                                    if builtinType(item) == "table" and (string.lower(tostring(key)) == child3 or string.lower(tostring(item.DisplayName or "")) == child3) then
                                        matched = true
                                        break
                                    end
                                end
                                if matched then
                                    child = result2
                                end
                            end
                            child3 = builtinType(child) == "table"
                            if child3 then
                                animationType2 = child.AnimationType
                                child3 = builtinType(animationType2) == "string"
                            end
                            if child3 then
                                child3 = child.AnimationType ~= ""
                            end
                            if child3 then
                                animationType = child.AnimationType
                            end
                        end
                        if not animationType then
                            child3 = function()
                                local replicatedStorage2 = replicatedStorage
                                local child = replicatedStorage2:FindFirstChild("Shared")
                                local child2 = child
                                if child then
                                    child2 = child:FindFirstChild("ReplicatedInstances")
                                end
                                local child3 = child2
                                if child2 then
                                    child3 = child2:FindFirstChild("Swords")
                                end
                                local result2 = child3
                                if child3 then
                                    result2 = safeRequire(child3)
                                end
                                local result3 = builtinType(result2) == "table"
                                if result3 then
                                    local getSword = result2.GetSword
                                    result3 = builtinType(getSword) == "function"
                                end
                                if result3 then
                                    result3 = result2:GetSword(result)
                                    local result4 = builtinType(result3) == "table"
                                    if result4 then
                                        local animationType2 = result3.AnimationType
                                        result4 = builtinType(animationType2) == "string"
                                    end
                                    if result4 then
                                        result4 = result3.AnimationType ~= ""
                                    end
                                    if result4 then
                                        animationType = result3.AnimationType
                                    end
                                end
                            end
                            pcall(child3)
                        end
                        if not animationType then
                            child3 = function()
                                local getSword = replicatedStorage.Shared.ReplicatedInstances.Swords.GetSword
                                local result2 = getSword:Invoke(result)
                                local result3 = builtinType(result2) == "table"
                                if result3 then
                                    local animationType2 = result2.AnimationType
                                    result3 = builtinType(animationType2) == "string"
                                end
                                if result3 then
                                    result3 = result2.AnimationType ~= ""
                                end
                                if result3 then
                                    animationType = result2.AnimationType
                                end
                            end
                            pcall(child3)
                        end
                        child = value2
                        if child then
                            child3 = value2
                            child = child3:FindFirstChild("Collection")
                        end
                        child3 = child
                        if child then
                            child3 = child:FindFirstChild("Default")
                        end
                        child2 = child
                        if child then
                            child2 = animationType
                        end
                        if child2 then
                            child2 = child:FindFirstChild(animationType)
                        end
                        if not child2 then
                            child2 = child3
                        end
                        animationType2 = not child2
                        local result4
                        if not animationType2 then
                            animationType2 = function(child)
                                local result = {idle = nil, walk = nil}
                                local result2 = not child
                                if not result2 then
                                    local getDescendants = child.GetDescendants
                                    local result3
                                    result2, getDescendants, result3 = ipairs(getDescendants(child))
                                    result2, getDescendants, result3 = resolveIterator(result2, getDescendants, result3)
                                    local result4
                                    for key, item in result2, getDescendants, result3 do
                                        result4 = item:IsA("Animation") and item.AnimationId ~= ""
                                        if result4 then
                                            result4 = string.lower(item.Name)
                                            if result.idle or result4 ~= "idle" and not result4:find("idle", 1, true) and not result4:find("hold", 1, true) then
                                                if not result.walk and (result4 == "walk" or result4 == "run" or result4:find("walk", 1, true) or result4:find("run", 1, true)) then
                                                    result.walk = item
                                                end
                                            else
                                                result.idle = item
                                            end
                                        end
                                    end
                                end
                                return result
                            end
                            result3 = animationType2(child2)
                            result4 = child2 ~= child3 and child3
                            if result4 then
                                result4 = animationType2(child3)
                                result3.idle = result3.idle or result4.idle
                                result3.walk = result3.walk or result4.walk or result3.idle
                            else
                                result3.walk = result3.walk or result3.idle
                            end
                            value[result] = result3
                            return result3
                        end
                    end
                    return nil
                end
            end)(result37, child4)
            local result70 = nil
            local result71 = nil
            local connection3 = nil
            local result72 = ""
            handler23 = function()
                local handler
                if connection3 then
                    handler = function()
                        local connection = connection3
                        connection:Disconnect()
                    end
                    pcall(handler)
                    connection3 = nil
                end
                if result70 then
                    handler = function()
                        local result = result70
                        result:Stop(0.1)
                    end
                    pcall(handler)
                    handler = function()
                        local result = result70
                        result:Destroy()
                    end
                    pcall(handler)
                    result70 = nil
                end
                if result71 then
                    handler = function()
                        local result = result71
                        result:Stop(0.1)
                    end
                    pcall(handler)
                    handler = function()
                        local result = result71
                        result:Destroy()
                    end
                    pcall(handler)
                    result71 = nil
                end
                result72 = ""
            end
            result39 = (function(value, value2)
                return function(value3, value4)
                    local result = value3
                    value()
                    local result2 = not result
                    if not result2 then
                        result2 = builtinType(value4) ~= "string"
                    end
                    if not result2 then
                        result2 = value4 == ""
                    end
                    if not result2 then
                        result2 = result:FindFirstChildOfClass("Humanoid")
                        local child = result:FindFirstChild("HumanoidRootPart")
                        if not child then
                            child = result.PrimaryPart
                        end
                        local result3 = result2
                        if result2 then
                            result3 = result2:FindFirstChildOfClass("Animator")
                        end
                        local result4 = not result2 or not child or not result3
                        if not result4 then
                            result4 = value2(value4)
                            local result5 = not result4 or not result4.idle and not result4.walk
                            if not result5 then
                                result5 = result4.idle and result4.idle.AnimationId or ""
                                local result6 = result4.walk and result4.walk.AnimationId or ""
                                local getPlayingAnimationTracks = result3.GetPlayingAnimationTracks
                                local result7, handler
                                handler, getPlayingAnimationTracks, result7 = ipairs(getPlayingAnimationTracks(result3))
                                if type(handler) == "table" then
                                    local result8 = getmetatable(handler)
                                    local result9 = type(result8) == "table" and rawget(result8, "__iter")
                                    if type(result9) == "function" then
                                        handler, getPlayingAnimationTracks, result7 = result9(handler)
                                    else
                                        handler, getPlayingAnimationTracks, result7 = next, handler, nil
                                    end
                                end
                                local result10, result11, result12, result13, result14
                                while true do
                                    result11, result12 = handler(getPlayingAnimationTracks, result7)
                                    if result11 ~= nil then
                                        result7 = result11
                                        result13 = result12.Animation and result12.Animation.AnimationId
                                        result14 = result13
                                        if result13 then
                                            result14 = result13 ~= ""
                                        end
                                        if result14 then
                                            result14 = result13 == result5 or result13 == result6
                                        end
                                        if result14 then
                                            result10 = 16
                                            break
                                        end
                                    else
                                        result10 = 101
                                        break
                                    end
                                end
                                if result10 ~= 16 then
                                    handler = function(getPlayingAnimationTracks, value)
                                        local result = getPlayingAnimationTracks
                                        local success = not result
                                        if not success then
                                            local function handler()
                                                local result2 = result3
                                                return result2:LoadAnimation(result)
                                            end
                                            success, handler = pcall(handler)
                                            local result2 = not success or not handler
                                            if not result2 then
                                                handler.Looped = true
                                                result2 = value
                                                if value then
                                                    result2 = handler.Priority == Enum.AnimationPriority.Core
                                                end
                                                if result2 then
                                                    handler.Priority = value
                                                end
                                                return handler
                                            end
                                        end
                                        return nil
                                    end
                                    getPlayingAnimationTracks = handler(result4.idle, Enum.AnimationPriority.Idle)
                                    result70 = getPlayingAnimationTracks
                                    getPlayingAnimationTracks = result4.walk
                                    if getPlayingAnimationTracks then
                                        getPlayingAnimationTracks = result4.walk ~= result4.idle
                                    end
                                    if getPlayingAnimationTracks then
                                        getPlayingAnimationTracks = handler(result4.walk, Enum.AnimationPriority.Idle)
                                    end
                                    if not getPlayingAnimationTracks then
                                        getPlayingAnimationTracks = result70
                                    end
                                    result71 = getPlayingAnimationTracks
                                    result72 = value4
                                    getPlayingAnimationTracks = "_aerisIsEmoting"
                                    local heartbeat = runService.Heartbeat
                                    connection3 = heartbeat:Connect(function()
                                        local assemblyLinearVelocity = not lookupGlobal("getgenv")().skinChanger or result72 ~= lookupGlobal("getgenv")().swordModel or not result.Parent or result2.Health <= 0
                                        if assemblyLinearVelocity then
                                            value()
                                        else
                                            local handler = lookupGlobal("getgenv")()
                                            if handler[getPlayingAnimationTracks] then
                                                if result70 and result70.IsPlaying then
                                                    handler = function()
                                                        local result = result70
                                                        result:Stop(0.05)
                                                    end
                                                    pcall(handler)
                                                end
                                                if result71 and result71.IsPlaying then
                                                    handler = function()
                                                        local result = result71
                                                        result:Stop(0.05)
                                                    end
                                                    pcall(handler)
                                                end
                                            else
                                                assemblyLinearVelocity = child.AssemblyLinearVelocity
                                                local handler2
                                                if math.sqrt(assemblyLinearVelocity.X * assemblyLinearVelocity.X + assemblyLinearVelocity.Z * assemblyLinearVelocity.Z) > 2 then
                                                    if result71 and not result71.IsPlaying then
                                                        handler2 = function()
                                                            local result = result71
                                                            result:Play(0.15)
                                                        end
                                                        pcall(handler2)
                                                    end
                                                    if result70 and result70 ~= result71 and result70.IsPlaying then
                                                        pcall(function()
                                                            local result = result70
                                                            result:Stop(0.15)
                                                        end)
                                                    end
                                                else
                                                    if result70 and not result70.IsPlaying then
                                                        handler2 = function()
                                                            local result = result70
                                                            result:Play(0.15)
                                                        end
                                                        pcall(handler2)
                                                    end
                                                    if result71 and result71 ~= result70 and result71.IsPlaying then
                                                        pcall(function()
                                                            local result = result71
                                                            result:Stop(0.15)
                                                        end)
                                                    end
                                                end
                                            end
                                        end
                                    end)
                                end
                            end
                        end
                    end
                end
            end)(handler23, result38)
            result41 = {
                model = nil,
                humanoid = nil,
                animator = nil,
                root = nil,
                realChar = nil,
                hiddenVisuals = {},
                hiddenEffects = {},
                swordIdleTrack = nil,
                descConn = nil,
                bound = false,
            }
            result40 = result41
            result41.Destroy = function(value)
                local result = value
                local unbindFromRenderStep, runService2
                if result.bound then
                    unbindFromRenderStep = runService.UnbindFromRenderStep
                    runService2 = runService
                    pcall(unbindFromRenderStep, runService2, "AerisVisualRigSync")
                    result.bound = false
                end
                local handler
                if result.descConn then
                    handler = function()
                        local descConn = result.descConn
                        descConn:Disconnect()
                    end
                    pcall(handler)
                    result.descConn = nil
                end
                if result.swordIdleTrack then
                    handler = function()
                        local swordIdleTrack = result.swordIdleTrack
                        swordIdleTrack:Stop(0)
                    end
                    pcall(handler)
                    handler = function()
                        local swordIdleTrack = result.swordIdleTrack
                        swordIdleTrack:Destroy()
                    end
                    pcall(handler)
                    result.swordIdleTrack = nil
                end
                local function handler2(value)
                    local parent = not lookupGlobal("getgenv")().skinChanger or not result.realChar
                    if not parent then
                        parent = value.Parent
                        local result2, result3
                        while true do
                            result3 = parent
                            if parent then
                                result3 = parent ~= result.realChar
                            end
                            if result3 then
                                if parent:GetAttribute("AerisRealSword") then
                                    result2 = 31
                                    break
                                end
                                parent = parent.Parent
                            else
                                result2 = 9
                                break
                            end
                        end
                        if result2 ~= 9 then
                            return true
                        end
                    end
                    return false
                end
                local hiddenVisuals = result.hiddenVisuals
                local result2, result3, result4 = ipairs(hiddenVisuals)
                result2, result3, result4 = resolveIterator(result2, result3, result4)
                local handler3
                for key, item in result2, result3, result4 do
                    local value2 = item
                    handler3 = function()
                        if value2 and value2.Parent and not handler2(value2) then
                            value2.LocalTransparencyModifier = 0
                        end
                    end
                    pcall(handler3)
                end
                table.clear(result.hiddenVisuals)
                local hiddenEffects = result.hiddenEffects
                local result5, handler4, result6 = ipairs(hiddenEffects)
                result5, handler4, result6 = resolveIterator(result5, handler4, result6)
                for key2, item2 in result5, handler4, result6 do
                    local value3 = item2
                    handler3 = function()
                        if value3 and value3.Parent and not handler2(value3) then
                            local result = value3
                            local attribute = result:GetAttribute("AerisRigOrigEnabled")
                            if attribute ~= nil then
                                value3.Enabled = attribute
                                local result2 = value3
                                result2:SetAttribute("AerisRigOrigEnabled", nil)
                            end
                        end
                    end
                    pcall(handler3)
                end
                table.clear(result.hiddenEffects)
                if result.model then
                    handler4 = function()
                        local model = result.model
                        model:Destroy()
                    end
                    pcall(handler4)
                    result.model = nil
                end
                result.humanoid = nil
                result.animator = nil
                result.root = nil
                result.realChar = nil
            end
            result41.Create = (function(value)
                return function(value2)
                    local result = value2
                    result:Destroy()
                    local character = player.Character
                    local result2 = not character or not character.Parent
                    if not result2 then
                        result2 = character:FindFirstChildOfClass("Humanoid")
                        local child = character:FindFirstChild("HumanoidRootPart")
                        if not child then
                            child = character.PrimaryPart
                        end
                        local archivable = not result2 or not child
                        if not archivable then
                            archivable = character.Archivable
                            character.Archivable = true
                            local function aerisVisualEmoteRig()
                                local result = character
                                return result:Clone()
                            end
                            local success
                            success, aerisVisualEmoteRig = pcall(aerisVisualEmoteRig)
                            character.Archivable = archivable
                            if success and aerisVisualEmoteRig then
                                aerisVisualEmoteRig.Name = "AerisVisualEmoteRig"
                                local child2 = aerisVisualEmoteRig:FindFirstChild("Emote_Storage")
                                if child2 then
                                    child2:Destroy()
                                end
                                local child3 = aerisVisualEmoteRig:FindFirstChild("EmoteVFX_Storage")
                                if child3 then
                                    child3:Destroy()
                                end
                                local emoteVFXStorage = aerisVisualEmoteRig.GetDescendants
                                local parent, emoteStorage
                                emoteStorage, emoteVFXStorage, parent = ipairs(emoteVFXStorage(aerisVisualEmoteRig))
                                if type(emoteStorage) == "table" then
                                    local result3 = getmetatable(emoteStorage)
                                    local result4 = type(result3) == "table" and rawget(result3, "__iter")
                                    if type(result4) == "function" then
                                        emoteStorage, emoteVFXStorage, parent = result4(emoteStorage)
                                    else
                                        emoteStorage, emoteVFXStorage, parent = next, emoteStorage, nil
                                    end
                                end
                                local animator, attribute, attribute2, result5, result6
                                while true do
                                    result5, result6 = emoteStorage(emoteVFXStorage, parent)
                                    if result5 ~= nil then
                                        parent = result5
                                        animator = result6
                                        attribute = result6
                                        if result6 then
                                            attribute = result6.Parent
                                        end
                                        if attribute then
                                            attribute = animator:IsA("Script") or animator:IsA("LocalScript") or animator:IsA("ModuleScript") or animator:IsA("ForceField") or animator:IsA("BillboardGui") or animator:IsA("Highlight")
                                            if attribute then
                                                attribute = pcall
                                                local animator2 = animator
                                                attribute2 = function()
                                                    local animator = animator2
                                                    animator:Destroy()
                                                end
                                            else
                                                attribute = animator:GetAttribute("AerisRealSword")
                                                if attribute then
                                                    attribute = pcall
                                                    local animator3 = animator
                                                    attribute2 = function()
                                                        local animator = animator3
                                                        animator:Destroy()
                                                    end
                                                else
                                                    continue
                                                end
                                            end
                                            attribute(attribute2)
                                        end
                                    else
                                        break
                                    end
                                end
                                emoteVFXStorage = aerisVisualEmoteRig.GetDescendants
                                emoteStorage, emoteVFXStorage, parent = ipairs(emoteVFXStorage(aerisVisualEmoteRig))
                                if type(emoteStorage) == "table" then
                                    local result7 = getmetatable(emoteStorage)
                                    local result8 = type(result7) == "table" and rawget(result7, "__iter")
                                    if type(result8) == "function" then
                                        emoteStorage, emoteVFXStorage, parent = result8(emoteStorage)
                                    else
                                        emoteStorage, emoteVFXStorage, parent = next, emoteStorage, nil
                                    end
                                end
                                local result9, result10
                                while true do
                                    result9, result10 = emoteStorage(emoteVFXStorage, parent)
                                    if result9 ~= nil then
                                        parent = result9
                                        animator = result10
                                        attribute = result10
                                        if result10 then
                                            attribute = result10.Parent
                                        end
                                        if attribute then
                                            if animator:IsA("BasePart") then
                                                animator.CanCollide = false
                                                animator.CanQuery = false
                                                animator.CanTouch = false
                                                animator.Massless = true
                                            else
                                                if not animator:IsA("Decal") and not animator:IsA("Texture") then
                                                    continue
                                                end
                                            end
                                            animator.LocalTransparencyModifier = 0
                                        end
                                    else
                                        break
                                    end
                                end
                                emoteStorage = Instance.new("Folder")
                                emoteStorage.Name = "Emote_Storage"
                                emoteStorage.Parent = aerisVisualEmoteRig
                                emoteVFXStorage = Instance.new("Folder")
                                emoteVFXStorage.Name = "EmoteVFX_Storage"
                                emoteVFXStorage.Parent = aerisVisualEmoteRig
                                parent = aerisVisualEmoteRig:FindFirstChildOfClass("Humanoid")
                                local result11 = aerisVisualEmoteRig:FindFirstChild("HumanoidRootPart") or aerisVisualEmoteRig.PrimaryPart
                                animator = not parent or not result11
                                local result12, idle
                                if animator then
                                    attribute = function()
                                        local aerisVisualEmoteRig2 = aerisVisualEmoteRig
                                        aerisVisualEmoteRig2:Destroy()
                                    end
                                    pcall(attribute)
                                else
                                    attribute = parent.GetChildren
                                    animator, attribute, attribute2 = ipairs(attribute(parent))
                                    animator, attribute, attribute2 = resolveIterator(animator, attribute, attribute2)
                                    for key, item in animator, attribute, attribute2 do
                                        if item:IsA("Animator") then
                                            item:Destroy()
                                        end
                                    end
                                    animator = Instance.new("Animator")
                                    animator.Parent = parent
                                    parent.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
                                    parent.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
                                    parent.PlatformStand = true
                                    parent.AutoRotate = false
                                    attribute2 = function()
                                        parent.EvaluateStateMachine = false
                                    end
                                    pcall(attribute2)
                                    result11.Anchored = true
                                    result11.CFrame = child.CFrame
                                    aerisVisualEmoteRig.Parent = workspace2.CurrentCamera or workspace2
                                    result.model = aerisVisualEmoteRig
                                    result.humanoid = parent
                                    result.animator = animator
                                    result.root = result11
                                    result.realChar = character
                                    attribute2 = lookupGlobal("getgenv")().skinChanger and lookupGlobal("getgenv")().swordModel ~= "" and lookupGlobal("getgenv")().swordModel or lookupGlobal("getgenv")()._aerisOriginalSword or character:GetAttribute("CurrentlyEquippedSword")
                                    if not attribute2 then
                                        result12 = player
                                        attribute2 = result12:GetAttribute("CurrentlyEquippedSword")
                                    end
                                    result12 = attribute2
                                    if attribute2 then
                                        result12 = value(attribute2)
                                    end
                                    idle = result12
                                    if result12 then
                                        idle = result12.idle
                                    end
                                    local handler
                                    if idle then
                                        local animator4, value3 = animator, result12
                                        handler = function()
                                            local animator = animator4
                                            local result2 = animator:LoadAnimation(value3.idle)
                                            result2.Looped = true
                                            result2.Priority = Enum.AnimationPriority.Idle
                                            result2:Play(0.05)
                                            result.swordIdleTrack = result2
                                        end
                                        pcall(handler)
                                    end
                                    idle = function(item)
                                        local result2 = item
                                        if not result2:IsA("BasePart") and not result2:IsA("Decal") and not result2:IsA("Texture") then
                                            if result2:IsA("ParticleEmitter") or result2:IsA("Trail") or result2:IsA("Beam") or result2:IsA("Light") or result2:IsA("Fire") or result2:IsA("Smoke") or result2:IsA("Sparkles") or result2:IsA("Highlight") then
                                                if result2:GetAttribute("AerisRigOrigEnabled") == nil then
                                                    result2:SetAttribute("AerisRigOrigEnabled", result2.Enabled)
                                                end
                                                result2.Enabled = false
                                                local handler
                                                if result2:IsA("ParticleEmitter") or result2:IsA("Trail") then
                                                    handler = function()
                                                        local result = result2
                                                        result:Clear()
                                                    end
                                                    pcall(handler)
                                                end
                                                table.insert(result.hiddenEffects, result2)
                                            end
                                        else
                                            table.insert(result.hiddenVisuals, result2)
                                            result2.LocalTransparencyModifier = 1
                                        end
                                    end
                                    local connection = character.GetDescendants
                                    local descendantAdded
                                    handler, connection, descendantAdded = ipairs(connection(character))
                                    handler, connection, descendantAdded = resolveIterator(handler, connection, descendantAdded)
                                    for key2, item2 in handler, connection, descendantAdded do
                                        idle(item2)
                                    end
                                    descendantAdded = character.DescendantAdded
                                    local value4 = idle
                                    connection = descendantAdded:Connect(function(value)
                                        if result.model and result.realChar == character then
                                            value4(value)
                                        end
                                    end)
                                    result.descConn = connection
                                    descendantAdded = runService
                                    descendantAdded:BindToRenderStep("AerisVisualRigSync", Enum.RenderPriority.Last.Value, function()
                                        local result2 = not result.model or not result.model.Parent or not result.realChar or not result.realChar.Parent or not child.Parent
                                        local hiddenVisuals
                                        if result2 then
                                            hiddenVisuals = result
                                            hiddenVisuals:Destroy()
                                        else
                                            result.root.CFrame = child.CFrame
                                            hiddenVisuals = result.hiddenVisuals
                                            local result3
                                            result2, hiddenVisuals, result3 = ipairs(hiddenVisuals)
                                            result2, hiddenVisuals, result3 = resolveIterator(result2, hiddenVisuals, result3)
                                            for key, item in result2, hiddenVisuals, result3 do
                                                if item.Parent then
                                                    item.LocalTransparencyModifier = 1
                                                end
                                            end
                                        end
                                    end)
                                    result.bound = true
                                    return result
                                end
                            end
                        end
                    end
                    return nil
                end
            end)(result38)
            local characterRemoving = player.CharacterRemoving
            characterRemoving.Connect(characterRemoving, ((function(value, value2)
                return function()
                    value()
                    local result = value2
                    result:Destroy()
                end
            end)(handler23, result41)))
            characterRemoving = {}
            result41 = characterRemoving
            characterRemoving.Korblox = function(value)
                local child = not value
                if not child then
                    child = value:FindFirstChild("Right Leg")
                    local children = not child
                    if not children then
                        children = not child:FindFirstChild("KorbloxMesh")
                        if children then
                            local result, result2
                            children, result, result2 = child:GetChildren()
                            children, result, result2 = resolveIterator(children, result, result2)
                            for key, item in children, result, result2 do
                                if item:IsA("SpecialMesh") then
                                    item:Destroy()
                                end
                            end
                            children = Instance.new("SpecialMesh")
                            children.Name = "KorbloxMesh"
                            children.MeshId = "rbxassetid://902942096"
                            children.TextureId = "rbxassetid://902843398"
                            children.Offset = Vector3.new(0, 0.7, 0)
                            children.Parent = child
                        end
                    end
                end
            end
            result41.Restore_Leg = function(value)
                local child = not value
                if not child then
                    child = value:FindFirstChild("Right Leg")
                    local children = not child
                    if not children then
                        local result, result2
                        children, result, result2 = child:GetChildren()
                        children, result, result2 = resolveIterator(children, result, result2)
                        for key, item in children, result, result2 do
                            if item:IsA("SpecialMesh") then
                                item:Destroy()
                            end
                        end
                    end
                end
            end
            result41.Headless = function(value)
                local child = not value
                if not child then
                    child = value:FindFirstChild("Head")
                    local children = not child
                    if not children then
                        child.Transparency = 1
                        local result, result2
                        children, result, result2 = child:GetChildren()
                        children, result, result2 = resolveIterator(children, result, result2)
                        for key, item in children, result, result2 do
                            if not item:IsA("Decal") and item.Name ~= "face" then
                                if (item:IsA("SpecialMesh") or item:IsA("DataModelMesh")) and not item:GetAttribute("OriginalScale") then
                                    item:SetAttribute("OriginalScale", item.Scale)
                                    item.Scale = Vector3.new(0, 0, 0)
                                end
                            else
                                item.Transparency = 1
                            end
                        end
                    end
                end
            end
            result41.Restore_Head = function(value)
                local child = not value
                if not child then
                    child = value:FindFirstChild("Head")
                    local children = not child
                    if not children then
                        child.Transparency = 0
                        local result, result2
                        children, result, result2 = child:GetChildren()
                        children, result, result2 = resolveIterator(children, result, result2)
                        local attribute
                        for key, item in children, result, result2 do
                            attribute = item:IsA("Decal") or item.Name == "face"
                            if attribute then
                                item.Transparency = 0
                            else
                                attribute = item:IsA("SpecialMesh") or item:IsA("DataModelMesh")
                                if attribute then
                                    attribute = item:GetAttribute("OriginalScale")
                                    if attribute then
                                        item.Scale = attribute
                                        item:SetAttribute("OriginalScale", nil)
                                    end
                                end
                            end
                        end
                    end
                end
            end
            characterAdded = player.CharacterAdded
            characterAdded:Connect(((function(value)
                return function(value2)
                    task.wait(0.5)
                    if result6.__properties.__headless_enabled then
                        value.Headless(value2)
                    end
                    if result6.__properties.__korblox_enabled then
                        value.Korblox(value2)
                    end
                end
            end)(result41)))
            characterRemoving = nil
            characterAdded = function()
                if characterRemoving then
                    local gui = characterRemoving.gui
                    gui:Destroy()
                end
                local aerisMobileUIButton = Instance.new("ScreenGui")
                aerisMobileUIButton.Name = "AerisMobileUIButton"
                aerisMobileUIButton.ResetOnSpawn = false
                aerisMobileUIButton.IgnoreGuiInset = true
                aerisMobileUIButton.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                aerisMobileUIButton.DisplayOrder = 9999
                local textButton = Instance.new("TextButton")
                textButton.Size = UDim2.new(0, 55, 0, 55)
                textButton.Position = UDim2.new(0.95, -27, 0.05, 0)
                textButton.BackgroundColor3 = Color3.fromRGB(45, 20, 75)
                textButton.BackgroundTransparency = 0.3
                textButton.AnchorPoint = Vector2.new(0.5, 0.5)
                textButton.Draggable = true
                textButton.AutoButtonColor = true
                textButton.ZIndex = 10000
                Instance.new("UICorner", textButton).CornerRadius = UDim.new(1, 0)
                applyShimmerStroke(textButton, 2)
                local textLabel = Instance.new("TextLabel")
                textLabel.Size = UDim2.new(1, 0, 1, 0)
                textLabel.BackgroundTransparency = 1
                textLabel.Text = "UI"
                textLabel.Font = Enum.Font.GothamBold
                textLabel.TextSize = 24
                textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                textLabel.ZIndex = 10001
                textLabel.Parent = textButton
                local mouseButton1Click = textButton.MouseButton1Click
                mouseButton1Click:Connect(function()
                    local result = createWindow
                    result:Minimize(not createWindow.Minimized)
                end)
                textButton.Parent = aerisMobileUIButton
                aerisMobileUIButton.Parent = coreGui
                characterRemoving = {gui = aerisMobileUIButton, button = textButton}
                return characterRemoving
            end
            handler24 = function(text, value)
                local screenGui = Instance.new("ScreenGui")
                screenGui.Name = "Aeris_" .. text .. "_Mobile"
                screenGui.ResetOnSpawn = false
                screenGui.IgnoreGuiInset = true
                screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                local textButton = Instance.new("TextButton")
                textButton.Size = UDim2.new(0, 140, 0, 50)
                textButton.Position = UDim2.new(0.5, -70, value, 0)
                textButton.BackgroundTransparency = 1
                textButton.AnchorPoint = Vector2.new(0.5, 0)
                textButton.Draggable = true
                textButton.AutoButtonColor = false
                textButton.ZIndex = 2
                local frame = Instance.new("Frame")
                frame.Size = UDim2.new(1, 0, 1, 0)
                frame.BackgroundColor3 = Color3.fromRGB(45, 22, 75)
                frame.BackgroundTransparency = 0.25
                frame.Parent = textButton
                Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
                applyShimmerStroke(frame, 1.5)
                local textLabel = Instance.new("TextLabel")
                textLabel.Size = UDim2.new(1, 0, 1, 0)
                textLabel.BackgroundTransparency = 1
                textLabel.Text = text
                textLabel.Font = Enum.Font.GothamBold
                textLabel.TextSize = 16
                textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                textLabel.ZIndex = 3
                textLabel.Parent = textButton
                textButton.Parent = screenGui
                screenGui.Parent = coreGui
                return {gui = screenGui, button = textButton, text = textLabel, bg = frame}
            end
            handler25 = function(value)
                local gui = value
                if value then
                    gui = value.gui
                end
                if gui then
                    local gui2 = value.gui
                    gui2:Destroy()
                end
            end
            handler26 = function(value)
                local result = {}
                local result2 = builtinType(value)
                if result2 == "table" then
                    local result3, result4
                    result3, result2, result4 = pairs(value)
                    result3, result2, result4 = resolveIterator(result3, result2, result4)
                    for key, item in result3, result2, result4 do
                        if item ~= nil and item ~= "" then
                            result[tostring(key)] = tostring(item)
                        end
                    end
                end
                return result
            end
            handler27 = function(value)
                local result = {}
                local result2 = builtinType(value)
                if result2 == "table" then
                    local result3, result4
                    result3, result2, result4 = pairs(value)
                    result3, result2, result4 = resolveIterator(result3, result2, result4)
                    local result5, result6, result7
                    for key, item in result3, result2, result4 do
                        result5 = item
                        result6 = builtinTonumber(key)
                        result7 = result6
                        if result6 then
                            result7 = builtinType(item) == "string"
                        end
                        if result7 then
                            result7 = result5 ~= ""
                        end
                        if result7 then
                            result[result6] = result5
                        end
                    end
                end
                return result
            end
            lookupGlobal("getgenv")().skinChanger = false
            lookupGlobal("getgenv")().skinChangerEnabled = false
            lookupGlobal("getgenv")().swordModel = ""
            lookupGlobal("getgenv")().swordAnimations = ""
            lookupGlobal("getgenv")().swordFX = ""
            lookupGlobal("getgenv")().slashName = "SlashEffect"
            lookupGlobal("getgenv")().explosionFX = ""
            lookupGlobal("getgenv")().explosionChanger = false
            lookupGlobal("getgenv")()._aerisCustomEmoteWheel = {}
            task.spawn(((function(value, value2)
                return function()
                    local replicatedStorage = game:GetService("ReplicatedStorage")
                    local result = replicatedStorage:FindFirstChild("Shared") or replicatedStorage:WaitForChild("Shared", 15)
                    local result2 = result
                    if result then
                        result2 = result:FindFirstChild("ReplicatedInstances") or result:WaitForChild("ReplicatedInstances", 15)
                    end
                    local result3 = result2
                    if result2 then
                        result3 = result2:FindFirstChild("Swords") or result2:WaitForChild("Swords", 15)
                    end
                    local result4 = result3
                    if result3 then
                        result4 = safeRequire(result3)
                    end
                    if builtinType(result4) ~= "table" then
                        result4 = nil
                    end
                    local result5 = nil
                    local function handler()
                        local child = result5
                        if child then
                            return result5
                        end
                        local replicatedStorage2 = replicatedStorage
                        child = replicatedStorage2:FindFirstChild("Remotes")
                        local child2 = child
                        if child then
                            child2 = child:FindFirstChild("FireSwordInfo")
                        end
                        local success = not child2
                        if not success then
                            local result = lookupGlobal("getconnections")
                            local onClientEvent = child2.OnClientEvent
                            success, result = pcall(result, onClientEvent)
                            onClientEvent = success
                            if success then
                                onClientEvent = result
                            end
                            if onClientEvent then
                                local result2, result3
                                onClientEvent, result3, result2 = ipairs(result)
                                onClientEvent, result3, result2 = resolveIterator(onClientEvent, result3, result2)
                                local matched = false
                                local success2, result4, functionValue, result6
                                for key, item in onClientEvent, result3, result2 do
                                    success2 = item.Function and lookupGlobal("islclosure") and lookupGlobal("islclosure")(item.Function)
                                    if success2 then
                                        result4 = lookupGlobal("getupvalues")
                                        functionValue = item.Function
                                        success2, result4 = pcall(result4, functionValue)
                                        functionValue = success2
                                        if success2 then
                                            functionValue = #result4 == 1
                                        end
                                        if functionValue then
                                            result6 = result4[1]
                                            functionValue = builtinType(result6) == "table"
                                        end
                                        if functionValue then
                                            matched = true
                                            break
                                        end
                                    end
                                end
                                if matched then
                                    result5 = result4[1]
                                    return result5
                                end
                            end
                        end
                        return nil
                    end
                    task.spawn(function()
                        local result = 0
                        local result2
                        while true do
                            if result5 or not (result < 240) then
                                result2 = 23
                                break
                            end
                            handler()
                            if result5 then
                                result2 = 13
                                break
                            end
                            result = result + 1
                            task.wait(0.25)
                        end
                        if result2 == 13 then
                        end
                    end)
                    local function handler2(value)
                        local result = value
                        local function handler()
                            local result2 = result4 and result4.GetSword
                            if result2 then
                                local result3 = result4
                                result2 = result3:GetSword(result)
                            end
                            return result2
                        end
                        local success, result2 = pcall(handler)
                        local slashName = success
                        if success then
                            slashName = builtinType(result2) == "table"
                        end
                        if slashName then
                            slashName = result2.SlashName
                        end
                        if not slashName then
                            slashName = "SlashEffect"
                        end
                        return slashName
                    end
                    local function handler3()
                        local result = lookupGlobal("getgenv")().swordFX ~= "" and lookupGlobal("getgenv")().swordFX or lookupGlobal("getgenv")().swordModel
                        if result == "" then
                            lookupGlobal("getgenv")().slashName = "SlashEffect"
                        else
                            lookupGlobal("getgenv")().slashName = handler2(result)
                        end
                    end
                    handler3()
                    local function handler4(item, value)
                        if not item:GetAttribute("AerisRealSword") and item:GetAttribute("AerisEquippedSword") == value then
                            return true
                        end
                        return false
                    end
                    local function handler5(character, swordModel)
                        local result = not character or not swordModel or swordModel == ""
                        if not result then
                            local getChildren = character.GetChildren
                            local result2
                            result, getChildren, result2 = pairs(getChildren(character))
                            result, getChildren, result2 = resolveIterator(result, getChildren, result2)
                            local matched = false
                            for key, item in result, getChildren, result2 do
                                if item:IsA("Model") and handler4(item, swordModel) then
                                    matched = true
                                    break
                                end
                            end
                            if matched then
                                return true
                            end
                        end
                        return false
                    end
                    local function handler6(item)
                        if item and item:IsA("Model") then
                            item:SetAttribute("AerisRealSword", true)
                            local getDescendants = item.GetDescendants
                            local result, result2
                            result, getDescendants, result2 = ipairs(getDescendants(item))
                            result, getDescendants, result2 = resolveIterator(result, getDescendants, result2)
                            local result3, handler
                            for key, item2 in result, getDescendants, result2 do
                                result3 = item2
                                if not item2:IsA("BasePart") and not item2:IsA("Decal") and not item2:IsA("Texture") then
                                    if item2:IsA("ParticleEmitter") or item2:IsA("Trail") or item2:IsA("Beam") or item2:IsA("Light") then
                                        if item2:GetAttribute("AerisOrigEnabled") == nil then
                                            item2:SetAttribute("AerisOrigEnabled", item2.Enabled)
                                        end
                                        result3.Enabled = false
                                        if result3:IsA("ParticleEmitter") or result3:IsA("Trail") then
                                            local value = result3
                                            handler = function()
                                                local result = value
                                                result:Clear()
                                            end
                                            pcall(handler)
                                        end
                                    end
                                else
                                    item2.LocalTransparencyModifier = 1
                                end
                            end
                        end
                    end
                    local function handler7(value)
                        if value then
                            local getChildren = value.GetChildren
                            local result, result2
                            result2, getChildren, result = ipairs(getChildren(value))
                            result2, getChildren, result = resolveIterator(result2, getChildren, result)
                            local child, result3, attribute, attribute2, result4
                            for key, item in result2, getChildren, result do
                                result4 = item
                                attribute = item:IsA("Model")
                                if attribute then
                                    attribute = item:GetAttribute("AerisEquippedSword")
                                    if attribute then
                                        item:Destroy()
                                    else
                                        attribute = item:GetAttribute("AerisRealSword")
                                        if attribute then
                                            child = item.GetDescendants
                                            attribute, child, result3 = ipairs(child(item))
                                            attribute, child, result3 = resolveIterator(attribute, child, result3)
                                            for key2, item2 in attribute, child, result3 do
                                                attribute2 = item2:IsA("BasePart") or item2:IsA("Decal") or item2:IsA("Texture")
                                                if attribute2 then
                                                    item2.LocalTransparencyModifier = 0
                                                else
                                                    attribute2 = item2:IsA("ParticleEmitter") or item2:IsA("Trail") or item2:IsA("Beam") or item2:IsA("Light")
                                                    if attribute2 then
                                                        attribute2 = item2:GetAttribute("AerisOrigEnabled")
                                                        if attribute2 ~= nil then
                                                            item2.Enabled = attribute2
                                                            item2:SetAttribute("AerisOrigEnabled", nil)
                                                        end
                                                    end
                                                end
                                            end
                                            result4:SetAttribute("AerisRealSword", nil)
                                        end
                                    end
                                end
                            end
                            local result5 = {
                                [1] = "Right Arm",
                                [2] = "Left Arm",
                                [3] = "Torso",
                                [4] = "RightHand",
                                [5] = "LeftHand",
                                [6] = "UpperTorso",
                            }
                            getChildren, result, result5 = ipairs(result5)
                            getChildren, result, result5 = resolveIterator(getChildren, result, result5)
                            local result6, result7, getChildren2
                            for key3, item3 in getChildren, result, result5 do
                                child = value:FindFirstChild(item3)
                                if child then
                                    getChildren2 = child.GetChildren
                                    result3, getChildren2, result6 = ipairs(getChildren2(child))
                                    result3, getChildren2, result6 = resolveIterator(result3, getChildren2, result6)
                                    for key4, item4 in result3, getChildren2, result6 do
                                        result7 = item4
                                        if (not item4:IsA("Model") or not item4:GetAttribute("AerisEquippedSword")) and (not item4:IsA("Motor6D") or not item4:GetAttribute("AerisFakeSwordMotor")) then
                                            continue
                                        end
                                        result7:Destroy()
                                    end
                                end
                            end
                        end
                    end
                    lookupGlobal("getgenv")().restoreRealSword = function()
                        value()
                        local result = handler7
                        local character = player.Character
                        pcall(result, character)
                    end
                    local result6 = false
                    local function handler8(value)
                        local character = result6
                        if not character then
                            character = not lookupGlobal("getgenv")().skinChanger
                            if not character then
                                character = not player.Character
                            end
                            if not character then
                                character = lookupGlobal("getgenv")().swordModel == ""
                            end
                            if not character then
                                character = player.Character
                                local swordModel = lookupGlobal("getgenv")().swordModel
                                if value or not handler5(character, swordModel) then
                                    result6 = true
                                    local attribute = not lookupGlobal("getgenv")()._aerisOriginalSword
                                    if not attribute then
                                        attribute = lookupGlobal("getgenv")()._aerisOriginalSword == ""
                                    end
                                    local handler2
                                    if attribute then
                                        handler2 = player
                                        attribute = handler2:GetAttribute("CurrentlyEquippedSword")
                                        if not attribute then
                                            attribute = character:GetAttribute("CurrentlyEquippedSword")
                                        end
                                        handler2 = builtinType(attribute) == "string"
                                        if handler2 then
                                            handler2 = attribute ~= ""
                                        end
                                        if handler2 then
                                            lookupGlobal("getgenv")()._aerisOriginalSword = attribute
                                        end
                                    end
                                    handler2 = function()
                                        local result = result4
                                        if result then
                                            local result2 = {[1] = "EquipSwordTo", [2] = "ForceEquipSwordTo", [3] = "GetOrForceEquipSwordTo"}
                                            local result3
                                            result, result3, result2 = ipairs(result2)
                                            result, result3, result2 = resolveIterator(result, result3, result2)
                                            local result5, result6, result7, result8, result9
                                            for key, item in result, result3, result2 do
                                                result7 = result4
                                                result6 = builtinRawget(result7, item)
                                                result8 = builtinType(result6)
                                                if result8 == "function" then
                                                    result7 = lookupGlobal("getupvalues")(result6)
                                                    result9 = #result7
                                                    result8 = 0
                                                    result9 = tonumber(result9)
                                                    for index = result8 + 1, result9 do
                                                        result5 = result7[index]
                                                        if builtinType(result5) == "boolean" then
                                                            lookupGlobal("setupvalue")(result6, index, false)
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                    pcall(handler2)
                                    handler2 = function()
                                        local result = character
                                        local getChildren = result.GetChildren
                                        local result2, result3, result4 = pairs(getChildren(result))
                                        result2, result3, result4 = resolveIterator(result2, result3, result4)
                                        for key, item in result2, result3, result4 do
                                            if item:IsA("Model") then
                                                if item:GetAttribute("AerisEquippedSword") then
                                                    item:Destroy()
                                                else
                                                    handler6(item)
                                                end
                                            end
                                        end
                                        local result5 = {
                                            [1] = "Right Arm",
                                            [2] = "Left Arm",
                                            [3] = "Torso",
                                            [4] = "RightHand",
                                            [5] = "LeftHand",
                                            [6] = "UpperTorso",
                                        }
                                        local result6, result7, result8 = ipairs(result5)
                                        result6, result7, result8 = resolveIterator(result6, result7, result8)
                                        local getChildren2, result9, result10, child, result11
                                        for key2, item2 in result6, result7, result8 do
                                            result11 = character
                                            child = result11:FindFirstChild(item2)
                                            if child then
                                                getChildren2 = child.GetChildren
                                                result11, getChildren2, result9 = ipairs(getChildren2(child))
                                                result11, getChildren2, result9 = resolveIterator(result11, getChildren2, result9)
                                                for key3, item3 in result11, getChildren2, result9 do
                                                    result10 = item3
                                                    if item3:IsA("Model") then
                                                        if not item3:GetAttribute("AerisEquippedSword") then
                                                            handler6(item3)
                                                            continue
                                                        end
                                                    else
                                                        if not item3:IsA("Motor6D") or not item3:GetAttribute("AerisFakeSwordMotor") then
                                                            continue
                                                        end
                                                    end
                                                    result10:Destroy()
                                                end
                                            end
                                        end
                                    end
                                    pcall(handler2)
                                    attribute = {}
                                    handler2 = {}
                                    local getChildren = character.GetChildren
                                    local result, handler3
                                    result, getChildren, handler3 = ipairs(getChildren(character))
                                    if type(result) == "table" then
                                        local result2 = getmetatable(result)
                                        local result3 = type(result2) == "table" and rawget(result2, "__iter")
                                        if type(result3) == "function" then
                                            result, getChildren, handler3 = result3(result)
                                        else
                                            result, getChildren, handler3 = next, result, nil
                                        end
                                    end
                                    local result5, result7
                                    while true do
                                        result5, result7 = result(getChildren, handler3)
                                        if result5 ~= nil then
                                            handler3 = result5
                                            if result7:IsA("Model") then
                                                attribute[result7] = true
                                            end
                                        else
                                            break
                                        end
                                    end
                                    handler3 = {
                                        [1] = "Right Arm",
                                        [2] = "Left Arm",
                                        [3] = "Torso",
                                        [4] = "RightHand",
                                        [5] = "LeftHand",
                                        [6] = "UpperTorso",
                                    }
                                    result, getChildren, handler3 = ipairs(handler3)
                                    if type(result) == "table" then
                                        local result8 = getmetatable(result)
                                        local result9 = type(result8) == "table" and rawget(result8, "__iter")
                                        if type(result9) == "function" then
                                            result, getChildren, handler3 = result9(result)
                                        else
                                            result, getChildren, handler3 = next, result, nil
                                        end
                                    end
                                    local child, result10, result11, result12, getChildren2, result13, result14, result15
                                    while true do
                                        result10, result11 = result(getChildren, handler3)
                                        if result10 ~= nil then
                                            handler3 = result10
                                            child = character:FindFirstChild(result11)
                                            if child then
                                                getChildren2 = child.GetChildren
                                                result12, getChildren2, result13 = ipairs(getChildren2(child))
                                                result12, getChildren2, result13 = resolveIterator(result12, getChildren2, result13)
                                                for key, item in result12, getChildren2, result13 do
                                                    result14 = item
                                                    result15 = item:IsA("Model")
                                                    if result15 then
                                                        result15 = attribute
                                                    else
                                                        result15 = item:IsA("Motor6D")
                                                        if result15 then
                                                            result15 = handler2
                                                        else
                                                            continue
                                                        end
                                                    end
                                                    result15[result14] = true
                                                end
                                            end
                                        else
                                            break
                                        end
                                    end
                                    getChildren = function()
                                        local result = character
                                        result:SetAttribute("_generationCtx_Swords", nil)
                                    end
                                    pcall(getChildren)
                                    result = handler()
                                    if result then
                                        handler3 = function()
                                            local result2
                                            if result.SetSword then
                                                result2 = result
                                                result2:SetSword(lookupGlobal("getgenv")().swordAnimations ~= "" and lookupGlobal("getgenv")().swordAnimations or swordModel)
                                            end
                                            if result.currentSword ~= nil then
                                                result.currentSword = swordModel
                                            end
                                            if result.SwordFX ~= nil then
                                                result.SwordFX = swordModel
                                            end
                                        end
                                        pcall(handler3)
                                    end
                                    getChildren = result4
                                    if getChildren then
                                        getChildren = false
                                        local handler4
                                        if result4.ForceEquipSwordTo then
                                            handler4 = function()
                                                local result = result4
                                                result:ForceEquipSwordTo(character, swordModel)
                                            end
                                            getChildren = pcall(handler4)
                                        end
                                        if not getChildren and result4.EquipSwordTo then
                                            handler4 = function()
                                                local result = result4
                                                result:EquipSwordTo(character, swordModel)
                                            end
                                            pcall(handler4)
                                        end
                                    end
                                    handler3 = function()
                                        local result = character
                                        local getChildren = result.GetChildren
                                        local result2, result3, result4 = pairs(getChildren(result))
                                        result2, result3, result4 = resolveIterator(result2, result3, result4)
                                        local child, result5, result6
                                        for key, item in result2, result3, result4 do
                                            result6 = item:IsA("Model") and not attribute[item] and not item:GetAttribute("AerisRealSword")
                                            if result6 then
                                                item:SetAttribute("AerisEquippedSword", swordModel)
                                                result6 = not lookupGlobal("getgenv")()._aerisIsEmoting
                                                if result6 then
                                                    child = item.GetDescendants
                                                    result6, child, result5 = ipairs(child(item))
                                                    result6, child, result5 = resolveIterator(result6, child, result5)
                                                    for key2, item2 in result6, child, result5 do
                                                        if item2:IsA("BasePart") or item2:IsA("Decal") or item2:IsA("Texture") then
                                                            item2.LocalTransparencyModifier = 0
                                                        end
                                                    end
                                                end
                                            else
                                                if item:IsA("Model") and not item:GetAttribute("AerisEquippedSword") then
                                                    handler6(item)
                                                end
                                            end
                                        end
                                        local result7 = {
                                            [1] = "Right Arm",
                                            [2] = "Left Arm",
                                            [3] = "Torso",
                                            [4] = "RightHand",
                                            [5] = "LeftHand",
                                            [6] = "UpperTorso",
                                        }
                                        local result8, result9, result10 = ipairs(result7)
                                        result8, result9, result10 = resolveIterator(result8, result9, result10)
                                        local result11, getChildren2, result12, getDescendants, result13
                                        for key3, item3 in result8, result9, result10 do
                                            result5 = character
                                            child = result5:FindFirstChild(item3)
                                            if child then
                                                getChildren2 = child.GetChildren
                                                result5, getChildren2, result11 = ipairs(getChildren2(child))
                                                result5, getChildren2, result11 = resolveIterator(result5, getChildren2, result11)
                                                for key4, item4 in result5, getChildren2, result11 do
                                                    result12 = item4:IsA("Model") and not attribute[item4] and not item4:GetAttribute("AerisRealSword")
                                                    if result12 then
                                                        item4:SetAttribute("AerisEquippedSword", swordModel)
                                                        result12 = not lookupGlobal("getgenv")()._aerisIsEmoting
                                                        if result12 then
                                                            getDescendants = item4.GetDescendants
                                                            result12, getDescendants, result13 = ipairs(getDescendants(item4))
                                                            result12, getDescendants, result13 = resolveIterator(result12, getDescendants, result13)
                                                            for key5, item5 in result12, getDescendants, result13 do
                                                                if item5:IsA("BasePart") or item5:IsA("Decal") or item5:IsA("Texture") then
                                                                    item5.LocalTransparencyModifier = 0
                                                                end
                                                            end
                                                        end
                                                    else
                                                        if item4:IsA("Motor6D") and not handler2[item4] then
                                                            item4:SetAttribute("AerisFakeSwordMotor", true)
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                    pcall(handler3)
                                    task.defer(function()
                                        if lookupGlobal("getgenv")().skinChanger and lookupGlobal("getgenv")().swordModel == swordModel and player.Character == character then
                                            value2(character, swordModel)
                                        end
                                    end)
                                    result6 = false
                                end
                            end
                        end
                    end
                    local result7 = {}
                    task.spawn(function()
                        local result = {
                            [1] = "ParrySuccessAll",
                            [2] = "ParryAttempt",
                            [3] = "ParrySuccess",
                            [4] = "PlaySound",
                            [5] = "PlayVisuals",
                        }
                        local result2, success, result3, onClientEvent, result4, result5, result6, functionValue, handler, onClientEvent2, result8, result9, child, result10
                        while true do
                            result10 = task.wait(1)
                            if result10 then
                                result10, result8, result9 = ipairs(result)
                                result10, result8, result9 = resolveIterator(result10, result8, result9)
                                for key, item in result10, result8, result9 do
                                    success = replicatedStorage.Remotes
                                    child = success:FindFirstChild(item)
                                    success = child
                                    if child then
                                        success = child:IsA("RemoteEvent")
                                    end
                                    if success then
                                        result3 = lookupGlobal("getconnections")
                                        onClientEvent = child.OnClientEvent
                                        success, result3 = pcall(result3, onClientEvent)
                                        onClientEvent = success
                                        if success then
                                            onClientEvent = builtinType(result3) == "table"
                                        end
                                        if onClientEvent then
                                            onClientEvent, result4, result5 = ipairs(result3)
                                            onClientEvent, result4, result5 = resolveIterator(onClientEvent, result4, result5)
                                            for key2, item2 in onClientEvent, result4, result5 do
                                                result6 = item2
                                                functionValue = item2.Function
                                                result2 = functionValue
                                                if functionValue then
                                                    result2 = not result7[functionValue]
                                                end
                                                if result2 then
                                                    result7[functionValue] = true
                                                    result6:Disable()
                                                    local value = functionValue
                                                    handler = function(...)
                                                        local result = {...}
                                                        local result2 = result
                                                        local result3 = false
                                                        local result4, result5, result6 = ipairs(result)
                                                        result4, result5, result6 = resolveIterator(result4, result5, result6)
                                                        local matched = false
                                                        for key, item in result4, result5, result6 do
                                                            if tostring(item) == player.Name or typeof(item) == "Instance" and (item == player.Character or item == player) then
                                                                matched = true
                                                                break
                                                            end
                                                        end
                                                        if matched then
                                                            result3 = true
                                                        end
                                                        local skinChanger = result3
                                                        if result3 then
                                                            skinChanger = lookupGlobal("getgenv")().skinChanger
                                                        end
                                                        local result7, result8, result9
                                                        if skinChanger then
                                                            skinChanger = lookupGlobal("getgenv")().swordFX ~= "" and lookupGlobal("getgenv")().swordFX or lookupGlobal("getgenv")().swordModel
                                                            handler3()
                                                            result5 = false
                                                            result6 = false
                                                            local result10
                                                            result7, result8, result10 = ipairs(result2)
                                                            result7, result8, result10 = resolveIterator(result7, result8, result10)
                                                            local result11, result12, handler, player2
                                                            for key2, item2 in result7, result8, result10 do
                                                                result11 = key2
                                                                result9 = item2
                                                                if builtinType(item2) == "string" then
                                                                    if skinChanger == "" or result6 or not item2:match("Slash") and item2 ~= "Default" and not item2:match("Effect") then
                                                                        if skinChanger ~= "" and not result5 then
                                                                            local result13 = false
                                                                            local value2 = item2
                                                                            handler = function()
                                                                                local swords = replicatedStorage.Shared.ReplicatedInstances.Swords
                                                                                if swords:FindFirstChild(value2) then
                                                                                    result13 = true
                                                                                end
                                                                            end
                                                                            pcall(handler)
                                                                            result12 = result13
                                                                            if not result13 then
                                                                                player2 = player
                                                                                result12 = item2 == player2:GetAttribute("CurrentlyEquippedSword")
                                                                            end
                                                                            if not result12 then
                                                                                result12 = result9 == lookupGlobal("getgenv")()._aerisOriginalSword
                                                                            end
                                                                            if result12 then
                                                                                result2[result11] = skinChanger
                                                                                result5 = true
                                                                            end
                                                                        end
                                                                    else
                                                                        result2[key2] = lookupGlobal("getgenv")().slashName
                                                                        result6 = true
                                                                    end
                                                                end
                                                            end
                                                            result7 = skinChanger ~= "" and not result6
                                                            if result7 then
                                                                result10 = result2[1]
                                                                result7 = builtinType(result10) == "string"
                                                            end
                                                            if result7 then
                                                                result2[1] = lookupGlobal("getgenv")().slashName
                                                            end
                                                            result7 = skinChanger ~= "" and not result5
                                                            if result7 then
                                                                result10 = result2[3]
                                                                result7 = builtinType(result10) == "string"
                                                            end
                                                            if result7 then
                                                                result2[3] = skinChanger
                                                            end
                                                        end
                                                        local result14 = lookupGlobal("getthreadidentity") and lookupGlobal("getthreadidentity")()
                                                        if lookupGlobal("setthreadidentity") then
                                                            result6 = lookupGlobal("setthreadidentity")
                                                            pcall(result6, 2)
                                                        end
                                                        local result15 = value
                                                        pcall(result15, unpack(result2))
                                                        local result16 = result14
                                                        if result14 then
                                                            result16 = lookupGlobal("setthreadidentity")
                                                        end
                                                        if result16 then
                                                            result15 = lookupGlobal("setthreadidentity")
                                                            pcall(result15, result14)
                                                        end
                                                    end
                                                    result7[handler] = true
                                                    onClientEvent2 = child.OnClientEvent
                                                    onClientEvent2:Connect(handler)
                                                end
                                            end
                                        end
                                    end
                                end
                            else
                                break
                            end
                        end
                    end)
                    lookupGlobal("getgenv")().updateSword = function()
                        handler3()
                        handler8(true)
                    end
                    local result8 = 0
                    local result9 = "AerisEquippedSword"
                    local heartbeat = runService.Heartbeat
                    heartbeat:Connect(function()
                        local result = tick() - result8
                        if not (result < 0.8) then
                            result8 = tick()
                            local character = lookupGlobal("getgenv")().skinChanger and lookupGlobal("getgenv")().swordModel ~= "" and not result6
                            if character then
                                character = player.Character
                                if character then
                                    local getChildren = character.GetChildren
                                    local result2
                                    result, getChildren, result2 = pairs(getChildren(character))
                                    result, getChildren, result2 = resolveIterator(result, getChildren, result2)
                                    for key, item in result, getChildren, result2 do
                                        if item:IsA("Model") and not handler4(item, lookupGlobal("getgenv")().swordModel) then
                                            if item:GetAttribute(result9) then
                                                item:Destroy()
                                            else
                                                handler6(item)
                                            end
                                        end
                                    end
                                    if not handler5(character, lookupGlobal("getgenv")().swordModel) then
                                        handler8(true)
                                    end
                                end
                            end
                        end
                    end)
                    local characterAdded = player.CharacterAdded
                    characterAdded:Connect(function()
                        lookupGlobal("getgenv")()._aerisOriginalSword = nil
                        value()
                        if lookupGlobal("getgenv")().skinChanger and lookupGlobal("getgenv")().swordModel ~= "" then
                            task.wait(1.5)
                            local function handler()
                                lookupGlobal("getgenv")().updateSword()
                            end
                            pcall(handler)
                        end
                    end)
                end
            end)(handler23, result39)))
            local result73 = nil
            local result74 = nil
            local result75 = nil
            local result76 = nil
            local result77 = nil
            local result78 = nil
            local result79 = nil
            local result80 = nil
            local result81 = nil
            local result82 = nil
            local physics = nil
            result42 = {}
            result43 = {}
            result44 = {}
            result45 = {}
            result46 = {}
            lookupGlobal("getgenv")()._aerisAllEmoteAnimIds = result45
            result47 = (function(value, value2, value3, value4, value5)
                return function()
                    if not result73 or not result81 then
                        local function handler()
                            local replicatedStorage2 = replicatedStorage
                            local child = replicatedStorage2:FindFirstChild("Controllers")
                            local child2 = child
                            if child then
                                child2 = child:FindFirstChild("UI")
                            end
                            local replicatedStorage3 = replicatedStorage
                            local child3 = replicatedStorage3:FindFirstChild("Shared")
                            local child4 = child3
                            if child3 then
                                child4 = child3:FindFirstChild("ReplicatedInstances")
                            end
                            local child5 = child2
                            if child2 then
                                child5 = child2:FindFirstChild("ShopControllerAPI")
                            end
                            local child6 = child2
                            if child2 then
                                child6 = child2:FindFirstChild("ShopController")
                            end
                            local child7 = child
                            if child then
                                child7 = child:FindFirstChild("VFXController")
                            end
                            local child8 = child
                            if child then
                                child8 = child:FindFirstChild("EmoteController")
                            end
                            local child9 = child
                            if child then
                                child9 = child:FindFirstChild("EmoteWheelController")
                            end
                            local child10 = child4
                            if child4 then
                                child10 = child4:FindFirstChild("EmoteAccessories")
                            end
                            local result = result73
                            if not result then
                                result = child5
                                if child5 then
                                    result = safeRequire(child5)
                                end
                            end
                            result73 = result
                            local result2 = result74
                            if not result2 then
                                result2 = child6
                                if child6 then
                                    result2 = safeRequire(child6)
                                end
                            end
                            result74 = result2
                            local result3 = result75
                            if not result3 then
                                result3 = child7
                                if child7 then
                                    result3 = safeRequire(child7)
                                end
                            end
                            result75 = result3
                            local result4 = result76
                            if not result4 then
                                result4 = child8
                                if child8 then
                                    result4 = safeRequire(child8)
                                end
                            end
                            result76 = result4
                            local result5 = result77
                            if not result5 then
                                result5 = child9
                                if child9 then
                                    result5 = safeRequire(child9)
                                end
                            end
                            result77 = result5
                            local result6 = result78
                            if not result6 then
                                result6 = child10
                                if child10 then
                                    result6 = safeRequire(child10)
                                end
                            end
                            result78 = result6
                            local result7 = result73
                            if builtinType(result7) ~= "table" then
                                result73 = nil
                            end
                            local result8 = result74
                            if builtinType(result8) ~= "table" then
                                result74 = nil
                            end
                            local result9 = result75
                            if builtinType(result9) ~= "table" then
                                result75 = nil
                            end
                            local result10 = result76
                            if builtinType(result10) ~= "table" then
                                result76 = nil
                            end
                            local result11 = result77
                            if builtinType(result11) ~= "table" then
                                result77 = nil
                            end
                            local getExplosionData = result78
                            if builtinType(getExplosionData) ~= "table" then
                                result78 = nil
                            end
                            local success = not result81 and result73
                            if success then
                                getExplosionData = result73.GetExplosionData
                                success = builtinType(getExplosionData) == "function"
                            end
                            local result12, success2
                            if success then
                                success2 = lookupGlobal("debug").getupvalues
                                getExplosionData = result73.GetExplosionData
                                success, success2 = pcall(success2, getExplosionData)
                                getExplosionData = success
                                if success then
                                    getExplosionData = builtinType(success2) == "table"
                                end
                                if getExplosionData then
                                    getExplosionData = result79
                                    if not getExplosionData then
                                        result12 = success2[2]
                                        getExplosionData = builtinType(result12) == "table" and success2[2] or nil
                                    end
                                    result79 = getExplosionData
                                    getExplosionData = result80
                                    if not getExplosionData then
                                        result12 = success2[4]
                                        getExplosionData = builtinType(result12) == "table" and success2[4] or nil
                                    end
                                    result80 = getExplosionData
                                    result12 = success2[7]
                                    result81 = builtinType(result12) == "table" and success2[7] or nil
                                end
                            end
                            local child11 = not result81 and child4
                            local emote
                            if child11 then
                                child11 = child4:FindFirstChild("ItemInfos")
                                if not child11 then
                                    child11 = child3
                                    if child3 then
                                        child11 = child3:FindFirstChild("ItemInfos")
                                    end
                                end
                                success2 = child11
                                if child11 then
                                    success2 = child11:IsA("ModuleScript")
                                end
                                if success2 then
                                    getExplosionData = safeRequire
                                    success2, getExplosionData = pcall(getExplosionData, child11)
                                    emote = success2
                                    if success2 then
                                        emote = builtinType(getExplosionData) == "table"
                                    end
                                    if emote then
                                        result81 = getExplosionData
                                    end
                                end
                            end
                            if result81 then
                                lookupGlobal("getgenv")()._aerisItemInfosMod = result81
                            end
                            local success3 = result76
                            if success3 then
                                getExplosionData = result76._playAnimation
                                success3 = builtinType(getExplosionData) == "function"
                            end
                            if success3 then
                                success2 = lookupGlobal("debug").getupvalues
                                getExplosionData = result76._playAnimation
                                success3, success2 = pcall(success2, getExplosionData)
                                getExplosionData = success3
                                if success3 then
                                    getExplosionData = builtinType(success2) == "table"
                                end
                                if getExplosionData then
                                    result12 = success2[1]
                                    result82 = builtinType(result12) == "table" and success2[1] or nil
                                end
                            end
                            local success4 = result82
                            if success4 then
                                getExplosionData = result82.SetupAccessories
                                success4 = builtinType(getExplosionData) == "function"
                            end
                            if success4 then
                                success2 = lookupGlobal("debug").getupvalues
                                getExplosionData = result82.SetupAccessories
                                success4, success2 = pcall(success2, getExplosionData)
                                getExplosionData = success4
                                if success4 then
                                    getExplosionData = builtinType(success2) == "table"
                                end
                                if getExplosionData then
                                    result12 = success2[1]
                                    getExplosionData = builtinType(result12) == "table"
                                end
                                if getExplosionData then
                                    physics = success2[1].Physics
                                end
                            end
                            local misc = replicatedStorage
                            local child12 = misc:FindFirstChild("Misc")
                            if child12 then
                                misc = replicatedStorage.Misc
                                child12 = misc:FindFirstChild("Emotes")
                            end
                            local result13, attribute, result14
                            if child12 then
                                getExplosionData = child12.GetChildren
                                misc, getExplosionData, emote = ipairs(getExplosionData(child12))
                                misc, getExplosionData, emote = resolveIterator(misc, getExplosionData, emote)
                                for key, item in misc, getExplosionData, emote do
                                    result13 = item
                                    attribute = item:IsA("Animation") and item.AnimationId ~= ""
                                    if attribute then
                                        value[item.AnimationId] = true
                                        value2[item.Name] = item
                                        attribute = item:GetAttribute("EmoteName")
                                        if builtinType(attribute) == "string" and attribute ~= "" then
                                            value2[attribute] = item
                                        end
                                        result14 = result13:GetAttribute("EmoteId") or result13:GetAttribute("Id")
                                        if builtinType(result14) == "string" and result14 ~= "" then
                                            value2[result14] = result13
                                        end
                                    end
                                end
                            end
                            local result15 = result81
                            if result15 then
                                emote = result81.Emote
                                result15 = builtinType(emote) == "table"
                            end
                            local result16
                            if result15 then
                                getExplosionData = result81.Emote
                                result15, getExplosionData, emote = pairs(getExplosionData)
                                result15, getExplosionData, emote = resolveIterator(result15, getExplosionData, emote)
                                for key2, item2 in result15, getExplosionData, emote do
                                    if builtinType(item2) == "table" then
                                        attribute = item2.DisplayName or key2
                                        value3[attribute] = key2
                                        value3[key2] = key2
                                        result16 = {
                                            Id = key2,
                                            DisplayName = attribute,
                                            Icon = item2.Icon or "rbxassetid://0",
                                            Rarity = item2.Rarity or "Common",
                                        }
                                        value4[key2] = result16
                                        table.insert(value5, result16)
                                    end
                                end
                                table.sort(value5, function(value, value2)
                                    return value.DisplayName < value2.DisplayName
                                end)
                            end
                        end
                        pcall(handler)
                    end
                end
            end)(result45, result46, result42, result43, result44)
            result48 = (function(value)
                return function(value2)
                    local result = value2
                    if builtinType(result) == "string" and result ~= "" then
                        lookupGlobal("getgenv")().explosionFX = result
                        lookupGlobal("getgenv")().explosionChanger = true
                        value()
                        local handler
                        if result80 and result80.Explosion and result80.Explosion.Set then
                            handler = function()
                                local explosion = result80.Explosion
                                explosion:Set(result)
                            end
                            pcall(handler)
                        end
                        handler = function()
                            local player2 = player
                            player2:SetAttribute("CurrentlyEquippedExplosion", result)
                        end
                        pcall(handler)
                        handler = function()
                            local player2 = player
                            player2:SetAttribute("EquippedExplosion", result)
                        end
                        pcall(handler)
                    end
                end
            end)(result47)
            result50 = {_objs = {}}
            result49 = result50
            result50.Add = function(value, value2, value3)
                local insert = table.insert
                local objs = value._objs
                insert(objs, {obj = value2, method = value3})
                return value2
            end
            result50.Clone = function(value, value2)
                local clone = value2:Clone()
                value:Add(clone)
                return clone
            end
            result50.Connect = function(value, value2, value3)
                local connection = value2:Connect(value3)
                value:Add(connection)
                return connection
            end
            result50.AttachToInstance = function(value, value2)
                return value2
            end
            result50.Clean = function(value)
                local result = #value._objs
                local result2 = tonumber(result) - -1
                local handler, result3
                for index = result2 + -1, 1, -1 do
                    result3 = value._objs[index]
                    value._objs[index] = nil
                    local obj, method = result3.obj, result3.method
                    handler = function()
                        local result = obj
                        local result2 = builtinType(result)
                        if result2 ~= "function" then
                            result = obj
                            result2 = typeof(result)
                            if result2 ~= "RBXScriptConnection" then
                                result = obj
                                result2 = builtinType(result)
                                if result2 ~= "thread" then
                                    result = obj
                                    result2 = typeof(result)
                                    if result2 ~= "Instance" then
                                        result = obj
                                        result2 = builtinType(result)
                                        if result2 == "table" then
                                            if not method or not obj[method] then
                                                if obj.Destroy then
                                                    result2 = obj
                                                    result2:Destroy()
                                                else
                                                    if obj.Clean then
                                                        result2 = obj
                                                        result2:Clean()
                                                    else
                                                        if obj.Disconnect then
                                                            result2 = obj
                                                            result2:Disconnect()
                                                        end
                                                    end
                                                end
                                            else
                                                obj[method](obj)
                                            end
                                        end
                                    else
                                        if not method or not obj[method] then
                                            result2 = obj
                                            result2:Destroy()
                                        else
                                            obj[method](obj)
                                        end
                                    end
                                else
                                    task.cancel(obj)
                                end
                            else
                                result2 = obj
                                result2:Disconnect()
                            end
                        else
                            obj()
                        end
                    end
                    pcall(handler)
                end
            end
            result50 = "_aerisIsEmoting"
            result51 = "AerisEquippedSword"
            result52 = (function(value, value2, value3, value4)
                return function()
                    lookupGlobal("getgenv")()[value] = false
                    local function handler()
                        local result = value2
                        result:Clean()
                    end
                    pcall(handler)
                    local function handler2()
                        local animationTracks
                        if result76 and result76._currentTrack then
                            animationTracks = function()
                                local currentTrack = result76._currentTrack
                                currentTrack:AdjustSpeed(1)
                            end
                            pcall(animationTracks)
                            animationTracks = function()
                                local currentTrack = result76._currentTrack
                                currentTrack:Stop(0.1)
                            end
                            pcall(animationTracks)
                            animationTracks = function()
                                local currentTrack = result76._currentTrack
                                currentTrack:Destroy()
                            end
                            pcall(animationTracks)
                            result76._currentTrack = nil
                        end
                        local result = result76
                        local animationTracks2
                        if result then
                            animationTracks2 = result76._animationTracks
                            result = builtinType(animationTracks2) == "table"
                        end
                        if result then
                            animationTracks = result76._animationTracks
                            result, animationTracks, animationTracks2 = pairs(animationTracks)
                            result, animationTracks, animationTracks2 = resolveIterator(result, animationTracks, animationTracks2)
                            local handler
                            for key, item in result, animationTracks, animationTracks2 do
                                local value = item
                                handler = function()
                                    local result = value
                                    result:AdjustSpeed(1)
                                end
                                pcall(handler)
                                local value2 = item
                                handler = function()
                                    local result = value2
                                    result:Stop(0.1)
                                end
                                pcall(handler)
                                local value3 = item
                                handler = function()
                                    local result = value3
                                    result:Destroy()
                                end
                                pcall(handler)
                            end
                            table.clear(result76._animationTracks)
                        end
                        if result76 and result76._characterTrove and result76._characterTrove.Clean then
                            animationTracks = result76._characterTrove
                            animationTracks:Clean()
                        end
                        local character = result76
                        if character then
                            character = player.Character
                            animationTracks = character
                            if character then
                                animationTracks = character:FindFirstChildOfClass("Humanoid")
                            end
                            animationTracks2 = animationTracks
                            if animationTracks then
                                animationTracks2 = animationTracks:FindFirstChildOfClass("Animator")
                            end
                            result76._character = character
                            result76._humanoid = animationTracks
                            result76._animator = animationTracks2
                            result76._currentEmote = nil
                        end
                    end
                    pcall(handler2)
                    local character = lookupGlobal("getgenv")().skinChanger and lookupGlobal("getgenv")().swordModel ~= ""
                    if character then
                        character = player.Character
                        if character then
                            local getChildren = character.GetChildren
                            local result
                            handler2, getChildren, result = ipairs(getChildren(character))
                            handler2, getChildren, result = resolveIterator(handler2, getChildren, result)
                            local result2, getDescendants, result3
                            for key, item in handler2, getChildren, result do
                                result2 = item:IsA("Model") and item:GetAttribute(value3)
                                if result2 then
                                    getDescendants = item.GetDescendants
                                    result2, getDescendants, result3 = ipairs(getDescendants(item))
                                    result2, getDescendants, result3 = resolveIterator(result2, getDescendants, result3)
                                    for key2, item2 in result2, getDescendants, result3 do
                                        if item2:IsA("BasePart") or item2:IsA("Decal") or item2:IsA("Texture") then
                                            item2.LocalTransparencyModifier = 0
                                        end
                                    end
                                end
                            end
                        end
                    end
                    local result4 = value4
                    result4:Destroy()
                end
            end)(result50, result49, result51, result40)
            handler28 = function(parent, value)
                local success = not result78 or not result78.GetInstance or not physics
                if not success then
                    local result = value
                    local child = nil
                    local function handler()
                        local result2 = result78
                        return result2:GetInstance(result)
                    end
                    success, handler = pcall(handler)
                    child = not success
                    if not child then
                        child = not handler
                    end
                    if not child then
                        local parent2 = parent
                        local clone = nil
                        child = parent2:FindFirstChild("Emote_Storage")
                        clone = not child
                        if clone then
                            clone = Instance.new("Folder")
                            child = clone
                            clone.Name = "Emote_Storage"
                            child.Parent = parent2
                        end
                        child:ClearAllChildren()
                        clone = handler:Clone()
                        local result2 = false
                        local clone2 = physics
                        if clone2.WeldModelToChar then
                            clone2 = function()
                                physics.WeldModelToChar(clone, parent2, child)
                            end
                            if pcall(clone2) then
                                result2 = true
                            else
                                local function handler2()
                                    local emoteStorage = clone
                                    emoteStorage:Destroy()
                                end
                                pcall(handler2)
                                clone2 = handler:Clone()
                                local clone3 = clone2
                                local function handler3()
                                    physics.WeldModelToChar(parent2, clone3, child)
                                end
                                if pcall(handler3) then
                                    result2 = true
                                else
                                    local clone4 = clone2
                                    local function handler4()
                                        local clone = clone4
                                        clone:Destroy()
                                    end
                                    pcall(handler4)
                                end
                            end
                        end
                        if result2 then
                            clone2 = function()
                                local child2 = child
                                local getDescendants = child2.GetDescendants
                                local result, result2, result3 = ipairs(getDescendants(child2))
                                result, result2, result3 = resolveIterator(result, result2, result3)
                                local result4, handler, handler2, getDescendants2, parent
                                for key, item in result, result2, result3 do
                                    result4 = item:IsA("Sound")
                                    if result4 then
                                        local value = item
                                        handler2 = function()
                                            local result = value
                                            result:Play()
                                        end
                                        pcall(handler2)
                                    else
                                        result4 = item:IsA("ParticleEmitter") or item:IsA("Beam")
                                        if result4 then
                                            item.Enabled = true
                                        else
                                            result4 = item:IsA("AnimationController") or item:IsA("Humanoid")
                                            if result4 then
                                                result4 = item:FindFirstChildOfClass("Animator") or Instance.new("Animator", item)
                                                parent = item.Parent
                                                getDescendants2 = parent.GetDescendants
                                                handler2, getDescendants2, parent = ipairs(getDescendants2(parent))
                                                handler2, getDescendants2, parent = resolveIterator(handler2, getDescendants2, parent)
                                                for key2, item2 in handler2, getDescendants2, parent do
                                                    if item2:IsA("Animation") and item2.AnimationId ~= "" then
                                                        local value2, value3 = result4, item2
                                                        handler = function()
                                                            local result = value2
                                                            local result2 = result:LoadAnimation(value3)
                                                            result2:Play()
                                                        end
                                                        pcall(handler)
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                            pcall(clone2)
                        end
                    end
                end
            end
            result53 = (function(value, value2, value3, value4, value5, value6, value7)
                return function(value8)
                    local result = nil
                    local result2 = value6[value8] or value8
                    local result3 = result2
                    local tween = not result2 or result3 == ""
                    if not tween then
                        tween = player.Character
                        local tween2 = tween
                        tween = not tween
                        if not tween then
                            tween = tween2:FindFirstChildOfClass("Humanoid")
                            local tween3 = tween
                            if tween then
                                tween = tween:FindFirstChildOfClass("Animator")
                            end
                            local tween4 = tween
                            tween = not tween3 or not tween4 or not result76
                            if not tween then
                                value2()
                                local handler = value3
                                tween = handler:Create()
                                local tween5 = tween
                                tween = not tween or not tween5.model or not tween5.humanoid or not tween5.animator
                                if not tween then
                                    result76._character = tween5.model
                                    result76._humanoid = tween5.humanoid
                                    result76._animator = tween5.animator
                                    result76._currentEmote = result3
                                    handler = function()
                                        local model = tween5.model
                                        model:SetAttribute("Emoting", true)
                                        local model2 = tween5.model
                                        model2:SetAttribute("CurrentEmote", result3)
                                        local model3 = tween5.model
                                        model3:SetAttribute("Emote", result3)
                                    end
                                    pcall(handler)
                                    value4(tween5.model, result3)
                                    local result4 = false
                                    handler = function()
                                        local result = result76
                                        result:_playAnimation(result3)
                                        if result76._currentTrack then
                                            if result76._currentTrack.Priority.Value <= Enum.AnimationPriority.Idle.Value then
                                                result76._currentTrack.Priority = Enum.AnimationPriority.Action
                                            end
                                            result76._currentTrack.TimePosition = 0
                                            result4 = true
                                        end
                                    end
                                    pcall(handler)
                                    handler = function()
                                        local tween = tween4
                                        local getPlayingAnimationTracks = tween.GetPlayingAnimationTracks
                                        local result, result2, result3 = ipairs(getPlayingAnimationTracks(tween))
                                        result, result2, result3 = resolveIterator(result, result2, result3)
                                        local result4, result5, result6, name
                                        for key, item in result, result2, result3 do
                                            result4 = item
                                            result5 = item.Animation and item.Animation.AnimationId
                                            name = item.Name
                                            result6 = tostring(name)
                                            name = result5
                                            if result5 then
                                                name = value5[result5]
                                            end
                                            if not name then
                                                name = result6:find("Emote")
                                            end
                                            if name then
                                                result4:Stop(0)
                                                result4:Destroy()
                                            end
                                        end
                                    end
                                    pcall(handler)
                                    tween = not result4
                                    if tween then
                                        tween = value7[result3] or value7[value8]
                                        result = tween
                                        if tween then
                                            handler = function()
                                                local animator = tween5.animator
                                                local result2 = animator:LoadAnimation(result)
                                                if result2.Priority.Value <= Enum.AnimationPriority.Idle.Value then
                                                    result2.Priority = Enum.AnimationPriority.Action
                                                end
                                                result2.TimePosition = 0
                                                result2:Play()
                                                result76._currentTrack = result2
                                            end
                                            pcall(handler)
                                        end
                                    end
                                    if result82 and result82.GetPlayCallback then
                                        handler = function()
                                            local result = result82
                                            local result2 = result:GetPlayCallback(result3)
                                            if builtinType(result2) == "function" then
                                                result2(tween5.model, value, result3)
                                            end
                                        end
                                        pcall(handler)
                                    end
                                    lookupGlobal("getgenv")()._aerisEmoteStartTime = os.clock()
                                    lookupGlobal("getgenv")()._aerisIsEmoting = true
                                end
                            end
                        end
                    end
                end
            end)(result49, result52, result40, handler28, result45, result42, result46)
            result54 = (function(value, value2)
                return function(value3)
                    local player2 = player
                    local result = player2:FindFirstChildOfClass("PlayerGui")
                    local child = result
                    if result then
                        child = result:FindFirstChild("EmoteWheel")
                    end
                    local result2 = not child or not lookupGlobal("getgenv")()._aerisCustomEmoteWheel
                    if not result2 then
                        local child2 = lookupGlobal("getgenv")()._aerisCustomEmoteWheel
                        result2 = not builtinNext(child2)
                        if not result2 then
                            value()
                            result2 = result77
                            local child3
                            if result2 then
                                child3 = result77.page
                                result2 = builtinTonumber(child3)
                            end
                            if not result2 then
                                result2 = 1
                            end
                            child3 = child:FindFirstChild("Wheel")
                            child2 = child3
                            if child3 then
                                child2 = child3:FindFirstChild("Holder")
                            end
                            local result3 = not child:IsA("LayerCollector") or child.Enabled
                            local result4 = not child3 or not child3:IsA("GuiObject") or child3.Visible
                            local child4 = child2
                            if child2 then
                                child4 = not value3
                                if not child4 then
                                    child4 = result3
                                    if result3 then
                                        child4 = result4
                                    end
                                end
                            end
                            local child5, handler, aerisCustomEmoteWheel, result5, result6
                            if child4 then
                                child5 = 0
                                local result7, child6
                                for index = child5 + 1, 8 do
                                    handler = index
                                    aerisCustomEmoteWheel = (result2 - 1) * 8 + index
                                    result5 = lookupGlobal("getgenv")()._aerisCustomEmoteWheel[aerisCustomEmoteWheel]
                                    result7 = result5
                                    if result5 then
                                        result7 = value2[result5]
                                    end
                                    child6 = child2:FindFirstChild(tostring(handler))
                                    result6 = child6
                                    if child6 then
                                        result6 = result7
                                    end
                                    if result6 then
                                        child6:SetAttribute("EmoteId", result7.Id)
                                        child6:SetAttribute("EmoteName", result7.DisplayName)
                                        if child6:IsA("ImageButton") or child6:IsA("ImageLabel") then
                                            child6.Image = result7.Icon
                                        end
                                        result6 = child6:FindFirstChildWhichIsA("ImageLabel", true)
                                        if result6 then
                                            result6.Image = result7.Icon
                                        end
                                    end
                                end
                            end
                            child4 = child:FindFirstChild("Menu")
                            child5 = child4
                            if child4 then
                                child5 = child4:FindFirstChild("Content")
                            end
                            local result8 = not child4 or not child4:IsA("GuiObject") or child4.Visible
                            local result9 = child5
                            if child5 then
                                result9 = not value3
                                if not result9 then
                                    result9 = result3
                                    if result3 then
                                        result9 = result8
                                    end
                                end
                            end
                            if result9 then
                                aerisCustomEmoteWheel = lookupGlobal("getgenv")()._aerisCustomEmoteWheel
                                handler, aerisCustomEmoteWheel, result5 = pairs(aerisCustomEmoteWheel)
                                handler, aerisCustomEmoteWheel, result5 = resolveIterator(handler, aerisCustomEmoteWheel, result5)
                                local child7, result10, getDescendants, result11
                                for key, item in handler, aerisCustomEmoteWheel, result5 do
                                    result6 = value2[item]
                                    child7 = child5:FindFirstChild(tostring(key))
                                    result10 = child7
                                    if child7 then
                                        result10 = result6
                                    end
                                    if result10 then
                                        child7:SetAttribute("EmoteId", result6.Id)
                                        child7:SetAttribute("EmoteName", result6.DisplayName)
                                        if child7:IsA("ImageButton") or child7:IsA("ImageLabel") then
                                            child7.Image = result6.Icon
                                        end
                                        getDescendants = child7.GetDescendants
                                        result10, getDescendants, result11 = ipairs(getDescendants(child7))
                                        result10, getDescendants, result11 = resolveIterator(result10, getDescendants, result11)
                                        for key2, item2 in result10, getDescendants, result11 do
                                            if not item2:IsA("ImageLabel") and not item2:IsA("ImageButton") then
                                                if item2:IsA("TextLabel") then
                                                    item2.Text = result6.DisplayName
                                                end
                                            else
                                                item2.Image = result6.Icon
                                            end
                                        end
                                    end
                                end
                            end
                            handler = function()
                                if result77 and result77.updateCenterText then
                                    local result = result77
                                    result:updateCenterText()
                                end
                            end
                            pcall(handler)
                        end
                    end
                end
            end)(result47, result43)
            handler29 = function(value, text)
                local child = not value
                if not child then
                    value.Visible = true
                    child = value:FindFirstChild("PriceTag")
                    local child2
                    if child then
                        child.Visible = true
                        child2 = child:FindFirstChild("Price")
                        if child2 then
                            child2.Visible = false
                        end
                        local child3 = child:FindFirstChild("TextLabel")
                        if child3 then
                            child3.Visible = true
                            child3.Text = text
                        end
                    end
                    child2 = value:FindFirstChild("Locked")
                    if child2 then
                        child2.Visible = false
                    end
                end
            end
            handler10 = function(value)
                local result = value
                local selectedItem = result74 and result74._selectedItem
                local result2
                if selectedItem then
                    selectedItem = result74._selectedItem
                    local result3 = selectedItem.name or selectedItem.data and selectedItem.data.Name
                    result2 = result3
                    if result3 then
                        result2 = result3 ~= ""
                    end
                    if result2 then
                        return result3
                    end
                end
                local text = ""
                local function handler()
                    local holder = result.Holder
                    local child = holder:FindFirstChild("InfoBG")
                    local child2 = child
                    if child then
                        child2 = child:FindFirstChild("Namer")
                    end
                    local result2 = child2
                    if child2 then
                        result2 = child2:IsA("TextLabel")
                    end
                    if result2 then
                        text = child2.Text
                    end
                end
                pcall(handler)
                return text
            end
            handler11 = function(value)
                local success = result74 and result74._selectedItem and result74._selectedItem.type
                if success then
                    return result74._selectedItem.type
                end
                local result = value
                local function handler()
                    local replicatedStorage2 = replicatedStorage
                    local child = replicatedStorage2:FindFirstChild("Shared")
                    local child2 = child
                    if child then
                        child2 = child:FindFirstChild("ReplicatedInstances")
                    end
                    local child3 = child2
                    if child2 then
                        child3 = child2:FindFirstChild("Swords")
                    end
                    local result2 = child3
                    if child3 then
                        result2 = safeRequire(child3)
                    end
                    return builtinType(result2) == "table" and result2.GetSword and result2:GetSword(result) ~= nil
                end
                success, handler = pcall(handler)
                local result2 = success
                if success then
                    result2 = handler
                end
                if result2 then
                    result2 = "Sword"
                end
                if not result2 then
                    result2 = "Explosion"
                end
                return result2
            end
            result25 = (function(value, value2, value3, value4)
                return function(value5, value6)
                    local result = value4(value5)
                    local result2 = result
                    local result3 = result == "" or result2 == "Title"
                    if not result3 then
                        result3 = value2(result2)
                        if result3 == "Sword" or result3 == "Explosion" then
                            value(value6, "Equipped")
                            if result3 ~= "Explosion" then
                                if result3 == "Sword" then
                                    lookupGlobal("getgenv")().swordModel = result2
                                    lookupGlobal("getgenv")().swordAnimations = result2
                                    lookupGlobal("getgenv")().swordFX = result2
                                    lookupGlobal("getgenv")().skinChanger = true
                                    local setSkinChangerToggleUI
                                    if result80 and result80.Sword and result80.Sword.Set then
                                        setSkinChangerToggleUI = function()
                                            local sword = result80.Sword
                                            sword:Set(result2)
                                        end
                                        pcall(setSkinChangerToggleUI)
                                    end
                                    setSkinChangerToggleUI = lookupGlobal("getgenv")()
                                    if setSkinChangerToggleUI.setSkinChangerToggleUI then
                                        setSkinChangerToggleUI = lookupGlobal("getgenv")().setSkinChangerToggleUI
                                        pcall(setSkinChangerToggleUI, true)
                                    end
                                    if lookupGlobal("getgenv")().updateSword then
                                        task.spawn(lookupGlobal("getgenv")().updateSword)
                                    end
                                end
                            else
                                value3(result2)
                            end
                        end
                    end
                end
            end)(handler29, handler11, result48, handler10)
            local result83 = false
            result26 = (function(value, value2)
                return function()
                    local result = result83
                    if not result then
                        local child = player
                        result = child:FindFirstChildOfClass("PlayerGui")
                        child = result
                        if result then
                            child = result:FindFirstChild("EmoteWheel")
                        end
                        local child2 = child
                        if child then
                            child2 = child:FindFirstChild("List")
                        end
                        local child3 = child2
                        if child2 then
                            child3 = child2:FindFirstChild("Content")
                        end
                        local child4 = child3
                        if child3 then
                            child4 = child3:FindFirstChild("TEMPLATE", true)
                        end
                        if child3 and child4 then
                            local child5 = child3:FindFirstChild("AerisEmoteCard_100")
                            if not child5 then
                                result83 = true
                                child5 = child3:FindFirstChildOfClass("UIGridLayout")
                                local clone = child5
                                if child5 then
                                    clone = child5.Parent ~= child3
                                end
                                local child6
                                if clone then
                                    clone = child5:Clone()
                                    child6 = clone:FindFirstChild("TEMPLATE")
                                    if child6 then
                                        child6:Destroy()
                                    end
                                    clone.Parent = child3
                                    child5 = clone
                                end
                                if child3:IsA("ScrollingFrame") then
                                    child3.ScrollingEnabled = true
                                    child3.AutomaticCanvasSize = Enum.AutomaticSize.Y
                                    child6 = child5
                                    if child5 then
                                        child6 = not child5:FindFirstChild("AerisScrollFix")
                                    end
                                    if child6 then
                                        Instance.new("BoolValue", child5).Name = "AerisScrollFix"
                                        local function handler()
                                            child3.CanvasSize = UDim2.new(0, 0, 0, child5.AbsoluteContentSize.Y + 40)
                                        end
                                        local signal = child5:GetPropertyChangedSignal("AbsoluteContentSize")
                                        signal:Connect(handler)
                                        handler()
                                    end
                                end
                                task.spawn(function()
                                    local child = child3
                                    local getChildren = child.GetChildren
                                    local result, result2, result3 = ipairs(getChildren(child))
                                    result, result2, result3 = resolveIterator(result, result2, result3)
                                    for key, item in result, result2, result3 do
                                        if item:IsA("GuiObject") and item.Name ~= "TEMPLATE" or item:IsA("Folder") then
                                            item:Destroy()
                                        end
                                    end
                                    local result4 = value
                                    local result5, result6, result7 = ipairs(result4)
                                    result5, result6, result7 = resolveIterator(result5, result6, result7)
                                    local result8, result9, clone, child6, child7, result10, inputEnded, child8, child9
                                    for key2, item2 in result5, result6, result7 do
                                        result9 = key2
                                        result8 = item2
                                        child8 = child4
                                        clone = child8:Clone()
                                        clone.Name = "AerisEmoteCard_" .. tostring(key2)
                                        clone.Visible = true
                                        clone:SetAttribute("EmoteId", item2.Id)
                                        clone:SetAttribute("EmoteName", item2.DisplayName)
                                        child8 = clone:FindFirstChild("Lock", true)
                                        child9 = child8
                                        if child8 then
                                            child9 = child8:IsA("GuiObject")
                                        end
                                        if child9 then
                                            child8.Visible = false
                                        end
                                        child9 = clone:FindFirstChild("Stack", true)
                                        child6 = child9
                                        if child9 then
                                            child6 = child9:IsA("GuiObject")
                                        end
                                        if child6 then
                                            child9.Visible = false
                                        end
                                        child6 = clone:FindFirstChild("Vector", true)
                                        child7 = child6
                                        if child6 then
                                            child7 = child6:IsA("ImageLabel")
                                        end
                                        if child7 then
                                            child6.Image = result8.Icon
                                        end
                                        child7 = clone:FindFirstChild("ItemName", true)
                                        result10 = child7
                                        if child7 then
                                            result10 = child7:IsA("TextLabel")
                                        end
                                        if result10 then
                                            child7.Text = result8.DisplayName
                                        end
                                        inputEnded = (clone:FindFirstChild("Square") or clone).InputEnded
                                        local value3 = result8
                                        inputEnded:Connect(function(value)
                                            local result = value.UserInputType == Enum.UserInputType.MouseButton1 or value.UserInputType == Enum.UserInputType.Touch
                                            if result then
                                                result = result77 and result77.selectedFrame
                                                local result2 = result77
                                                local name
                                                if result2 then
                                                    name = result77.selected
                                                    result2 = builtinTonumber(name)
                                                end
                                                if not result2 then
                                                    result2 = result
                                                    if result then
                                                        name = result.Name
                                                        result2 = builtinTonumber(name)
                                                    end
                                                end
                                                if not result2 then
                                                    result2 = 1
                                                end
                                                name = result77
                                                local page
                                                if name then
                                                    page = result77.page
                                                    name = builtinTonumber(page)
                                                end
                                                if not name then
                                                    name = 1
                                                end
                                                page = (name - 1) * 8 + result2
                                                lookupGlobal("getgenv")()._aerisCustomEmoteWheel = lookupGlobal("getgenv")()._aerisCustomEmoteWheel or {}
                                                lookupGlobal("getgenv")()._aerisCustomEmoteWheel[page] = value3.Id
                                                value2()
                                            end
                                        end)
                                        clone.Parent = child3
                                        if result9 % 80 == 0 then
                                            task.wait()
                                        end
                                    end
                                    local child10 = child3
                                    if child10:IsA("ScrollingFrame") and child5 then
                                        child3.CanvasSize = UDim2.new(0, 0, 0, child5.AbsoluteContentSize.Y + 40)
                                    end
                                    local result11 = child2
                                    local child11 = result11:FindFirstChild("SearchInput", true)
                                    if not child11 then
                                        result11 = child2
                                        child11 = result11:FindFirstChildWhichIsA("TextBox", true)
                                    end
                                    local result12 = child11
                                    if child11 then
                                        result12 = not child11:FindFirstChild("AerisSearchHook")
                                    end
                                    if result12 then
                                        Instance.new("BoolValue", child11).Name = "AerisSearchHook"
                                        clone = child11:GetPropertyChangedSignal("Text")
                                        clone:Connect(function()
                                            local text = child11.Text
                                            local result = text:lower()
                                            local child = child3
                                            local getChildren = child.GetChildren
                                            local result2, result3, result4 = ipairs(getChildren(child))
                                            result2, result3, result4 = resolveIterator(result2, result3, result4)
                                            local result5, result6
                                            for key, item in result2, result3, result4 do
                                                result5 = item:IsA("GuiObject") and item.Name ~= "TEMPLATE"
                                                if result5 then
                                                    result6 = tostring(item:GetAttribute("EmoteName") or "")
                                                    result5 = result6:lower()
                                                    item.Visible = result == "" or result5:find(result, 1, true) ~= nil
                                                end
                                            end
                                            local child2 = child3
                                            if child2:IsA("ScrollingFrame") and child5 then
                                                task.defer(function()
                                                    child3.CanvasSize = UDim2.new(0, 0, 0, child5.AbsoluteContentSize.Y + 40)
                                                end)
                                            end
                                        end)
                                    end
                                    result83 = false
                                end)
                            end
                        end
                    end
                end
            end)(result44, result54)
            result27 = {enabled = false, selected = "", trigger = nil, refreshDropdown = nil}
            handler12 = function(value, value2, value3)
                local character = player.Character
                local name = player.Name
                if value2 ~= character and (typeof(value2) ~= "Instance" or value2.Name ~= name) then
                    if value3 ~= character and (typeof(value3) ~= "Instance" or value3.Name ~= name) and (typeof(value) ~= "Instance" or value:GetAttribute("from") ~= name) then
                        return false
                    end
                    return true
                end
                return false
            end
            result28 = (function(value)
                return function(value2, value3, value4)
                    if lookupGlobal("getgenv")().explosionChanger and lookupGlobal("getgenv")().explosionFX and lookupGlobal("getgenv")().explosionFX ~= "" then
                        return value(value2, value3, value4)
                    end
                    return false
                end
            end)(handler12)
            handler13 = function(value)
                local workspace3 = workspace2
                local child = workspace3:FindFirstChild("Alive")
                local character = not child
                if character then
                    return math.huge
                end
                character = player.Character
                local name = player.Name
                local result = typeof(value) == "Instance" and value.Name or nil
                local result2 = 0
                local getChildren = child.GetChildren
                local result3, result4
                result3, getChildren, result4 = ipairs(getChildren(child))
                result3, getChildren, result4 = resolveIterator(result3, getChildren, result4)
                for key, item in result3, getChildren, result4 do
                    if item ~= character and item ~= value and item.Name ~= name and (not result or item.Name ~= result) then
                        result2 = result2 + 1
                    end
                end
                return result2
            end
            handler14 = function(value, value2)
                local result = value
                local cFrame = nil
                local handler = typeof(result)
                local success
                if handler == "Instance" then
                    success = result:FindFirstChild("HumanoidRootPart") or result:FindFirstChild("Torso") or result.PrimaryPart
                    local success2 = success
                    if success then
                        success = success:IsA("BasePart")
                    end
                    if success then
                        handler = success2
                    else
                        success = result:IsA("BasePart")
                        if success then
                            handler = result
                        else
                            success = not cFrame
                            if success then
                                if typeof(value2) ~= "CFrame" then
                                    if typeof(value2) ~= "Vector3" then
                                        success = typeof(value2) == "Instance" and value2:IsA("BasePart")
                                        if success then
                                            cFrame = value2.CFrame
                                        else
                                            success = player.Character
                                            if success then
                                                success = success:FindFirstChild("HumanoidRootPart") or success.PrimaryPart
                                            end
                                            if success then
                                                success = success.CFrame
                                            end
                                            if not success then
                                                success = CFrame.new()
                                            end
                                            cFrame = success
                                        end
                                    else
                                        cFrame = CFrame.new(value2)
                                    end
                                else
                                    cFrame = value2
                                end
                            end
                            handler = function()
                                local result2 = {}
                                local result3 = {[1] = "Alive", [2] = "Dead", [3] = "Runtime", [4] = "Balls", [5] = "TrainingBalls"}
                                local result4, result5, result6 = ipairs(result3)
                                result4, result5, result6 = resolveIterator(result4, result5, result6)
                                local child, workspace3
                                for key, item in result4, result5, result6 do
                                    workspace3 = workspace2
                                    child = workspace3:FindFirstChild(item)
                                    if child then
                                        table.insert(result2, child)
                                    end
                                end
                                if player.Character then
                                    table.insert(result2, player.Character)
                                end
                                local result7 = result
                                if typeof(result7) == "Instance" then
                                    table.insert(result2, result)
                                end
                                local result8 = RaycastParams.new()
                                result8.FilterType = Enum.RaycastFilterType.Exclude
                                result8.FilterDescendantsInstances = result2
                                local result9 = cFrame.Position + Vector3.new(0, 6, 0)
                                local workspace4 = workspace2
                                local result10 = workspace4:Raycast(result9, Vector3.new(0, -180, 0), result8)
                                local position = result10
                                if result10 then
                                    position = result10.Position
                                end
                                if position then
                                    position = cFrame - cFrame.Position
                                    return CFrame.new(result10.Position + Vector3.new(0, 3, 0)) * position
                                end
                                return nil
                            end
                            success, handler = pcall(handler)
                            if success then
                                success = handler
                            end
                            if not success then
                                success = cFrame
                            end
                            return success
                        end
                    end
                    cFrame = handler.CFrame
                    success = not cFrame
                    if not success then
                        handler = function()
                            local result2 = {}
                            local result3 = {[1] = "Alive", [2] = "Dead", [3] = "Runtime", [4] = "Balls", [5] = "TrainingBalls"}
                            local result4, result5, result6 = ipairs(result3)
                            result4, result5, result6 = resolveIterator(result4, result5, result6)
                            local child, workspace3
                            for key, item in result4, result5, result6 do
                                workspace3 = workspace2
                                child = workspace3:FindFirstChild(item)
                                if child then
                                    table.insert(result2, child)
                                end
                            end
                            if player.Character then
                                table.insert(result2, player.Character)
                            end
                            local result7 = result
                            if typeof(result7) == "Instance" then
                                table.insert(result2, result)
                            end
                            local result8 = RaycastParams.new()
                            result8.FilterType = Enum.RaycastFilterType.Exclude
                            result8.FilterDescendantsInstances = result2
                            local result9 = cFrame.Position + Vector3.new(0, 6, 0)
                            local workspace4 = workspace2
                            local result10 = workspace4:Raycast(result9, Vector3.new(0, -180, 0), result8)
                            local position = result10
                            if result10 then
                                position = result10.Position
                            end
                            if position then
                                position = cFrame - cFrame.Position
                                return CFrame.new(result10.Position + Vector3.new(0, 3, 0)) * position
                            end
                            return nil
                        end
                        success, handler = pcall(handler)
                        if success then
                            success = handler
                        end
                        if not success then
                            success = cFrame
                        end
                        return success
                    end
                end
                if typeof(value2) ~= "CFrame" then
                    if typeof(value2) ~= "Vector3" then
                        success = typeof(value2) == "Instance" and value2:IsA("BasePart")
                        if success then
                            cFrame = value2.CFrame
                        else
                            success = player.Character
                            if success then
                                success = success:FindFirstChild("HumanoidRootPart") or success.PrimaryPart
                            end
                            if success then
                                success = success.CFrame
                            end
                            if not success then
                                success = CFrame.new()
                            end
                            cFrame = success
                        end
                    else
                        cFrame = CFrame.new(value2)
                    end
                else
                    cFrame = value2
                end
                local function handler2()
                    local result2 = {}
                    local result3 = {[1] = "Alive", [2] = "Dead", [3] = "Runtime", [4] = "Balls", [5] = "TrainingBalls"}
                    local result4, result5, result6 = ipairs(result3)
                    result4, result5, result6 = resolveIterator(result4, result5, result6)
                    local child, workspace3
                    for key, item in result4, result5, result6 do
                        workspace3 = workspace2
                        child = workspace3:FindFirstChild(item)
                        if child then
                            table.insert(result2, child)
                        end
                    end
                    if player.Character then
                        table.insert(result2, player.Character)
                    end
                    local result7 = result
                    if typeof(result7) == "Instance" then
                        table.insert(result2, result)
                    end
                    local result8 = RaycastParams.new()
                    result8.FilterType = Enum.RaycastFilterType.Exclude
                    result8.FilterDescendantsInstances = result2
                    local result9 = cFrame.Position + Vector3.new(0, 6, 0)
                    local workspace4 = workspace2
                    local result10 = workspace4:Raycast(result9, Vector3.new(0, -180, 0), result8)
                    local position = result10
                    if result10 then
                        position = result10.Position
                    end
                    if position then
                        position = cFrame - cFrame.Position
                        return CFrame.new(result10.Position + Vector3.new(0, 3, 0)) * position
                    end
                    return nil
                end
                local success3, result2 = pcall(handler2)
                if success3 then
                    success3 = result2
                end
                if not success3 then
                    success3 = cFrame
                end
                return success3
            end
            result29 = (function(value, value2, value3, value4, value5, value6)
                return function()
                    value()
                    if result75 and not lookupGlobal("getgenv")()._origPlayExplosion then
                        lookupGlobal("getgenv")()._origPlayExplosion = result75.PlayExplosion
                        result75.PlayExplosion = function(explosionFX, explosionFX2, value, value7, value8, value9, value10, ...)
                            local enabled = builtinType(explosionFX)
                            local cloneVictim, result
                            if enabled ~= "table" then
                                result = value2(value, value7, value8) or value3(value, value7, value8)
                                enabled = value2(value, value7, value8)
                                if enabled then
                                    explosionFX = lookupGlobal("getgenv")().explosionFX
                                end
                                enabled = value4.enabled
                                if enabled then
                                    enabled = value4.trigger
                                end
                                if enabled then
                                    enabled = result
                                end
                                if enabled then
                                    enabled = value5(value7) == 0
                                end
                                if enabled then
                                    enabled = value6(value7, explosionFX2)
                                    cloneVictim = value4.cloneVictim
                                    if cloneVictim then
                                        cloneVictim = value4.cloneVictim(value7, enabled)
                                    end
                                    if not cloneVictim then
                                        cloneVictim = value7
                                    end
                                    local value11 = player.Character or value8
                                    task.spawn(function()
                                        local trigger = value4.trigger
                                        local result = cloneVictim
                                        local result2 = value11
                                        local result3 = enabled
                                        pcall(trigger, result, result2, result3)
                                    end)
                                end
                                return lookupGlobal("getgenv")()._origPlayExplosion(result75, explosionFX, explosionFX2, value, value7, value8, value9, value10, ...)
                            end
                            result = value2(value7, value8, value9) or value3(value7, value8, value9)
                            enabled = value2(value7, value8, value9)
                            if enabled then
                                explosionFX2 = lookupGlobal("getgenv")().explosionFX
                            end
                            enabled = value4.enabled
                            if enabled then
                                enabled = value4.trigger
                            end
                            if enabled then
                                enabled = result
                            end
                            if enabled then
                                enabled = value5(value8) == 0
                            end
                            if enabled then
                                enabled = value6(value8, value)
                                cloneVictim = value4.cloneVictim
                                if cloneVictim then
                                    cloneVictim = value4.cloneVictim(value8, enabled)
                                end
                                if not cloneVictim then
                                    cloneVictim = value8
                                end
                                local value12 = player.Character or value9
                                task.spawn(function()
                                    local trigger = value4.trigger
                                    local result = cloneVictim
                                    local result2 = value12
                                    local result3 = enabled
                                    pcall(trigger, result, result2, result3)
                                end)
                            end
                            return lookupGlobal("getgenv")()._origPlayExplosion(explosionFX, explosionFX2, value, value7, value8, value9, value10, ...)
                        end
                    end
                end
            end)(result47, result28, handler12, result27, handler13, handler14)
            result30 = (function(value, value2, value3, value4, value5, value6, value7, value8, value9, value10)
                return function()
                    local origInvFuncs = nil
                    local result = nil
                    local result2 = nil
                    local result3 = nil
                    local aerisUnlockLoop = lookupGlobal("getgenv")()._aerisUnlockLoop
                    if not aerisUnlockLoop then
                        lookupGlobal("getgenv")()._aerisUnlockLoop = true
                        lookupGlobal("getgenv")()._aerisCustomEmoteWheel = lookupGlobal("getgenv")()._aerisCustomEmoteWheel or {}
                        value2()
                        value10()
                        local result4 = function(value)
                            return value == "Sword" or value == "Explosion" or value == "Emote"
                        end
                        if result79 and not lookupGlobal("getgenv")()._origInvFuncs then
                            lookupGlobal("getgenv")()._origInvFuncs = {
                                FindItemsWithKey = result79.FindItemsWithKey,
                                FindItems = result79.FindItems,
                                GetItem = result79.GetItem,
                                OwnsItem = result79.OwnsItem,
                                GetEquipped = result79.GetEquipped,
                                GetEquippedList = result79.GetEquippedList,
                            }
                            origInvFuncs = lookupGlobal("getgenv")()._origInvFuncs
                            result = function(value, item)
                                local result = tostring(item)
                                local result2 = result:match("^([^|]+)") or tostring(item)
                                return {Id = "aeris_" .. tostring(value) .. "_" .. result2, Name = result2, ItemType = value}
                            end
                            result79.FindItemsWithKey = function(value, value2, value3, ...)
                                local result2 = origInvFuncs.FindItemsWithKey(value, value2, value3, ...)
                                if not lookupGlobal("getgenv")().unlockAllEnabled or not result4(value2) or builtinType(result2) == "table" and #result2 ~= 0 then
                                    return result2
                                end
                                local result3 = {}
                                local result5 = result
                                local listValues = packArguments(result5(value2, value3))
                                for listIndex = 1, listValues.n do
                                    result3[1 + listIndex - 1] = listValues[listIndex]
                                end
                                return result3
                            end
                            if origInvFuncs.FindItems then
                                result79.FindItems = function(value, value2, value3, ...)
                                    local result2 = origInvFuncs.FindItems(value, value2, value3, ...)
                                    if not lookupGlobal("getgenv")().unlockAllEnabled or not result4(value2) or builtinType(result2) == "table" and #result2 ~= 0 or builtinType(value3) ~= "string" then
                                        return result2
                                    end
                                    local result3 = {}
                                    local result5 = result
                                    local listValues = packArguments(result5(value2, value3))
                                    for listIndex = 1, listValues.n do
                                        result3[1 + listIndex - 1] = listValues[listIndex]
                                    end
                                    return result3
                                end
                            end
                            if origInvFuncs.GetItem then
                                result79.GetItem = function(value, value2, value3, ...)
                                    if not lookupGlobal("getgenv")().unlockAllEnabled or not result4(value2) or builtinType(value3) ~= "string" or value3:sub(1, 6) ~= "aeris_" then
                                        return origInvFuncs.GetItem(value, value2, value3, ...)
                                    end
                                    local result2 = value3:match("^aeris_[^_]+_(.+)$") or value3
                                    return result(value2, result2)
                                end
                            end
                            if origInvFuncs.OwnsItem then
                                result79.OwnsItem = function(value, value2, ...)
                                    if not lookupGlobal("getgenv")().unlockAllEnabled or not result4(value2) then
                                        return origInvFuncs.OwnsItem(value, value2, ...)
                                    end
                                    return true
                                end
                            end
                            if origInvFuncs.GetEquipped then
                                result79.GetEquipped = function(value, value2, ...)
                                    if lookupGlobal("getgenv")().unlockAllEnabled then
                                        if value2 ~= "Sword" or lookupGlobal("getgenv")().swordModel == "" then
                                            if value2 == "Explosion" and lookupGlobal("getgenv")().explosionFX ~= "" then
                                                return result("Explosion", lookupGlobal("getgenv")().explosionFX)
                                            end
                                        else
                                            return result("Sword", lookupGlobal("getgenv")().swordModel)
                                        end
                                    end
                                    return origInvFuncs.GetEquipped(value, value2, ...)
                                end
                            end
                            if origInvFuncs.GetEquippedList then
                                result79.GetEquippedList = function(value, value2, ...)
                                    local result2 = origInvFuncs.GetEquippedList(value, value2, ...)
                                    if lookupGlobal("getgenv")().unlockAllEnabled and value2 == "Emote" and builtinType(result2) == "table" then
                                        local aerisCustomEmoteWheel = lookupGlobal("getgenv")()._aerisCustomEmoteWheel
                                        local result3, result4
                                        result3, aerisCustomEmoteWheel, result4 = pairs(aerisCustomEmoteWheel)
                                        result3, aerisCustomEmoteWheel, result4 = resolveIterator(result3, aerisCustomEmoteWheel, result4)
                                        for key, item in result3, aerisCustomEmoteWheel, result4 do
                                            result2[key] = result("Emote", item)
                                        end
                                    end
                                    return result2
                                end
                            end
                        end
                        aerisUnlockLoop = result73 and result73.OwnedBases
                        local result5, characterAdded
                        if aerisUnlockLoop then
                            characterAdded = result73.OwnedBases
                            aerisUnlockLoop, characterAdded, result5 = pairs(characterAdded)
                            aerisUnlockLoop, characterAdded, result5 = resolveIterator(aerisUnlockLoop, characterAdded, result5)
                            local result6, result7, result8, handler
                            for key, item in aerisUnlockLoop, characterAdded, result5 do
                                result6 = key == "Sword" or key == "Explosion"
                                if result6 then
                                    result6, result7, result8 = pairs(item)
                                    result6, result7, result8 = resolveIterator(result6, result7, result8)
                                    for key2, item2 in result6, result7, result8 do
                                        local value11 = item2
                                        handler = function()
                                            value11.CurrentState = true
                                            local state
                                            if value11.SetTag then
                                                state = value11
                                                state:SetTag("Unlocked", true)
                                            end
                                            if value11.State and value11.State.Set then
                                                state = value11.State
                                                state:Set(true)
                                            end
                                        end
                                        pcall(handler)
                                    end
                                end
                            end
                        end
                        if result76 and not lookupGlobal("getgenv")()._origEmoteCtrlPlay then
                            lookupGlobal("getgenv")()._origEmoteCtrlPlay = result76.Play
                            result76.Play = function(value, value2, value4, ...)
                                local result
                                if lookupGlobal("getgenv")().unlockAllEnabled then
                                    result = value2
                                    if value2 then
                                        result = value2 ~= ""
                                    end
                                    if result then
                                        value3(value2)
                                    end
                                    return
                                end
                                return lookupGlobal("getgenv")()._origEmoteCtrlPlay(value, value2, value4, ...)
                            end
                        end
                        if result77 and not lookupGlobal("getgenv")()._aerisWheelHooksDone then
                            lookupGlobal("getgenv")()._aerisWheelHooksDone = true
                            if result77.UpdateHolderEmotes then
                                local updateHolderEmotes = result77.UpdateHolderEmotes
                                result77.UpdateHolderEmotes = function(...)
                                    local result = updateHolderEmotes(...)
                                    task.defer(value5)
                                    return result
                                end
                            end
                            if result77.updatePage then
                                local updatePage = result77.updatePage
                                result77.updatePage = function(...)
                                    local result = updatePage(...)
                                    task.defer(value5)
                                    return result
                                end
                            end
                            if result77.close then
                                local close = result77.close
                                result77.close = function(value, ...)
                                    local selectedFrame = result77.selectedFrame
                                    local name = result77.selected
                                    local result = builtinTonumber(name)
                                    if not result then
                                        result = selectedFrame
                                        if selectedFrame then
                                            name = selectedFrame.Name
                                            result = builtinTonumber(name)
                                        end
                                    end
                                    if not result then
                                        result = 1
                                    end
                                    local page = result77.page
                                    local result2 = ((builtinTonumber(page) or 1) - 1) * 8 + result
                                    local result3 = lookupGlobal("getgenv")()._aerisCustomEmoteWheel and lookupGlobal("getgenv")()._aerisCustomEmoteWheel[result2]
                                    local attribute = result3
                                    if not result3 then
                                        attribute = selectedFrame
                                        if selectedFrame then
                                            attribute = selectedFrame:GetAttribute("EmoteId")
                                        end
                                    end
                                    local editing = result77.editing
                                    local result4 = close(value, ...)
                                    if lookupGlobal("getgenv")().unlockAllEnabled and not editing and attribute and attribute ~= "" then
                                        value3(attribute)
                                    end
                                    return result4
                                end
                            end
                        end
                        aerisUnlockLoop = not lookupGlobal("getgenv")()._aerisEmoteStopConn
                        local heartbeat
                        if aerisUnlockLoop then
                            result2 = "_aerisIsEmoting"
                            result3 = "_aerisEmoteStartTime"
                            aerisUnlockLoop = lookupGlobal("getgenv")()
                            heartbeat = runService.Heartbeat
                            aerisUnlockLoop._aerisEmoteStopConn = heartbeat:Connect(function()
                                local character = not lookupGlobal("getgenv")()[result2] and not (result76 and result76._currentTrack and result76._currentTrack.IsPlaying)
                                local result
                                if not character then
                                    result = os.clock() - (lookupGlobal("getgenv")()[result3] or 0)
                                    if not (result < 0.3) then
                                        character = player.Character
                                        result = character
                                        if character then
                                            result = character:FindFirstChildOfClass("Humanoid")
                                        end
                                        if character and result and (result.Health <= 0 or result.MoveDirection.Magnitude > 0.12 or result:GetState() == Enum.HumanoidStateType.Jumping) then
                                            value4()
                                        end
                                    end
                                end
                            end)
                            characterAdded = player.CharacterAdded
                            characterAdded:Connect(function(value)
                                value4()
                                local child = value:WaitForChild("Humanoid", 5)
                                if child then
                                    local died = child.Died
                                    died:Connect(value4)
                                end
                            end)
                        end
                        characterAdded = function()
                            if result74 and result74._page then
                                local result = result74
                                result:_loadInventoryPage(result74._page)
                            end
                        end
                        pcall(characterAdded)
                        value()
                        value5()
                        task.spawn(function()
                            local child, parent, result, parent2, result2, result3, child2, child3, aerisEquipHook, result4, activated
                            while true do
                                child = lookupGlobal("getgenv")()
                                if child.unlockAllEnabled then
                                    child = player
                                    result3 = child:FindFirstChildOfClass("PlayerGui")
                                    child = result3
                                    if result3 then
                                        child = result3:FindFirstChild("Shop")
                                    end
                                    if child then
                                        child2 = child:FindFirstChild("Holder")
                                        child3 = child2
                                        if child2 then
                                            child3 = child2:FindFirstChild("InfoBG")
                                        end
                                        parent = child3
                                        if child3 then
                                            parent = child3:FindFirstChild("BuyButton") or child3:FindFirstChild("EquipButton")
                                        end
                                        if parent then
                                            aerisEquipHook = not parent:FindFirstChild("AerisEquipHook")
                                            if aerisEquipHook then
                                                aerisEquipHook = Instance.new("BoolValue")
                                                aerisEquipHook.Name = "AerisEquipHook"
                                                aerisEquipHook.Parent = parent
                                                activated = parent.Activated
                                                local child4, parent3 = child, parent
                                                activated:Connect(function()
                                                    value6(child4, parent3)
                                                end)
                                            end
                                            aerisEquipHook = value7("")
                                            result4 = aerisEquipHook == "Sword" or aerisEquipHook == "Explosion"
                                            if result4 then
                                                result4 = value8(child)
                                                activated = result4 ~= "" and (result4 == lookupGlobal("getgenv")().swordModel or result4 == lookupGlobal("getgenv")().explosionFX)
                                                result = value9
                                                parent2 = parent
                                                result2 = activated
                                                if activated then
                                                    result2 = "Equipped"
                                                end
                                                if not result2 then
                                                    result2 = "Equip"
                                                end
                                                result(parent2, result2)
                                            end
                                        end
                                    end
                                    value()
                                    value5(true)
                                    task.wait(0.25)
                                else
                                    break
                                end
                            end
                            lookupGlobal("getgenv")()._aerisUnlockLoop = false
                        end)
                    end
                end
            end)(result26, result47, result53, result52, result54, result25, handler11, handler10, handler29, result29)
            local result84 = {}
            result84.autoParryKeyCode = Enum.KeyCode.LeftShift
            result84.autoSpamKeyCode = Enum.KeyCode.V
            result84.manualSpamKeyCode = Enum.KeyCode.E
            result84.trigKeyCode = Enum.KeyCode.R
            result84.autoJumpKeyCode = Enum.KeyCode.J
            result84.menuToggleKeyCode = Enum.KeyCode.RightShift
            result31 = result84;
            (function()
                local rage = child2.Rage
                local result = rage:AddSection("Presets", "sliders-horizontal")
                local function handler(value, value2)
                    local autoParryNotify = lookupGlobal("getgenv")().AutoParryNotify
                    local triggerbotNotify = lookupGlobal("getgenv")().TriggerbotNotify
                    local autoSpamNotify = lookupGlobal("getgenv")().AutoSpamNotify
                    lookupGlobal("getgenv")().AutoParryNotify = false
                    lookupGlobal("getgenv")().TriggerbotNotify = false
                    lookupGlobal("getgenv")().AutoSpamNotify = false
                    local result, result2, result3 = ipairs(value2)
                    result, result2, result3 = resolveIterator(result, result2, result3)
                    for key, item in result, result2, result3 do
                        handler5(item[1], item[2])
                    end
                    lookupGlobal("getgenv")().AutoParryNotify = autoParryNotify
                    lookupGlobal("getgenv")().TriggerbotNotify = triggerbotNotify
                    lookupGlobal("getgenv")().AutoSpamNotify = autoSpamNotify
                    local windUI = windUI2
                    local notify = windUI.Notify
                    notify(windUI, {
                        Title = "Autoparry Preset",
                        Content = value .. " applied! Check & save in Config Manager.",
                        Duration = 3,
                    })
                end
                local addButton = result.AddButton
                addButton(result, "", {
                    Title = "Apply Legit / Pre-Parry Preset",
                    Description = "Tuned human-like early pre-parry & legit close-range Auto Spam",
                    Icon = "shield-check",
                    Callback = function()
                        local result = handler
                        local result2 = {}
                        local result3 = {[1] = "AerisAutoParryToggle", [2] = true}
                        local result4 = {[1] = "AerisParryMode", [2] = "Remote"}
                        local result5 = {[1] = "AerisModeCurve", [2] = "Camera"}
                        local result6 = {[1] = "AerisRandomCurveMode", [2] = false}
                        local result7 = {[1] = "AerisParryAccuracy", [2] = 75}
                        local result8 = {[1] = "AerisRandomizeAccuracy", [2] = true}
                        local result9 = {[1] = "AerisCooldownProtection", [2] = true}
                        local result10 = {[1] = "AerisTriggerbotToggle", [2] = false}
                        local result11 = {[1] = "AerisAutoSpamToggle", [2] = true}
                        local result12 = {[1] = "AerisAutoSpamMode", [2] = "Keypress"}
                        local result13 = {[1] = "AerisAutoSpamAnimationFix", [2] = true}
                        local result14 = {[1] = "AerisAutoSpamRate", [2] = 120}
                        result2[1] = result3
                        result2[2] = result4
                        result2[3] = result5
                        result2[4] = result6
                        result2[5] = result7
                        result2[6] = result8
                        result2[7] = result9
                        result2[8] = result10
                        result2[9] = result11
                        result2[10] = result12
                        result2[11] = result13
                        result2[12] = result14
                        result("Legit / Pre-Parry Preset", result2)
                    end,
                })
                local addButton2 = result.AddButton
                addButton2(result, "", {
                    Title = "Reset to Rage / Default",
                    Description = "Restores high-speed rage autoparry & close-range Auto Spam",
                    Icon = "rotate-ccw",
                    Callback = function()
                        local result = handler
                        local result2 = {}
                        local result3 = {[1] = "AerisAutoParryToggle", [2] = true}
                        local result4 = {[1] = "AerisParryMode", [2] = "Remote"}
                        local result5 = {[1] = "AerisModeCurve", [2] = "Camera"}
                        local result6 = {[1] = "AerisRandomCurveMode", [2] = false}
                        local result7 = {[1] = "AerisParryAccuracy", [2] = 50}
                        local result8 = {[1] = "AerisRandomizeAccuracy", [2] = false}
                        local result9 = {[1] = "AerisCooldownProtection", [2] = false}
                        local result10 = {[1] = "AerisTriggerbotToggle", [2] = false}
                        local result11 = {[1] = "AerisAutoSpamToggle", [2] = true}
                        local result12 = {[1] = "AerisAutoSpamMode", [2] = "Remote"}
                        local result13 = {[1] = "AerisAutoSpamAnimationFix", [2] = true}
                        local result14 = {[1] = "AerisAutoSpamRate", [2] = 1000}
                        result2[1] = result3
                        result2[2] = result4
                        result2[3] = result5
                        result2[4] = result6
                        result2[5] = result7
                        result2[6] = result8
                        result2[7] = result9
                        result2[8] = result10
                        result2[9] = result11
                        result2[10] = result12
                        result2[11] = result13
                        result2[12] = result14
                        result("Rage / Default", result2)
                    end,
                })
            end)();
            (function(value, value2)
                return function()
                    local rage = child2.Rage
                    local result = rage:AddSection("Auto Parry", "shield")
                    local addToggle = result.AddToggle
                    addToggle(result, "AerisAutoParryToggle", {
                        Title = "Auto Parry",
                        Description = "Automatically parries incoming balls",
                        Default = false,
                        Callback = function(value)
                            result6.__properties.__autoparry_enabled = value
                            result6.__properties.__play_animation = value
                            if value then
                                result6.autoparry.start()
                            else
                                result6.autoparry.stop()
                            end
                            local result = lookupGlobal("getgenv")()
                            if result.AutoParryNotify then
                                result = windUI2
                                local notify = result.Notify
                                local result2 = {Title = "Auto Parry"}
                                local result3 = value
                                if value then
                                    result3 = "ON"
                                end
                                if not result3 then
                                    result3 = "OFF"
                                end
                                result2.Content = result3
                                result2.Duration = 1.5
                                notify(result, result2)
                            end
                        end,
                    })
                    local addDropdown = result.AddDropdown
                    local result2 = {Title = "Parry Mode"}
                    result2.Values = {[1] = "Remote", [2] = "Keypress"}
                    result2.Default = "Remote"
                    result2.Multi = false
                    result2.Callback = function(value)
                        lookupGlobal("getgenv")().AutoParryMode = value
                    end
                    addDropdown(result, "AerisParryMode", result2)
                    local addDropdown2 = result.AddDropdown
                    addDropdown2(result, "AerisModeCurve", {
                        Title = "Curve Mode",
                        Values = result3,
                        Default = "Camera",
                        Multi = false,
                        Callback = function(value)
                            result4 = value
                            result5 = value
                        end,
                    })
                    local addToggle2 = result.AddToggle
                    addToggle2(result, "AerisRandomCurveMode", {
                        Title = "Random Curve",
                        Default = false,
                        Callback = function(value)
                            local connections
                            if value then
                                connections = not result6.__properties.__connections.__random_curve
                                if connections then
                                    connections = result6.__properties.__connections
                                    local preSimulation = runService.PreSimulation
                                    connections.__random_curve = preSimulation:Connect(function()
                                        result4 = result3[math.random(1, #result3)]
                                    end)
                                end
                            else
                                if result6.__properties.__connections.__random_curve then
                                    local randomCurve = result6.__properties.__connections.__random_curve
                                    randomCurve:Disconnect()
                                    result6.__properties.__connections.__random_curve = nil
                                end
                                result4 = result5
                            end
                        end,
                    })
                    local addSlider = result.AddSlider
                    addSlider(result, "AerisParryAccuracy", {
                        Title = "Accuracy",
                        Default = 50,
                        Min = 1,
                        Max = 100,
                        Rounding = 1,
                        Callback = function(value)
                            result6.__properties.__accuracy = value
                            handler7()
                        end,
                    })
                    local addToggle3 = result.AddToggle
                    addToggle3(result, "AerisRandomizeAccuracy", {
                        Title = "Randomize Accuracy",
                        Default = false,
                        Callback = function(value)
                            result6.__properties.__randomized_accuracy_enabled = value
                            if value then
                                handler6()
                            end
                        end,
                    })
                    local addToggle4 = result.AddToggle
                    addToggle4(result, "AerisCooldownProtection", {
                        Title = "Cooldown Protection",
                        Default = false,
                        Callback = function(value)
                            lookupGlobal("getgenv")().CooldownProtection = value
                        end,
                    })
                    local addToggle5 = result.AddToggle
                    addToggle5(result, "AerisAutoAbility", {
                        Title = "Auto Ability",
                        Default = false,
                        Callback = function(value)
                            lookupGlobal("getgenv")().AutoAbility = value
                        end,
                    })
                    local addToggle6 = result.AddToggle
                    addToggle6(result, "AerisAutoParryNotify", {
                        Title = "Notify",
                        Default = true,
                        Callback = function(value)
                            lookupGlobal("getgenv")().AutoParryNotify = value
                        end,
                    })
                    local rage2 = child2.Rage
                    local result7 = rage2:AddSection("AutoCurve Hotkey", "keyboard")
                    local addToggle7 = result7.AddToggle
                    addToggle7(result7, "AerisAutoCurveHotkey", {
                        Title = "AutoCurve Hotkey",
                        Default = false,
                        Callback = function(value)
                            lookupGlobal("getgenv")().AutoCurveHotkeyEnabled = value
                        end,
                    })
                    local addToggle8 = result7.AddToggle
                    addToggle8(result7, "AerisAutoCurveHotkeyNotify", {
                        Title = "Notify",
                        Default = false,
                        Callback = function(value)
                            lookupGlobal("getgenv")().AutoCurveHotkeyNotify = value
                        end,
                    })
                    local rage3 = child2.Rage
                    local result8 = rage3:AddSection("Triggerbot", "target")
                    local addToggle9 = result8.AddToggle
                    addToggle9(result8, "AerisTriggerbotToggle", {
                        Title = "Triggerbot",
                        Description = "Parries instantly when targeted",
                        Default = false,
                        Callback = function(value3)
                            local isMobile = result6.__properties.__is_mobile
                            local result, inputBegan
                            if isMobile then
                                if value3 then
                                    isMobile = not result6.__properties.__mobile_guis.triggerbot
                                    if isMobile then
                                        isMobile = value("Trigger", 0.65)
                                        result6.__properties.__mobile_guis.triggerbot = isMobile
                                        result = 0
                                        local result2 = false
                                        inputBegan = isMobile.button.InputBegan
                                        inputBegan:Connect(function(value)
                                            if value.UserInputType == Enum.UserInputType.Touch then
                                                result = tick()
                                                result2 = false
                                            end
                                        end)
                                        inputBegan = isMobile.button.InputChanged
                                        inputBegan:Connect(function(value)
                                            if value.UserInputType == Enum.UserInputType.Touch and tick() - result > 0.1 then
                                                result2 = true
                                            end
                                        end)
                                        inputBegan = isMobile.button.InputEnded
                                        inputBegan:Connect(function(value)
                                            if value.UserInputType == Enum.UserInputType.Touch and not result2 then
                                                result6.__properties.__triggerbot_enabled = not result6.__properties.__triggerbot_enabled
                                                result6.triggerbot.enable(result6.__properties.__triggerbot_enabled)
                                                isMobile.text.Text = result6.__properties.__triggerbot_enabled and "ON" or "Trigger"
                                                isMobile.text.TextColor3 = result6.__properties.__triggerbot_enabled and Color3.fromRGB(200, 130, 255) or Color3.fromRGB(255, 255, 255)
                                                local result = lookupGlobal("getgenv")()
                                                if result.TriggerbotNotify then
                                                    result = windUI2
                                                    result:Notify({
                                                        Title = "Triggerbot",
                                                        Content = result6.__properties.__triggerbot_enabled and "ON" or "OFF",
                                                        Duration = 1.5,
                                                    })
                                                end
                                            end
                                        end)
                                    end
                                else
                                    result6.__properties.__triggerbot_enabled = false
                                    result6.triggerbot.enable(false)
                                    value2(result6.__properties.__mobile_guis.triggerbot)
                                    result6.__properties.__mobile_guis.triggerbot = nil
                                end
                            else
                                result6.__properties.__triggerbot_enabled = value3
                                result6.triggerbot.enable(value3)
                                isMobile = lookupGlobal("getgenv")().TriggerbotNotify
                                if isMobile then
                                    result = windUI2
                                    isMobile = result.Notify
                                    local result3 = {Title = "Triggerbot"}
                                    inputBegan = value3
                                    if value3 then
                                        inputBegan = "ON"
                                    end
                                    if not inputBegan then
                                        inputBegan = "OFF"
                                    end
                                    result3.Content = inputBegan
                                    result3.Duration = 1.5
                                    isMobile(result, result3)
                                end
                            end
                        end,
                    })
                    local addToggle10 = result8.AddToggle
                    addToggle10(result8, "AerisTriggerbotNotify", {
                        Title = "Notify",
                        Description = "Show notifications for Triggerbot",
                        Default = true,
                        Callback = function(value)
                            lookupGlobal("getgenv")().TriggerbotNotify = value
                        end,
                    })
                    local spam = child2.Spam
                    local result9 = spam:AddSection("Auto Spam", "zap")
                    local addToggle11 = result9.AddToggle
                    addToggle11(result9, "AerisAutoSpamToggle", {
                        Title = "Auto Spam",
                        Description = "Automatically spams parries in close range",
                        Default = false,
                        Callback = function(value)
                            result6.__properties.__auto_spam_enabled = value
                            if value then
                                result6.auto_spam.start()
                            else
                                result6.auto_spam.stop()
                            end
                            local result = lookupGlobal("getgenv")()
                            if result.AutoSpamNotify then
                                result = windUI2
                                local notify = result.Notify
                                local result2 = {Title = "Auto Spam"}
                                local result3 = value
                                if value then
                                    result3 = "ON"
                                end
                                if not result3 then
                                    result3 = "OFF"
                                end
                                result2.Content = result3
                                result2.Duration = 1.5
                                notify(result, result2)
                            end
                        end,
                    })
                    local addDropdown3 = result9.AddDropdown
                    local result10 = {Title = "Spam Mode"}
                    result10.Values = {[1] = "Remote", [2] = "Keypress"}
                    result10.Default = "Remote"
                    result10.Multi = false
                    result10.Callback = function(value)
                        lookupGlobal("getgenv")().AutoSpamMode = value
                    end
                    addDropdown3(result9, "AerisAutoSpamMode", result10)
                    local addToggle12 = result9.AddToggle
                    addToggle12(result9, "AerisAutoSpamAnimationFix", {
                        Title = "Animation Fix",
                        Default = true,
                        Callback = function(value)
                            lookupGlobal("getgenv")().AutoSpamAnimationFix = value
                        end,
                    })
                    local addToggle13 = result9.AddToggle
                    addToggle13(result9, "AerisAutoSpamNotify", {
                        Title = "Notify",
                        Default = true,
                        Callback = function(value)
                            lookupGlobal("getgenv")().AutoSpamNotify = value
                        end,
                    })
                    local addSlider2 = result9.AddSlider
                    addSlider2(result9, "AerisAutoSpamRate", {
                        Title = "Spam Rate",
                        Default = 240,
                        Min = 60,
                        Max = 5000,
                        Rounding = 0,
                        Callback = function(value)
                            result6.__properties.__spam_rate = value
                        end,
                    })
                    local spam2 = child2.Spam
                    local result11 = spam2:AddSection("Manual Spam", "skull")
                    local addToggle14 = result11.AddToggle
                    addToggle14(result11, "AerisManualSpamToggle", {
                        Title = "Manual Spam",
                        Description = "High-frequency parry spam",
                        Default = false,
                        Callback = function(value3)
                            local isMobile = result6.__properties.__is_mobile
                            local result, inputBegan
                            if isMobile then
                                if value3 then
                                    isMobile = not result6.__properties.__mobile_guis.manual_spam
                                    if isMobile then
                                        isMobile = value("Spam", 0.8)
                                        result6.__properties.__mobile_guis.manual_spam = isMobile
                                        result = 0
                                        local result2 = false
                                        inputBegan = isMobile.button.InputBegan
                                        inputBegan:Connect(function(value)
                                            if value.UserInputType == Enum.UserInputType.Touch then
                                                result = tick()
                                                result2 = false
                                            end
                                        end)
                                        inputBegan = isMobile.button.InputChanged
                                        inputBegan:Connect(function(value)
                                            if value.UserInputType == Enum.UserInputType.Touch and tick() - result > 0.1 then
                                                result2 = true
                                            end
                                        end)
                                        inputBegan = isMobile.button.InputEnded
                                        inputBegan:Connect(function(value)
                                            local text = value.UserInputType == Enum.UserInputType.Touch and not result2
                                            if text then
                                                result6.__properties.__manual_spam_enabled = not result6.__properties.__manual_spam_enabled
                                                local properties = result6.__properties
                                                if properties.__manual_spam_enabled then
                                                    result6.manual_spam.start()
                                                    isMobile.text.Text = "ON"
                                                    text = isMobile.text
                                                    properties = Color3.fromRGB(200, 130, 255)
                                                else
                                                    result6.manual_spam.stop()
                                                    isMobile.text.Text = "Spam"
                                                    text = isMobile.text
                                                    properties = Color3.fromRGB(255, 255, 255)
                                                end
                                                text.TextColor3 = properties
                                                properties = lookupGlobal("getgenv")()
                                                if properties.ManualSpamNotify then
                                                    properties = windUI2
                                                    properties:Notify({
                                                        Title = "Manual Spam",
                                                        Content = result6.__properties.__manual_spam_enabled and "ON" or "OFF",
                                                        Duration = 1.5,
                                                    })
                                                end
                                            end
                                        end)
                                    end
                                else
                                    result6.__properties.__manual_spam_enabled = false
                                    result6.manual_spam.stop()
                                    value2(result6.__properties.__mobile_guis.manual_spam)
                                    result6.__properties.__mobile_guis.manual_spam = nil
                                end
                            else
                                result6.__properties.__manual_spam_enabled = value3
                                result65 = value3
                                if value3 then
                                    isMobile = result6.manual_spam.start
                                else
                                    isMobile = result6.manual_spam.stop
                                end
                                isMobile()
                                isMobile = lookupGlobal("getgenv")().ManualSpamNotify
                                if isMobile then
                                    result = windUI2
                                    isMobile = result.Notify
                                    local result3 = {Title = "Manual Spam"}
                                    inputBegan = value3
                                    if value3 then
                                        inputBegan = "ON"
                                    end
                                    if not inputBegan then
                                        inputBegan = "OFF"
                                    end
                                    result3.Content = inputBegan
                                    result3.Duration = 1.5
                                    isMobile(result, result3)
                                end
                            end
                        end,
                    })
                    local addToggle15 = result11.AddToggle
                    addToggle15(result11, "AerisManualSpamNotify", {
                        Title = "Notify",
                        Description = "Show notifications for manual spam",
                        Default = true,
                        Callback = function(value)
                            lookupGlobal("getgenv")().ManualSpamNotify = value
                        end,
                    })
                    local addDropdown4 = result11.AddDropdown
                    local result12 = {Title = "Mode", Description = "Select spam method"}
                    result12.Values = {[1] = "Remote", [2] = "Keypress"}
                    result12.Default = "Remote"
                    result12.Multi = false
                    result12.Callback = function(value)
                        lookupGlobal("getgenv")().ManualSpamMode = value
                    end
                    addDropdown4(result11, "AerisManualSpamMode", result12)
                    local addToggle16 = result11.AddToggle
                    addToggle16(result11, "AerisManualSpamAnimationFix", {
                        Title = "Animation Fix",
                        Description = "Fix animation during spam",
                        Default = true,
                        Callback = function(value)
                            lookupGlobal("getgenv")().ManualSpamAnimationFix = value
                            result69 = value
                        end,
                    })
                    local detection = child2.Detection
                    local result13 = detection:AddSection("Infinity Detection", "infinity")
                    local addToggle17 = result13.AddToggle
                    addToggle17(result13, "AerisInfinityDetection", {
                        Title = "Infinity Detection",
                        Default = false,
                        Callback = function(value)
                            result6.__config.__detections.__infinity = value
                        end,
                    })
                    local addToggle18 = result13.AddToggle
                    addToggle18(result13, "AerisInfinityNotify", {
                        Title = "Notify",
                        Default = false,
                        Callback = function(value)
                            lookupGlobal("getgenv")().InfinityNotify = value
                        end,
                    })
                    local detection2 = child2.Detection
                    local result14 = detection2:AddSection("Death Slash Detection", "skull")
                    local addToggle19 = result14.AddToggle
                    addToggle19(result14, "AerisDeathSlashDetection", {
                        Title = "Death Slash Detection",
                        Default = false,
                        Callback = function(value)
                            result6.__config.__detections.__deathslash = value
                        end,
                    })
                    local detection3 = child2.Detection
                    local result15 = detection3:AddSection("Time Hole Detection", "clock")
                    local addToggle20 = result15.AddToggle
                    addToggle20(result15, "AerisTimeHoleDetection", {
                        Title = "Time Hole Detection",
                        Default = false,
                        Callback = function(value)
                            result6.__config.__detections.__timehole = value
                        end,
                    })
                    local detection4 = child2.Detection
                    local result16 = detection4:AddSection("Slashes Of Fury Detection", "swords")
                    local addToggle21 = result16.AddToggle
                    addToggle21(result16, "AerisSlashesOfFuryDetection", {
                        Title = "Slashes Of Fury Detection",
                        Default = false,
                        Callback = function(value)
                            result6.__config.__detections.__slashesoffury = value
                        end,
                    })
                    local addSlider3 = result16.AddSlider
                    addSlider3(result16, "AerisParryDelay", {
                        Title = "Parry Delay",
                        Default = 0.05,
                        Min = 0.05,
                        Max = 0.25,
                        Rounding = 2,
                        Callback = function(value)
                            onClientEvent2 = value
                        end,
                    })
                    local addSlider4 = result16.AddSlider
                    addSlider4(result16, "AerisMaxParryCount", {
                        Title = "Max Parry Count",
                        Default = 35,
                        Min = 1,
                        Max = 35,
                        Rounding = 0,
                        Callback = function(value)
                            result62 = value
                        end,
                    })
                    local detection5 = child2.Detection
                    local result17 = detection5:AddSection("Anti-Phantom", "ghost")
                    local addToggle22 = result17.AddToggle
                    addToggle22(result17, "AerisAntiPhantom", {
                        Title = "Anti-Phantom",
                        Default = false,
                        Callback = function(value)
                            result6.__config.__detections.__phantom = value
                        end,
                    })
                end
            end)(handler24, handler25)();
            (function()
                local visuals = child2.Visuals
                local result = visuals:AddSection("Ability ESP", "eye")
                local visuals2 = child2.Visuals
                local result2 = visuals2:AddSection("Player ESP & Highlight", "sparkles")
                local result3 = nil
                local result4 = "AerisESPFolder"
                local function handler()
                    local parent = result3
                    if parent then
                        parent = result3.Parent
                    end
                    if parent then
                        parent = result3
                        return parent
                    end
                    parent = getGuiParent()
                    local function handler()
                        local result = parent
                        local child = result:FindFirstChild(result4)
                        if not child then
                            result = coreGui
                            child = result:FindFirstChild(result4)
                        end
                        if child then
                            child:Destroy()
                        end
                    end
                    pcall(handler)
                    local folder = Instance.new("Folder")
                    folder.Name = result4
                    folder.Parent = parent
                    result3 = folder
                    return folder
                end
                local result5 = {
                    Purple = Color3.fromRGB(170, 85, 255),
                    White = Color3.fromRGB(255, 255, 255),
                    Black = Color3.fromRGB(0, 0, 0),
                    Red = Color3.fromRGB(255, 75, 95),
                    Cyan = Color3.fromRGB(80, 235, 255),
                    Green = Color3.fromRGB(90, 255, 140),
                    Pink = Color3.fromRGB(255, 120, 220),
                    Yellow = Color3.fromRGB(255, 225, 85),
                }
                local result6 = false
                local result7 = false
                local result8 = {
                    abilityEnabled = false,
                    highlightEnabled = false,
                    usernameEnabled = false,
                    showDistance = true,
                    fillColor = "Purple",
                    outlineColor = "White",
                    fillTransparency = 0.5,
                    outlineTransparency = 0,
                    alwaysOnTop = true,
                    usernameSize = 13,
                    abilityIconSize = 26,
                    maxDistance = 500,
                    usernameColor = "White",
                }
                local result9 = {}
                local result10 = {}
                local result11 = {}
                local result12 = {}
                local result13 = {}
                local connection = nil
                local connection2 = nil
                local connection3 = nil
                local connection4 = nil
                local result14 = 0
                local result15 = 0
                local result16 = nil
                local result17 = false
                local function handler2()
                    local child = not result17
                    if child then
                        result17 = true
                        local child2 = replicatedStorage
                        child = child2:FindFirstChild("Shared")
                        child2 = child
                        if child then
                            child2 = child:FindFirstChild("Abilities")
                        end
                        local result = child2
                        if child2 then
                            result = safeRequire(child2)
                        end
                        local result2 = builtinType(result) == "table"
                        if result2 then
                            local getAbilityCooldown = result.getAbilityCooldown
                            result2 = builtinType(getAbilityCooldown) == "function"
                        end
                        if result2 then
                            result16 = result
                        end
                    end
                    return result16
                end
                local function handler3()
                    return result6 or result7 or result8.abilityEnabled or result8.usernameEnabled or result8.highlightEnabled
                end
                local function handler4()
                    return result6 or result7 or result8.abilityEnabled or result8.usernameEnabled
                end
                local function handler5()
                    return Color3.fromHSV(os.clock() * 0.25 % 1, 0.85, 1)
                end
                local function handler6(value, value2)
                    local result
                    if value ~= "Rainbow" then
                        result = result5[value] or Color3.fromRGB(255, 255, 255)
                    else
                        result = value2
                        if not value2 then
                            result = handler5()
                        end
                    end
                    return result
                end
                local function handler7()
                    local character = player.Character
                    local result = character
                    if character then
                        result = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Head")
                    end
                    if result then
                        return result.Position
                    end
                    local currentCamera = workspace2.CurrentCamera
                    local position = currentCamera
                    if currentCamera then
                        position = currentCamera.CFrame.Position
                    end
                    if not position then
                        position = Vector3.zero
                    end
                    return position
                end
                local function handler8(player)
                    local result = handler2()
                    local result2 = not result
                    if not result2 then
                        result2 = player:GetAttribute("CurrentlyEquippedAbility") or player:GetAttribute("EquippedAbility")
                        local success = not result2 or result2 == ""
                        if not success then
                            local getAbilityCooldown = result.getAbilityCooldown
                            success, getAbilityCooldown = pcall(getAbilityCooldown, player, result2)
                            local result3 = success
                            if success then
                                result3 = builtinType(getAbilityCooldown) == "number"
                            end
                            if result3 then
                                result3 = getAbilityCooldown > 0
                            end
                            if result3 then
                                return getAbilityCooldown
                            end
                        end
                    end
                    return nil
                end
                local function handler9(attribute)
                    local child = not attribute or attribute == ""
                    if not child then
                        local child2 = result11[attribute]
                        if child2 == nil then
                            child2 = replicatedStorage
                            child = child2:FindFirstChild("Shared")
                            child2 = child
                            if child then
                                child2 = child:FindFirstChild("Abilities")
                            end
                            local child3 = child2
                            if child2 then
                                child3 = child2:FindFirstChild(attribute)
                            end
                            local result = not child3 or not child3:IsA("ModuleScript")
                            if result then
                                result11[attribute] = ""
                            else
                                result = safeRequire(child3)
                                local iconId = builtinType(result) == "table"
                                if iconId then
                                    local iconId2 = result.iconId
                                    iconId = builtinType(iconId2) == "string"
                                end
                                if iconId then
                                    iconId = result.iconId
                                end
                                if not iconId then
                                    iconId = ""
                                end
                                result11[attribute] = iconId
                                return iconId
                            end
                        else
                            return result11[attribute]
                        end
                    end
                    return ""
                end
                local function handler10(highlight, value)
                    if highlight then
                        highlight.FillColor = handler6(result8.fillColor, value)
                        highlight.OutlineColor = handler6(result8.outlineColor, value)
                        highlight.FillTransparency = result8.fillTransparency
                        highlight.OutlineTransparency = result8.outlineTransparency
                        highlight.DepthMode = result8.alwaysOnTop and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded
                    end
                end
                local function handler11()
                    local heartbeat
                    if not result8.highlightEnabled or result8.fillColor ~= "Rainbow" and result8.outlineColor ~= "Rainbow" then
                        if connection2 then
                            heartbeat = connection2
                            heartbeat:Disconnect()
                            connection2 = nil
                        end
                    else
                        if not connection2 then
                            heartbeat = runService.Heartbeat
                            connection2 = heartbeat:Connect(function()
                                local startedAt = not result8.highlightEnabled
                                if not startedAt then
                                    startedAt = os.clock()
                                    local result = startedAt - result15
                                    if not (result < 0.03) then
                                        result15 = startedAt
                                        local result2 = handler5()
                                        result = result8.fillColor == "Rainbow"
                                        local result3 = result8.outlineColor == "Rainbow"
                                        local result4 = result9
                                        local result5, result6
                                        result5, result4, result6 = pairs(result4)
                                        result5, result4, result6 = resolveIterator(result5, result4, result6)
                                        local highlight, enabled
                                        for key, item in result5, result4, result6 do
                                            highlight = item.highlight
                                            enabled = highlight
                                            if highlight then
                                                enabled = highlight.Parent
                                            end
                                            if enabled then
                                                enabled = highlight.Enabled
                                            end
                                            if enabled then
                                                if result then
                                                    highlight.FillColor = result2
                                                end
                                                if result3 then
                                                    highlight.OutlineColor = result2
                                                end
                                            end
                                        end
                                    end
                                end
                            end)
                        end
                    end
                end
                local function handler12(item)
                    local visible = not item or not item.bill
                    if not visible then
                        visible = result7 or result8.usernameEnabled
                        local visible2 = result6 or result8.abilityEnabled
                        local result = visible
                        if visible then
                            result = math.max(22, result8.usernameSize + 10)
                        end
                        if not result then
                            result = 0
                        end
                        local result2 = visible
                        if visible then
                            result2 = visible2
                        end
                        if result2 then
                            result2 = 4
                        end
                        if not result2 then
                            result2 = 0
                        end
                        local abilityIconSize = result8.abilityIconSize
                        local result3 = visible2
                        if visible2 then
                            result3 = abilityIconSize + 31
                        end
                        if not result3 then
                            result3 = 0
                        end
                        local result4 = result + result2 + result3
                        local result9 = math.max(220, abilityIconSize + 40)
                        item.bill.ClipsDescendants = false
                        item.bill.Size = UDim2.fromOffset(result9, math.max(1, result4))
                        if item.usernameLabel then
                            item.usernameLabel.Visible = visible
                            if visible then
                                item.usernameLabel.TextSize = result8.usernameSize
                                item.usernameLabel.TextColor3 = result5[result8.usernameColor] or Color3.fromRGB(255, 255, 255)
                                item.usernameLabel.Position = UDim2.fromOffset(0, 0)
                                item.usernameLabel.Size = UDim2.new(1, 0, 0, result)
                            end
                        end
                        local result10 = result + result2
                        if item.icon then
                            item.icon.Visible = visible2
                        end
                        if item.abilityLabel then
                            item.abilityLabel.Visible = visible2
                        end
                        if item.timerLabel then
                            item.timerLabel.Visible = visible2
                        end
                        local abilityLabel = visible2
                        if visible2 then
                            abilityLabel = item.icon
                        end
                        if abilityLabel then
                            abilityLabel = item.abilityLabel
                        end
                        if abilityLabel then
                            abilityLabel = item.timerLabel
                        end
                        if abilityLabel then
                            item.icon.Size = UDim2.fromOffset(abilityIconSize, abilityIconSize)
                            item.icon.Position = UDim2.new(0.5, 0, 0, result10)
                            item.abilityLabel.Position = UDim2.new(0, 0, 0, result10 + abilityIconSize + 2)
                            item.abilityLabel.Size = UDim2.new(1, 0, 0, 14)
                            item.timerLabel.Position = UDim2.new(0, 0, 0, result10 + abilityIconSize + 17)
                            item.timerLabel.Size = UDim2.new(1, 0, 0, 13)
                        end
                    end
                end
                local function handler13(player, magnitude)
                    local displayName = player.DisplayName
                    if player.DisplayName ~= player.Name then
                        displayName = displayName .. " (@" .. player.Name .. ")"
                    end
                    if result8.showDistance and magnitude then
                        displayName = displayName .. string.format(" [%dm]", math.floor(magnitude + 0.5))
                    end
                    return displayName
                end
                local function handler14(value)
                    local result = value
                    if result then
                        local handler
                        if result.bill then
                            handler = function()
                                local bill = result.bill
                                bill:Destroy()
                            end
                            pcall(handler)
                            result.bill = nil
                        end
                        if result.cdConn then
                            handler = function()
                                local cdConn = result.cdConn
                                cdConn:Disconnect()
                            end
                            pcall(handler)
                            result.cdConn = nil
                        end
                        result.usernameLabel = nil
                        result.icon = nil
                        result.abilityLabel = nil
                        result.timerLabel = nil
                    end
                end
                local function handler15(item)
                    local result = item
                    if result and result.highlight then
                        local function handler()
                            local highlight = result.highlight
                            highlight:Destroy()
                        end
                        pcall(handler)
                        result.highlight = nil
                    end
                end
                local function handler16(player)
                    local result = result9[player]
                    if result then
                        handler14(result)
                        handler15(result)
                        result9[player] = nil
                    end
                    result10[player] = nil
                end
                local function handler17(key)
                    handler16(key)
                    local result = result12[key]
                    if result then
                        local result2, result3, result4 = ipairs(result)
                        result2, result3, result4 = resolveIterator(result2, result3, result4)
                        local handler
                        for key2, item in result2, result3, result4 do
                            local value = item
                            handler = function()
                                local result = value
                                result:Disconnect()
                            end
                            pcall(handler)
                        end
                        result12[key] = nil
                    end
                end
                local function handler18()
                    local result = (result8.fillColor == "Rainbow" or result8.outlineColor == "Rainbow") and handler5() or nil
                    local result2 = result9
                    local result3, result4, result5 = pairs(result2)
                    result3, result4, result5 = resolveIterator(result3, result4, result5)
                    for key, item in result3, result4, result5 do
                        if item.highlight then
                            handler10(item.highlight, result)
                        end
                    end
                    handler11()
                end
                local function handler19()
                    result14 = 0
                    local result = result9
                    local result2, result3, result4 = pairs(result)
                    result2, result3, result4 = resolveIterator(result2, result3, result4)
                    local result5, result6, character, result10, magnitude
                    for key, item in result2, result3, result4 do
                        result5 = key
                        result6 = item
                        handler12(item)
                        character = (result7 or result8.usernameEnabled) and item.usernameLabel and item.bill
                        if character then
                            character = key.Character
                            result10 = character
                            if character then
                                result10 = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Head") or character.PrimaryPart
                            end
                            magnitude = result10
                            if result10 then
                                magnitude = (handler7() - result10.Position).Magnitude
                            end
                            if not magnitude then
                                magnitude = nil
                            end
                            result6.usernameLabel.Text = handler13(result5, magnitude)
                        end
                    end
                end
                local result18 = "AerisPlayerESPGui"
                local function handler20(player, value, child, value2)
                    local player2 = player
                    local result = value
                    local parent = not child or player2.Character ~= result or not player2.Parent or not handler4()
                    if not parent then
                        local result2 = value2
                        parent = result2.bill and result2.bill.Parent
                        if parent then
                            handler12(result2)
                        else
                            parent = Instance.new("BillboardGui")
                            parent.Name = result18
                            parent.Adornee = child
                            parent.StudsOffset = child.Name == "Head" and Vector3.new(0, 2.5, 0) or Vector3.new(0, 4.2, 0)
                            parent.SizeOffset = Vector2.new(0, 0.5)
                            parent.AlwaysOnTop = true
                            parent.ClipsDescendants = false
                            parent.ResetOnSpawn = false
                            parent.Enabled = true
                            local usernameLabel = Instance.new("TextLabel")
                            usernameLabel.Name = "UsernameLabel"
                            usernameLabel.BackgroundTransparency = 1
                            usernameLabel.Font = Enum.Font.GothamBold
                            usernameLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                            usernameLabel.TextStrokeTransparency = 0.2
                            usernameLabel.TextXAlignment = Enum.TextXAlignment.Center
                            usernameLabel.TextYAlignment = Enum.TextYAlignment.Center
                            usernameLabel.TextTruncate = Enum.TextTruncate.AtEnd
                            local result3 = result:FindFirstChild("HumanoidRootPart") or child
                            local magnitude = result3
                            if result3 then
                                magnitude = (handler7() - result3.Position).Magnitude
                            end
                            if not magnitude then
                                magnitude = nil
                            end
                            usernameLabel.Text = handler13(player2, magnitude)
                            usernameLabel.Parent = parent
                            local abilityIcon = Instance.new("ImageLabel")
                            abilityIcon.Name = "AbilityIcon"
                            abilityIcon.AnchorPoint = Vector2.new(0.5, 0)
                            abilityIcon.BackgroundTransparency = 1
                            abilityIcon.BorderSizePixel = 0
                            abilityIcon.ScaleType = Enum.ScaleType.Fit
                            abilityIcon.Parent = parent
                            local abilityLabel = Instance.new("TextLabel")
                            abilityLabel.Name = "AbilityLabel"
                            abilityLabel.BackgroundTransparency = 1
                            abilityLabel.Font = Enum.Font.GothamBold
                            abilityLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                            abilityLabel.TextSize = 11
                            abilityLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                            abilityLabel.TextStrokeTransparency = 0.2
                            abilityLabel.TextXAlignment = Enum.TextXAlignment.Center
                            abilityLabel.TextTruncate = Enum.TextTruncate.AtEnd
                            abilityLabel.Text = player2.DisplayName
                            abilityLabel.Parent = parent
                            local timerLabel = Instance.new("TextLabel")
                            timerLabel.Name = "TimerLabel"
                            timerLabel.BackgroundTransparency = 1
                            timerLabel.Font = Enum.Font.GothamBold
                            timerLabel.TextColor3 = Color3.fromRGB(190, 140, 255)
                            timerLabel.TextSize = 12
                            timerLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                            timerLabel.TextStrokeTransparency = 0.2
                            timerLabel.TextXAlignment = Enum.TextXAlignment.Center
                            timerLabel.Text = "Ready"
                            timerLabel.Parent = parent
                            result2.bill = parent
                            result2.usernameLabel = usernameLabel
                            result2.icon = abilityIcon
                            result2.abilityLabel = abilityLabel
                            result2.timerLabel = timerLabel
                            result2.isPassive = false
                            result2.lastAbility = nil
                            handler12(result2)
                            parent.Parent = handler()
                            local result4 = 0
                            local attributeChanged = result.AttributeChanged
                            result2.cdConn = attributeChanged:Connect(function(value)
                                local attribute = not (result6 or result8.abilityEnabled)
                                local result2
                                if not attribute then
                                    local result3
                                    if value ~= "CooldownExpiration" then
                                        if value == "AbilityActive" then
                                            result3 = result
                                            attribute = result3:GetAttribute("AbilityActive") == true and tick() - result4 > 0.5
                                            if attribute then
                                                attribute = handler8(player2)
                                                if attribute then
                                                    result4 = tick()
                                                    result10[player2] = {expiry = tick() + attribute, duration = attribute}
                                                end
                                            end
                                        end
                                    else
                                        result2 = result
                                        attribute = result2:GetAttribute("CooldownExpiration")
                                        result2 = (attribute == 0 or attribute == nil) and tick() - result4 > 0.5
                                        if result2 then
                                            result2 = handler8(player2)
                                            if result2 then
                                                result4 = tick()
                                                result10[player2] = {expiry = tick() + result2, duration = result2}
                                            end
                                        end
                                    end
                                end
                            end)
                            if result6 or result8.abilityEnabled then
                                task.spawn(function()
                                    local function handler()
                                        local attribute = not result2.bill or result2.bill.Parent == nil
                                        if not attribute then
                                            local result = player2
                                            attribute = result:GetAttribute("CurrentlyEquippedAbility")
                                            if not attribute then
                                                result = player2
                                                attribute = result:GetAttribute("EquippedAbility")
                                            end
                                            if not attribute then
                                                attribute = ""
                                            end
                                            result2.lastAbility = attribute
                                            abilityLabel.Text = attribute ~= "" and attribute or player2.DisplayName
                                            abilityIcon.Image = handler9(attribute)
                                            result = handler2()
                                            local success
                                            if result then
                                                local getAbilityCooldown = result.getAbilityCooldown
                                                local result3 = player2
                                                success, getAbilityCooldown = pcall(getAbilityCooldown, result3, attribute)
                                                result3 = result2
                                                local result4 = success
                                                if success then
                                                    result4 = builtinType(getAbilityCooldown) == "number"
                                                end
                                                if result4 then
                                                    result4 = getAbilityCooldown <= 0
                                                end
                                                result3.isPassive = result4
                                                if result2.isPassive then
                                                    timerLabel.Text = "Passive"
                                                end
                                            end
                                        end
                                    end
                                    pcall(handler)
                                end)
                            end
                        end
                    end
                end
                local result19 = "AerisHighlight_"
                local function handler21(player2)
                    local player3 = player2
                    local handler2 = player3 == player
                    if not handler2 then
                        handler2 = not player3.Parent
                    end
                    if not handler2 then
                        handler2 = not handler3()
                    end
                    if not handler2 then
                        handler2 = function(character)
                            local result = character
                            local result2 = not result
                            if not result2 then
                                result2 = not result.Parent
                            end
                            if not result2 then
                                result2 = player3.Character ~= result
                            end
                            if not result2 then
                                result2 = not player3.Parent
                            end
                            if not result2 then
                                result2 = not handler3()
                            end
                            if not result2 then
                                result2 = result9[player3]
                                if not result2 or result2.char ~= result then
                                    handler16(player3)
                                    result2 = {char = result}
                                    result9[player3] = result2
                                end
                                local highlight = result8.highlightEnabled and not result2.highlight
                                if highlight then
                                    highlight = Instance.new("Highlight")
                                    local result3 = result19
                                    local userId = player3.UserId
                                    highlight.Name = result3 .. tostring(userId)
                                    highlight.Adornee = result
                                    handler10(highlight)
                                    highlight.Parent = handler()
                                    result2.highlight = highlight
                                end
                                highlight = handler4() and not (result2.bill and result2.bill.Parent)
                                if highlight then
                                    highlight = result:FindFirstChild("Head") or result:FindFirstChild("HumanoidRootPart") or result.PrimaryPart
                                    if highlight then
                                        handler20(player3, result, highlight, result2)
                                    else
                                        if not result13[player3] then
                                            result13[player3] = true
                                            task.spawn(function()
                                                local result3 = result
                                                local child = result3:WaitForChild("Head", 5)
                                                if not child then
                                                    result3 = result
                                                    child = result3:FindFirstChild("HumanoidRootPart")
                                                end
                                                if not child then
                                                    child = result.PrimaryPart
                                                end
                                                result13[player3] = nil
                                                local result4 = child
                                                if child then
                                                    result4 = player3.Character == result
                                                end
                                                if result4 then
                                                    result4 = handler4()
                                                end
                                                if result4 then
                                                    handler20(player3, result, child, result2)
                                                end
                                            end)
                                        end
                                    end
                                end
                            end
                        end
                        local spawn = player3.Character and player3.Character.Parent
                        local character
                        if spawn then
                            spawn = handler2
                            character = player3.Character
                        else
                            spawn = not result13[player3]
                            if spawn then
                                result13[player3] = true
                                spawn = task.spawn
                                character = function()
                                    local character = player3.Character
                                    local result = 0
                                    local result2
                                    while true do
                                        if character and character.Parent or not (result < 10) then
                                            result2 = 35
                                            break
                                        end
                                        if player3.Parent and handler3() then
                                            task.wait(0.1)
                                            result = result + 0.1
                                            character = player3.Character
                                        else
                                            result2 = 21
                                            break
                                        end
                                    end
                                    local parent
                                    if result2 == 21 then
                                        result13[player3] = nil
                                    else
                                        result13[player3] = nil
                                        parent = character
                                        if character then
                                            parent = character.Parent
                                        end
                                        if parent then
                                            handler2(character)
                                        end
                                    end
                                end
                            else
                                return
                            end
                        end
                        spawn(character)
                    end
                end
                local function handler22(value)
                    local player2 = value
                    local connection = player2 == player or result12[player2]
                    if not connection then
                        local connection2 = player2.CharacterAdded
                        connection = connection2:Connect(function()
                            result10[player2] = nil
                            result13[player2] = nil
                            handler16(player2)
                            if handler3() then
                                handler21(player2)
                            end
                        end)
                        local characterRemoving = player2.CharacterRemoving
                        connection2 = characterRemoving:Connect(function()
                            result10[player2] = nil
                            result13[player2] = nil
                            handler16(player2)
                        end)
                        result12[player2] = {[1] = connection, [2] = connection2}
                        if player2.Character then
                            handler21(player2)
                        end
                    end
                end
                local function handler23()
                    result14 = 0
                    local result = not handler3()
                    local getPlayers, result2
                    if result then
                        if connection then
                            getPlayers = connection
                            getPlayers:Disconnect()
                            connection = nil
                        end
                        if connection2 then
                            getPlayers = connection2
                            getPlayers:Disconnect()
                            connection2 = nil
                        end
                        if connection3 then
                            getPlayers = connection3
                            getPlayers:Disconnect()
                            connection3 = nil
                        end
                        if connection4 then
                            getPlayers = connection4
                            getPlayers:Disconnect()
                            connection4 = nil
                        end
                        getPlayers = result12
                        result, getPlayers, result2 = pairs(getPlayers)
                        result, getPlayers, result2 = resolveIterator(result, getPlayers, result2)
                        for key, item in result, getPlayers, result2 do
                            handler17(key)
                        end
                        table.clear(result13)
                        table.clear(result12)
                        table.clear(result9)
                        table.clear(result10)
                        table.clear(result11)
                        if result3 then
                            getPlayers = function()
                                local result = result3
                                result:Destroy()
                            end
                            pcall(getPlayers)
                            result3 = nil
                        end
                    else
                        getPlayers = result9
                        result, getPlayers, result2 = pairs(getPlayers)
                        result, getPlayers, result2 = resolveIterator(result, getPlayers, result2)
                        local result4, character, magnitude, player2, result5
                        for key2, item2 in result, getPlayers, result2 do
                            player2 = key2
                            result4 = item2
                            if not result8.highlightEnabled then
                                handler15(item2)
                            end
                            character = not handler4()
                            if character then
                                handler14(result4)
                            else
                                handler12(result4)
                                character = (result7 or result8.usernameEnabled) and result4.usernameLabel
                                if character then
                                    character = player2.Character
                                    result5 = character
                                    if character then
                                        result5 = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Head") or character.PrimaryPart
                                    end
                                    magnitude = result5
                                    if result5 then
                                        magnitude = (handler7() - result5.Position).Magnitude
                                    end
                                    if not magnitude then
                                        magnitude = nil
                                    end
                                    result4.usernameLabel.Text = handler13(player2, magnitude)
                                end
                            end
                        end
                        if not connection then
                            getPlayers = runService.Heartbeat
                            connection = getPlayers:Connect(function()
                                local result = not handler3()
                                if not result then
                                    result = tick()
                                    local maxDistance = result - result14
                                    if not (maxDistance < 0.1) then
                                        result14 = result
                                        local result2 = handler7()
                                        maxDistance = result8.maxDistance
                                        local result3 = handler4()
                                        local result4 = result7 or result8.usernameEnabled
                                        local result5 = result6 or result8.abilityEnabled
                                        local result11 = result9
                                        local result12, result13
                                        result12, result11, result13 = pairs(result11)
                                        result12, result11, result13 = resolveIterator(result12, result11, result13)
                                        local result15, result16, character, result17, huge, result18, abilityLabel, enabled, result19, result20, result21, success, getAbilityCooldown
                                        for key, item in result12, result11, result13 do
                                            result15 = key
                                            result16 = item
                                            character = not key.Parent
                                            if character then
                                                handler17(key)
                                            else
                                                character = key.Character
                                                result17 = character
                                                if character then
                                                    result17 = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Head") or character.PrimaryPart
                                                end
                                                huge = result17
                                                if result17 then
                                                    huge = (result2 - result17.Position).Magnitude
                                                end
                                                if not huge then
                                                    huge = math.huge
                                                end
                                                result18 = huge <= maxDistance
                                                if result16.highlight then
                                                    result16.highlight.Enabled = result8.highlightEnabled and result18
                                                end
                                                if result16.bill then
                                                    abilityLabel = result16.bill
                                                    enabled = result3
                                                    if result3 then
                                                        enabled = result18
                                                    end
                                                    abilityLabel.Enabled = enabled
                                                    abilityLabel = result16.bill.Enabled
                                                    if abilityLabel then
                                                        abilityLabel = result4
                                                        if result4 then
                                                            abilityLabel = result16.usernameLabel
                                                        end
                                                        if abilityLabel then
                                                            result16.usernameLabel.Text = handler13(result15, huge)
                                                        end
                                                        abilityLabel = result5
                                                        if result5 then
                                                            abilityLabel = result16.abilityLabel
                                                        end
                                                        if abilityLabel then
                                                            abilityLabel = result16.icon
                                                        end
                                                        if abilityLabel then
                                                            abilityLabel = result16.timerLabel
                                                        end
                                                        if abilityLabel then
                                                            abilityLabel = result15:GetAttribute("CurrentlyEquippedAbility") or result15:GetAttribute("EquippedAbility") or ""
                                                            enabled = abilityLabel ~= "" and abilityLabel or result15.DisplayName
                                                            result19 = result16.abilityLabel.Text ~= enabled or result16.lastAbility ~= abilityLabel
                                                            if result19 then
                                                                result16.lastAbility = abilityLabel
                                                                result16.abilityLabel.Text = enabled
                                                                result16.icon.Image = handler9(abilityLabel)
                                                                result19 = false
                                                                result20 = nil
                                                                result21 = handler2()
                                                                if result21 then
                                                                    getAbilityCooldown = result21.getAbilityCooldown
                                                                    success, getAbilityCooldown = pcall(getAbilityCooldown, result15, abilityLabel)
                                                                    result20 = getAbilityCooldown
                                                                    result19 = success
                                                                end
                                                                success = result16
                                                                getAbilityCooldown = result19
                                                                if result19 then
                                                                    getAbilityCooldown = builtinType(result20) == "number"
                                                                end
                                                                if getAbilityCooldown then
                                                                    getAbilityCooldown = result20 <= 0
                                                                end
                                                                success.isPassive = getAbilityCooldown
                                                                result10[result15] = nil
                                                            end
                                                            result19 = result10[result15]
                                                            result20 = result19
                                                            if result19 then
                                                                result20 = result < result19.expiry
                                                            end
                                                            if result20 then
                                                                result16.timerLabel.Text = string.format("%.1fs", result19.expiry - result)
                                                            else
                                                                if result16.isPassive then
                                                                    result16.timerLabel.Text = "Passive"
                                                                else
                                                                    result16.timerLabel.Text = "Ready"
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end)
                        end
                        if not connection3 then
                            getPlayers = players.PlayerAdded
                            connection3 = getPlayers:Connect(function(value)
                                if handler3() then
                                    handler22(value)
                                end
                            end)
                        end
                        if not connection4 then
                            getPlayers = players.PlayerRemoving
                            connection4 = getPlayers:Connect(function(value)
                                result13[value] = nil
                                handler17(value)
                            end)
                        end
                        result2 = players
                        getPlayers = result2.GetPlayers
                        result, getPlayers, result2 = ipairs(getPlayers(result2))
                        result, getPlayers, result2 = resolveIterator(result, getPlayers, result2)
                        for key3, item3 in result, getPlayers, result2 do
                            result4 = item3
                            if item3 ~= player then
                                character = not result12[item3]
                                if character then
                                    character = handler22
                                else
                                    character = handler21
                                end
                                character(result4)
                            end
                        end
                        handler11()
                    end
                end
                local result20 = handler23
                lookupGlobal("getgenv")().AerisRefreshESPLoop = handler23
                local addToggle = result.AddToggle
                addToggle(result, "AerisAbilityESP", {
                    Title = "Ability ESP",
                    Description = "Shows ability icon, name and cooldown above players",
                    Default = false,
                    Callback = function(value)
                        result6 = value == true
                        result8.abilityEnabled = result6
                        lookupGlobal("getgenv")().VisualESP = result6
                        handler23()
                    end,
                })
                local addToggle2 = result2.AddToggle
                addToggle2(result2, "AerisPlayerHighlight", {
                    Title = "Player Highlight (Chams)",
                    Description = "Highlights all other players through walls",
                    Default = false,
                    Callback = function(value)
                        result8.highlightEnabled = value
                        result20()
                    end,
                })
                local addDropdown = result2.AddDropdown
                local result21 = {Title = "Fill Color"}
                result21.Values = {
                    [1] = "Purple",
                    [2] = "White",
                    [3] = "Red",
                    [4] = "Cyan",
                    [5] = "Green",
                    [6] = "Pink",
                    [7] = "Yellow",
                    [8] = "Rainbow",
                }
                result21.Default = "Purple"
                result21.Multi = false
                result21.Callback = function(value)
                    result8.fillColor = value
                    handler18()
                end
                addDropdown(result2, "AerisHighlightFillColor", result21)
                local addDropdown2 = result2.AddDropdown
                local result22 = {Title = "Outline Color"}
                result22.Values = {[1] = "White", [2] = "Purple", [3] = "Black", [4] = "Red", [5] = "Cyan", [6] = "Rainbow"}
                result22.Default = "White"
                result22.Multi = false
                result22.Callback = function(value)
                    result8.outlineColor = value
                    handler18()
                end
                addDropdown2(result2, "AerisHighlightOutlineColor", result22)
                local addSlider = result2.AddSlider
                addSlider(result2, "AerisHighlightFillTransparency", {
                    Title = "Fill Transparency",
                    Min = 0,
                    Max = 1,
                    Default = 0.5,
                    Step = 0.001,
                    Rounding = 3,
                    Callback = function(value)
                        result8.fillTransparency = value
                        handler18()
                    end,
                })
                local addSlider2 = result2.AddSlider
                addSlider2(result2, "AerisHighlightOutlineTransparency", {
                    Title = "Outline Transparency",
                    Min = 0,
                    Max = 1,
                    Default = 0,
                    Step = 0.001,
                    Rounding = 3,
                    Callback = function(value)
                        result8.outlineTransparency = value
                        handler18()
                    end,
                })
                local addToggle3 = result2.AddToggle
                addToggle3(result2, "AerisHighlightAlwaysOnTop", {
                    Title = "Always On Top",
                    Description = "Render highlight through walls (AlwaysOnTop vs Occluded)",
                    Default = true,
                    Callback = function(value)
                        result8.alwaysOnTop = value
                        handler18()
                    end,
                })
                local addToggle4 = result2.AddToggle
                addToggle4(result2, "AerisUsernameESP", {
                    Title = "Username ESP",
                    Description = "Shows DisplayName / Username above players (works with or without Ability ESP)",
                    Default = false,
                    Callback = function(value)
                        result7 = value == true
                        result8.usernameEnabled = result7
                        handler23()
                    end,
                })
                local addToggle5 = result2.AddToggle
                addToggle5(result2, "AerisESPShowDistance", {
                    Title = "Show Distance",
                    Description = "Displays distance in studs next to player name",
                    Default = true,
                    Callback = function(value)
                        result8.showDistance = value == true
                        handler19()
                    end,
                })
                local addSlider3 = result2.AddSlider
                addSlider3(result2, "AerisESPUsernameSize", {
                    Title = "Username Text Size",
                    Min = 6,
                    Max = 36,
                    Default = 13,
                    Step = 1,
                    Rounding = 0,
                    Callback = function(value)
                        result8.usernameSize = value
                        handler19()
                    end,
                })
                local addSlider4 = result2.AddSlider
                addSlider4(result2, "AerisESPAbilityIconSize", {
                    Title = "Ability Icon Size",
                    Min = 10,
                    Max = 64,
                    Default = 26,
                    Step = 1,
                    Rounding = 0,
                    Callback = function(value)
                        result8.abilityIconSize = value
                        handler19()
                    end,
                })
                local addSlider5 = result2.AddSlider
                addSlider5(result2, "AerisESPMaxDistance", {
                    Title = "ESP Max Distance",
                    Min = 25,
                    Max = 2000,
                    Default = 500,
                    Step = 1,
                    Rounding = 0,
                    Callback = function(value)
                        result8.maxDistance = value
                        result14 = 0
                    end,
                })
                local addDropdown3 = result2.AddDropdown
                local result23 = {Title = "Username Color"}
                result23.Values = {[1] = "White", [2] = "Purple", [3] = "Cyan", [4] = "Yellow", [5] = "Green", [6] = "Red"}
                result23.Default = "White"
                result23.Multi = false
                result23.Callback = function(value)
                    result8.usernameColor = value
                    handler19()
                end
                addDropdown3(result2, "AerisESPUsernameColor", result23)
            end)();
            (function()
                local visuals = child2.Visuals
                local result = visuals:AddSection("Ball Stats & Ping", "gauge")
                result6.create_ball_velocity_gui = function()
                    local gui = result6.__properties
                    if gui.__ball_velocity_gui then
                        gui = result6.__properties.__ball_velocity_gui.gui
                        gui:Destroy()
                    end
                    local aerisBallVelocityGUI = Instance.new("ScreenGui")
                    aerisBallVelocityGUI.Name = "AerisBallVelocityGUI"
                    aerisBallVelocityGUI.ResetOnSpawn = false
                    aerisBallVelocityGUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                    aerisBallVelocityGUI.DisplayOrder = 999
                    local parent = Instance.new("Frame")
                    parent.Size = UDim2.new(0, 220, 0, 80)
                    parent.Position = UDim2.new(0, 10, 0.82, 0)
                    parent.BackgroundColor3 = Color3.fromRGB(40, 20, 68)
                    parent.BackgroundTransparency = 0.35
                    parent.BorderSizePixel = 0
                    parent.Active = true
                    parent.Selectable = true
                    parent.Draggable = true
                    Instance.new("UICorner", parent).CornerRadius = UDim.new(0, 8)
                    applyShimmerStroke(parent, 2)
                    local textLabel = Instance.new("TextLabel")
                    textLabel.Size = UDim2.new(1, 0, 0, 20)
                    textLabel.Position = UDim2.new(0, 0, 0, 5)
                    textLabel.BackgroundTransparency = 1
                    textLabel.Text = "MINZ | Ball Status"
                    textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                    textLabel.Font = Enum.Font.GothamBold
                    textLabel.TextSize = 14
                    textLabel.Parent = parent
                    local textLabel2 = Instance.new("TextLabel")
                    textLabel2.Size = UDim2.new(1, -10, 0, 25)
                    textLabel2.Position = UDim2.new(0, 5, 0, 25)
                    textLabel2.BackgroundTransparency = 1
                    textLabel2.Text = "Current: 0"
                    textLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
                    textLabel2.Font = Enum.Font.GothamBold
                    textLabel2.TextSize = 16
                    textLabel2.TextXAlignment = Enum.TextXAlignment.Left
                    textLabel2.Parent = parent
                    local textLabel3 = Instance.new("TextLabel")
                    textLabel3.Size = UDim2.new(1, -10, 0, 25)
                    textLabel3.Position = UDim2.new(0, 5, 0, 50)
                    textLabel3.BackgroundTransparency = 1
                    textLabel3.Text = "Peak: 0"
                    textLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
                    textLabel3.Font = Enum.Font.GothamBold
                    textLabel3.TextSize = 16
                    textLabel3.TextXAlignment = Enum.TextXAlignment.Left
                    textLabel3.Parent = parent
                    parent.Parent = aerisBallVelocityGUI
                    aerisBallVelocityGUI.Parent = coreGui
                    local properties = result6.__properties
                    properties.__ball_velocity_gui = {gui = aerisBallVelocityGUI, frame = parent, currentSpeedLabel = textLabel2, peakSpeedLabel = textLabel3}
                end
                result6.update_ball_velocity = function()
                    local result = not result6.__properties.__ball_velocity_enabled or not result6.__properties.__ball_velocity_gui
                    if not result then
                        result = result6.ball.get()
                        local result2 = not result
                        if not result2 then
                            result2 = result:GetFullName()
                            if result2 ~= result6.__properties.__last_ball_id then
                                result6.__properties.__peak_velocity = 0
                                result6.__properties.__last_ball_id = result2
                            end
                            local child = result:FindFirstChild("zoomies")
                            local magnitude = not child
                            local result3
                            if not magnitude then
                                magnitude = child.VectorVelocity.Magnitude
                                if magnitude > result6.__properties.__peak_velocity then
                                    result6.__properties.__peak_velocity = magnitude
                                end
                                result3 = Color3.fromRGB(210, 160, 255)
                                local result4, result5
                                if magnitude > 2000 then
                                    result4 = Color3.fromRGB(255, 80, 120)
                                else
                                    if magnitude > 1500 then
                                        result4 = Color3.fromRGB(255, 165, 0)
                                    else
                                        result4 = Color3.fromRGB(210, 160, 255)
                                        if result6.__properties.__peak_velocity > 2000 then
                                            result5 = Color3.fromRGB(255, 80, 120)
                                        else
                                            if result6.__properties.__peak_velocity > 1500 then
                                                result5 = Color3.fromRGB(255, 165, 0)
                                            else
                                                result6.__properties.__ball_velocity_gui.currentSpeedLabel.RichText = true
                                                result6.__properties.__ball_velocity_gui.currentSpeedLabel.Text = string.format("Current: <font color='#%02x%02x%02x'>%.1f</font>", math.floor(result3.R * 255), math.floor(result3.G * 255), math.floor(result3.B * 255), magnitude)
                                                result6.__properties.__ball_velocity_gui.peakSpeedLabel.RichText = true
                                                result6.__properties.__ball_velocity_gui.peakSpeedLabel.Text = string.format("Peak: <font color='#%02x%02x%02x'>%.1f</font>", math.floor(result4.R * 255), math.floor(result4.G * 255), math.floor(result4.B * 255), result6.__properties.__peak_velocity)
                                                return
                                            end
                                        end
                                        result6.__properties.__ball_velocity_gui.currentSpeedLabel.RichText = true
                                        result6.__properties.__ball_velocity_gui.currentSpeedLabel.Text = string.format("Current: <font color='#%02x%02x%02x'>%.1f</font>", math.floor(result3.R * 255), math.floor(result3.G * 255), math.floor(result3.B * 255), magnitude)
                                        result6.__properties.__ball_velocity_gui.peakSpeedLabel.RichText = true
                                        result6.__properties.__ball_velocity_gui.peakSpeedLabel.Text = string.format("Peak: <font color='#%02x%02x%02x'>%.1f</font>", math.floor(result5.R * 255), math.floor(result5.G * 255), math.floor(result5.B * 255), result6.__properties.__peak_velocity)
                                        return
                                    end
                                end
                                result3 = result4
                                result4 = Color3.fromRGB(210, 160, 255)
                                if result6.__properties.__peak_velocity > 2000 then
                                    result5 = Color3.fromRGB(255, 80, 120)
                                else
                                    if result6.__properties.__peak_velocity > 1500 then
                                        result5 = Color3.fromRGB(255, 165, 0)
                                    else
                                        result6.__properties.__ball_velocity_gui.currentSpeedLabel.RichText = true
                                        result6.__properties.__ball_velocity_gui.currentSpeedLabel.Text = string.format("Current: <font color='#%02x%02x%02x'>%.1f</font>", math.floor(result3.R * 255), math.floor(result3.G * 255), math.floor(result3.B * 255), magnitude)
                                        result6.__properties.__ball_velocity_gui.peakSpeedLabel.RichText = true
                                        result6.__properties.__ball_velocity_gui.peakSpeedLabel.Text = string.format("Peak: <font color='#%02x%02x%02x'>%.1f</font>", math.floor(result4.R * 255), math.floor(result4.G * 255), math.floor(result4.B * 255), result6.__properties.__peak_velocity)
                                        return
                                    end
                                end
                                result6.__properties.__ball_velocity_gui.currentSpeedLabel.RichText = true
                                result6.__properties.__ball_velocity_gui.currentSpeedLabel.Text = string.format("Current: <font color='#%02x%02x%02x'>%.1f</font>", math.floor(result3.R * 255), math.floor(result3.G * 255), math.floor(result3.B * 255), magnitude)
                                result6.__properties.__ball_velocity_gui.peakSpeedLabel.RichText = true
                                result6.__properties.__ball_velocity_gui.peakSpeedLabel.Text = string.format("Peak: <font color='#%02x%02x%02x'>%.1f</font>", math.floor(result5.R * 255), math.floor(result5.G * 255), math.floor(result5.B * 255), result6.__properties.__peak_velocity)
                                return
                            end
                        end
                        result6.__properties.__ball_velocity_gui.currentSpeedLabel.Text = "Current: 0"
                    end
                end
                local addToggle = result.AddToggle
                addToggle(result, "AerisBallVelocity", {
                    Title = "Show Ball Velocity",
                    Description = "Display ball velocity stats",
                    Default = false,
                    Callback = function(value)
                        result6.__properties.__ball_velocity_enabled = value
                        local notify, ballVelocity, result
                        if value then
                            result6.create_ball_velocity_gui()
                            notify = not result6.__properties.__connections.__ball_velocity
                            if notify then
                                notify = result6.__properties.__connections
                                local renderStepped = runService.RenderStepped
                                notify.__ball_velocity = renderStepped:Connect(result6.update_ball_velocity)
                            end
                            ballVelocity = windUI2
                            notify = ballVelocity.Notify
                            result = {Title = "Ball Stats", Content = "Activated"}
                        else
                            ballVelocity = result6.__properties
                            if ballVelocity.__ball_velocity_gui then
                                ballVelocity = result6.__properties.__ball_velocity_gui.gui
                                ballVelocity:Destroy()
                                result6.__properties.__ball_velocity_gui = nil
                            end
                            if result6.__properties.__connections.__ball_velocity then
                                ballVelocity = result6.__properties.__connections.__ball_velocity
                                ballVelocity:Disconnect()
                                result6.__properties.__connections.__ball_velocity = nil
                            end
                            result6.__properties.__peak_velocity = 0
                            result6.__properties.__last_ball_id = nil
                            ballVelocity = windUI2
                            notify = ballVelocity.Notify
                            result = {Title = "Ball Stats", Content = "Deactivated"}
                        end
                        result.Duration = 2
                        notify(ballVelocity, result)
                    end,
                })
                local aerisRealPing = Instance.new("ScreenGui", coreGui)
                aerisRealPing.Name = "AerisRealPing"
                aerisRealPing.ResetOnSpawn = false
                aerisRealPing.IgnoreGuiInset = true
                aerisRealPing.DisplayOrder = 999
                aerisRealPing.Enabled = false
                local frame = Instance.new("Frame", aerisRealPing)
                frame.Size = UDim2.new(0, 110, 0, 35)
                frame.Position = UDim2.new(0, 15, 0.88, 0)
                frame.BackgroundColor3 = Color3.fromRGB(40, 20, 68)
                frame.BackgroundTransparency = 0.3
                frame.BorderSizePixel = 0
                frame.Active = true
                frame.Draggable = true
                Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)
                applyShimmerStroke(frame, 1.5)
                local textLabel = Instance.new("TextLabel", frame)
                textLabel.Size = UDim2.new(1, 0, 1, 0)
                textLabel.Text = "Ping: 0ms"
                textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                textLabel.BackgroundTransparency = 1
                textLabel.Font = Enum.Font.GothamBold
                textLabel.TextSize = 14
                textLabel.TextXAlignment = Enum.TextXAlignment.Center
                local result2 = 0
                local addToggle2 = result.AddToggle
                addToggle2(result, "AerisShowPing", {
                    Title = "Show Real Ping",
                    Description = "Shows your current ping",
                    Default = false,
                    Callback = function(enabled)
                        aerisRealPing.Enabled = enabled
                        result2 = result2 + 1
                        local result = result2
                        local result3
                        if enabled then
                            result3 = windUI2
                            result3:Notify({Title = "Real Ping", Content = "Activated", Duration = 2})
                            task.spawn(function()
                                local result3, dataPing, result4
                                while true do
                                    result3 = aerisRealPing.Enabled and result2 == result
                                    if result3 then
                                        result3 = textLabel
                                        if result3 then
                                            dataPing = stats.Network.ServerStatsItem["Data Ping"]
                                            result3 = dataPing:GetValue()
                                            dataPing = Color3.fromRGB(190, 140, 255)
                                            if result3 > 150 then
                                                result4 = Color3.fromRGB(255, 165, 0)
                                            else
                                                if result3 > 300 then
                                                    result4 = Color3.fromRGB(255, 0, 0)
                                                else
                                                    textLabel.Text = string.format("Ping: <font color='#%02x%02x%02x'>%dms</font>", math.floor(dataPing.R * 255), math.floor(dataPing.G * 255), math.floor(dataPing.B * 255), result3)
                                                    textLabel.RichText = true
                                                    task.wait(0.5)
                                                    continue
                                                end
                                            end
                                            textLabel.Text = string.format("Ping: <font color='#%02x%02x%02x'>%dms</font>", math.floor(result4.R * 255), math.floor(result4.G * 255), math.floor(result4.B * 255), result3)
                                            textLabel.RichText = true
                                        end
                                        task.wait(0.5)
                                    else
                                        break
                                    end
                                end
                            end)
                        else
                            result3 = windUI2
                            result3:Notify({Title = "Real Ping", Content = "Deactivated", Duration = 2})
                        end
                    end,
                })
            end)();
            (function()
                local visuals = child2.Visuals
                local result = visuals:AddSection("Ball Visuals", "circle-dot")
                local result2 = {enabled = false, colorName = "Purple", fillTransparency = 0.35, targetColorChange = false}
                local result3 = {
                    Purple = Color3.fromRGB(165, 85, 255),
                    Red = Color3.fromRGB(255, 55, 75),
                    Cyan = Color3.fromRGB(50, 225, 255),
                    White = Color3.fromRGB(255, 255, 255),
                    Green = Color3.fromRGB(65, 240, 130),
                    Yellow = Color3.fromRGB(255, 220, 60),
                }
                local result4 = {}
                local connection = nil
                local function handler()
                    local name = not result2.targetColorChange
                    if not name then
                        name = player.Name
                        local result = {[1] = "Balls", [2] = "TrainingBalls"}
                        local result3, result4
                        result3, result4, result = ipairs(result)
                        result3, result4, result = resolveIterator(result3, result4, result)
                        local matched = false
                        local matched2, result5, child, result6, getChildren
                        for key, item in result3, result4, result do
                            result6 = workspace2
                            child = result6:FindFirstChild(item)
                            if child then
                                getChildren = child.GetChildren
                                result6, getChildren, result5 = ipairs(getChildren(child))
                                result6, getChildren, result5 = resolveIterator(result6, getChildren, result5)
                                matched2 = false
                                for key2, item2 in result6, getChildren, result5 do
                                    if item2:GetAttribute("realBall") == true and item2:GetAttribute("target") == name then
                                        matched2 = true
                                        break
                                    end
                                end
                                if matched2 then
                                    matched = true
                                    break
                                end
                            end
                        end
                        if matched then
                            return true
                        end
                    end
                    return false
                end
                local function handler2()
                    if handler() then
                        return Color3.fromRGB(255, 30, 50)
                    end
                    if result2.colorName ~= "Rainbow" then
                        return result3[result2.colorName] or result3.Purple
                    end
                    return Color3.fromHSV(os.clock() * 0.45 % 1, 0.9, 1)
                end
                local function handler3(key)
                    local result = key
                    local result2 = result4[result]
                    result4[result] = nil
                    if result2 and result and result.Parent then
                        local function handler()
                            local result3 = result
                            if result3:IsA("BasePart") and result2.color then
                                result.Color = result2.color
                            end
                            if result2.hl and result2.hl.Parent then
                                result2.hl.FillColor = result2.hlFillColor
                                result2.hl.OutlineColor = result2.hlOutlineColor
                                result2.hl.FillTransparency = result2.hlFillTr
                                if result2.hlOutlineTr ~= nil then
                                    result2.hl.OutlineTransparency = result2.hlOutlineTr
                                end
                                result2.hl.Enabled = result2.hlEnabled
                            end
                            if result2.trail and result2.trail.Parent and result2.trailColor then
                                result2.trail.Color = result2.trailColor
                            end
                        end
                        pcall(handler)
                    end
                end
                local function handler4(item, color)
                    local result = not item or not item.Parent or not item:IsA("BasePart")
                    if not result then
                        result = item:FindFirstChildOfClass("Highlight")
                        local result3 = item:FindFirstChild("ff") or item:FindFirstChildOfClass("Trail")
                        local result5 = result3
                        if result3 then
                            result5 = not result3:IsA("Trail")
                        end
                        if result5 then
                            result3 = item:FindFirstChildOfClass("Trail")
                        end
                        result5 = result4[item]
                        local parent = not result5
                        if parent then
                            local result6 = {color = item.Color, hl = result}
                            local color2 = result
                            if result then
                                color2 = result.FillColor
                            end
                            if not color2 then
                                color2 = nil
                            end
                            result6.hlFillColor = color2
                            color2 = result
                            if result then
                                color2 = result.OutlineColor
                            end
                            if not color2 then
                                color2 = nil
                            end
                            result6.hlOutlineColor = color2
                            color2 = result
                            if result then
                                color2 = result.FillTransparency
                            end
                            if not color2 then
                                color2 = nil
                            end
                            result6.hlFillTr = color2
                            color2 = result
                            if result then
                                color2 = result.OutlineTransparency
                            end
                            if not color2 then
                                color2 = nil
                            end
                            result6.hlOutlineTr = color2
                            color2 = result
                            if result then
                                color2 = result.Enabled
                            end
                            if not color2 then
                                color2 = nil
                            end
                            result6.hlEnabled = color2
                            result6.trail = result3
                            color2 = result3
                            if result3 then
                                color2 = result3.Color
                            end
                            if not color2 then
                                color2 = nil
                            end
                            result6.trailColor = color2
                            result4[item] = result6
                        else
                            parent = result
                            if result then
                                parent = not result5.hl
                            end
                            if parent then
                                result5.hl = result
                                result5.hlFillColor = result.FillColor
                                result5.hlOutlineColor = result.OutlineColor
                                result5.hlFillTr = result.FillTransparency
                                result5.hlOutlineTr = result.OutlineTransparency
                                result5.hlEnabled = result.Enabled
                            end
                        end
                        item.Color = color
                        parent = result
                        if result then
                            parent = result.Parent
                        end
                        if parent then
                            result.FillColor = color
                            result.OutlineColor = color
                            result.FillTransparency = result2.fillTransparency
                            result.OutlineTransparency = 0
                            result.Enabled = true
                        end
                        parent = result3
                        if result3 then
                            parent = result3.Parent
                        end
                        if parent then
                            result3.Color = ColorSequence.new(color)
                        end
                    end
                end
                local function handler5()
                    local result = result4
                    local result2, result3, result5 = pairs(result)
                    result2, result3, result5 = resolveIterator(result2, result3, result5)
                    for key, item in result2, result3, result5 do
                        if not key or not key.Parent then
                            result4[key] = nil
                        end
                    end
                    local result6 = handler2()
                    local result7 = {[1] = "Balls", [2] = "TrainingBalls"}
                    local result8, result9, result10 = ipairs(result7)
                    result8, result9, result10 = resolveIterator(result8, result9, result10)
                    local result11, child, result12, getChildren
                    for key2, item2 in result8, result9, result10 do
                        result12 = workspace2
                        child = result12:FindFirstChild(item2)
                        if child then
                            getChildren = child.GetChildren
                            result12, getChildren, result11 = ipairs(getChildren(child))
                            result12, getChildren, result11 = resolveIterator(result12, getChildren, result11)
                            for key3, item3 in result12, getChildren, result11 do
                                if item3:IsA("BasePart") and (item3:GetAttribute("realBall") == false or item3.Transparency < 1) then
                                    handler4(item3, result6)
                                end
                            end
                        end
                    end
                end
                local function handler6(value)
                    local result, renderStepped
                    if value then
                        if not connection then
                            renderStepped = runService.RenderStepped
                            connection = renderStepped:Connect(function()
                                if result2.enabled then
                                    handler5()
                                end
                            end)
                        end
                        handler5()
                    else
                        if connection then
                            renderStepped = function()
                                local connection2 = connection
                                connection2:Disconnect()
                            end
                            pcall(renderStepped)
                            connection = nil
                        end
                        renderStepped = result4
                        local result3
                        result, renderStepped, result3 = pairs(renderStepped)
                        result, renderStepped, result3 = resolveIterator(result, renderStepped, result3)
                        for key, item in result, renderStepped, result3 do
                            handler3(key)
                        end
                    end
                end
                local addToggle = result.AddToggle
                addToggle(result, "AerisBallHighlightEnabled", {
                    Title = "Ball Highlight",
                    Description = "Recolors visible balls, Highlights & trails in Workspace.Balls",
                    Default = false,
                    Callback = function(value)
                        result2.enabled = value
                        handler6(value)
                    end,
                })
                local addDropdown = result.AddDropdown
                local result5 = {Title = "Ball Highlight Color"}
                result5.Values = {
                    [1] = "Purple",
                    [2] = "Red",
                    [3] = "Cyan",
                    [4] = "White",
                    [5] = "Green",
                    [6] = "Yellow",
                    [7] = "Rainbow",
                }
                result5.Default = "Purple"
                result5.Multi = false
                result5.Callback = function(value)
                    result2.colorName = value
                    if result2.enabled then
                        handler5()
                    end
                end
                addDropdown(result, "AerisBallHighlightColor", result5)
                local addSlider = result.AddSlider
                addSlider(result, "AerisBallFillTransparency", {
                    Title = "Ball Fill Transparency",
                    Min = 0,
                    Max = 1,
                    Default = 0.35,
                    Step = 0.001,
                    Rounding = 3,
                    Callback = function(value)
                        result2.fillTransparency = value
                        if result2.enabled then
                            handler5()
                        end
                    end,
                })
                local addToggle2 = result.AddToggle
                addToggle2(result, "AerisBallTargetColorEnabled", {
                    Title = "Target Color Change",
                    Description = "Turns ball bright red when targeting you",
                    Default = false,
                    Callback = function(value)
                        result2.targetColorChange = value
                        if result2.enabled then
                            handler5()
                        end
                    end,
                })
            end)();
            (function()
                local lighting = nil
                local result = nil
                local visuals = child2.Visuals
                local result2 = visuals:AddSection("World & Skybox", "sun")
                local function handler()
                    if not lighting then
                        lighting = lookupGlobal("cloneref")(game:GetService("Lighting"))
                    end
                    if not result then
                        result = {
                            ClockTime = lighting.ClockTime,
                            Ambient = lighting.Ambient,
                            OutdoorAmbient = lighting.OutdoorAmbient,
                            ColorShift_Top = lighting.ColorShift_Top,
                            FogColor = lighting.FogColor,
                            FogStart = lighting.FogStart,
                            FogEnd = lighting.FogEnd,
                            Brightness = lighting.Brightness,
                            GlobalShadows = lighting.GlobalShadows,
                        }
                    end
                    return lighting, result
                end
                local result3 = {}
                local result4 = "Aeris Purple Night"
                result3[result4] = {
                    ClockTime = 22.5,
                    Ambient = Color3.fromRGB(48, 22, 82),
                    OutdoorAmbient = Color3.fromRGB(72, 34, 120),
                    ColorShift_Top = Color3.fromRGB(165, 95, 255),
                    FogColor = Color3.fromRGB(42, 18, 72),
                    Brightness = 1.6,
                }
                local result5 = "Midnight"
                result3[result5] = {
                    ClockTime = 0,
                    Ambient = Color3.fromRGB(18, 22, 42),
                    OutdoorAmbient = Color3.fromRGB(28, 34, 62),
                    ColorShift_Top = Color3.fromRGB(65, 95, 165),
                    FogColor = Color3.fromRGB(15, 18, 34),
                    Brightness = 1,
                }
                local result6 = "Fullbright"
                result3[result6] = {
                    ClockTime = 14,
                    Ambient = Color3.fromRGB(215, 215, 225),
                    OutdoorAmbient = Color3.fromRGB(215, 215, 225),
                    ColorShift_Top = Color3.fromRGB(255, 255, 255),
                    FogColor = Color3.fromRGB(220, 220, 235),
                    Brightness = 2.6,
                }
                local result7 = "Sunset"
                result3[result7] = {
                    ClockTime = 18.1,
                    Ambient = Color3.fromRGB(95, 48, 68),
                    OutdoorAmbient = Color3.fromRGB(135, 72, 78),
                    ColorShift_Top = Color3.fromRGB(255, 130, 85),
                    FogColor = Color3.fromRGB(185, 95, 110),
                    Brightness = 1.8,
                }
                local result8 = result3
                local result9 = "Default"
                local result10 = false
                local result11 = false
                local result12 = 0
                local result13 = false
                local result14 = 0
                local result15 = {}
                local result16 = {}
                local result17 = {}
                local result18 = {}
                local result19 = {}
                local function handler2(value, value2)
                    return math.abs(value.R - value2.R) + math.abs(value.G - value2.G) + math.abs(value.B - value2.B)
                end
                local function handler3()
                    local result, result2 = handler()
                    local result3 = result9 ~= "Default" and result8[result9] or nil
                    if not result3 or math.abs(result.ClockTime - result3.ClockTime) > 0.05 then
                        result2.ClockTime = result.ClockTime
                    end
                    if not result3 or handler2(result.Ambient, result3.Ambient) > 0.02 then
                        result2.Ambient = result.Ambient
                    end
                    if not result3 or handler2(result.OutdoorAmbient, result3.OutdoorAmbient) > 0.02 then
                        result2.OutdoorAmbient = result.OutdoorAmbient
                    end
                    if not result3 or handler2(result.ColorShift_Top, result3.ColorShift_Top) > 0.02 then
                        result2.ColorShift_Top = result.ColorShift_Top
                    end
                    if not result3 or handler2(result.FogColor, result3.FogColor) > 0.02 then
                        result2.FogColor = result.FogColor
                    end
                    if not result3 or math.abs(result.Brightness - result3.Brightness) > 0.05 then
                        result2.Brightness = result.Brightness
                    end
                    if result.FogEnd < 500000 then
                        result2.FogStart = result.FogStart
                        result2.FogEnd = result.FogEnd
                    end
                    if not result11 then
                        result2.GlobalShadows = result.GlobalShadows
                    end
                    local getChildren = result.GetChildren
                    local result4, result5, result6 = ipairs(getChildren(result))
                    result4, result5, result6 = resolveIterator(result4, result5, result6)
                    local result7
                    for key, item in result4, result5, result6 do
                        result7 = item
                        if item:IsA("Atmosphere") then
                            if item:GetAttribute("AerisOrigDensity") == nil and item.Density > 0 then
                                item:SetAttribute("AerisOrigDensity", item.Density)
                            end
                            if result7:GetAttribute("AerisOrigHaze") == nil and result7.Haze > 0 then
                                result7:SetAttribute("AerisOrigHaze", result7.Haze)
                            end
                        end
                    end
                end
                local function handler4()
                    local result2 = not lighting or not result
                    if not result2 then
                        result2 = result10
                        local getChildren
                        if result2 then
                            result2 = lighting.FogStart < 500000 or lighting.FogEnd < 500000
                            if not result2 then
                                local result3 = lighting
                                getChildren = result3.GetChildren
                                result2, getChildren, result3 = ipairs(getChildren(result3))
                                result2, getChildren, result3 = resolveIterator(result2, getChildren, result3)
                                local matched = false
                                for key, item in result2, getChildren, result3 do
                                    if item:IsA("Atmosphere") and (item.Density > 0.001 or item.Haze > 0.001) then
                                        matched = true
                                        break
                                    end
                                end
                                if not matched then
                                    if result9 ~= "Default" then
                                        result2 = result8[result9]
                                        if result2 and (math.abs(lighting.ClockTime - result2.ClockTime) > 0.05 or handler2(lighting.Ambient, result2.Ambient) > 0.02 or handler2(lighting.OutdoorAmbient, result2.OutdoorAmbient) > 0.02 or handler2(lighting.FogColor, result2.FogColor) > 0.02) then
                                            return true
                                        end
                                    end
                                    return false
                                end
                            end
                            return true
                        end
                        if result9 ~= "Default" then
                            result2 = result8[result9]
                            if result2 and (math.abs(lighting.ClockTime - result2.ClockTime) > 0.05 or handler2(lighting.Ambient, result2.Ambient) > 0.02 or handler2(lighting.OutdoorAmbient, result2.OutdoorAmbient) > 0.02 or handler2(lighting.FogColor, result2.FogColor) > 0.02) then
                                return true
                            end
                        end
                    end
                    return false
                end
                local function handler5()
                    local result = result13
                    if not result then
                        local result2
                        result, result2 = handler()
                        lookupGlobal("getgenv")().AerisHasCustomLighting = result9 ~= "Default" or result10 or result11
                        local aerisFinisherBackdropActive = lookupGlobal("getgenv")()._aerisFinisherBackdropActive
                        if not aerisFinisherBackdropActive then
                            result13 = true
                            aerisFinisherBackdropActive = result9 == "Default"
                            if aerisFinisherBackdropActive then
                                aerisFinisherBackdropActive = result2
                            end
                            if not aerisFinisherBackdropActive then
                                aerisFinisherBackdropActive = result8[result9]
                                if not aerisFinisherBackdropActive then
                                    aerisFinisherBackdropActive = result2
                                end
                            end
                            local function handler2()
                                result.ClockTime = aerisFinisherBackdropActive.ClockTime
                                result.Ambient = aerisFinisherBackdropActive.Ambient
                                result.OutdoorAmbient = aerisFinisherBackdropActive.OutdoorAmbient
                                result.ColorShift_Top = aerisFinisherBackdropActive.ColorShift_Top
                                result.FogColor = aerisFinisherBackdropActive.FogColor
                                result.Brightness = aerisFinisherBackdropActive.Brightness
                                result.FogStart = result10 and 1000000 or result2.FogStart
                                result.FogEnd = result10 and 1000000 or result2.FogEnd
                                result.GlobalShadows = result11 and false or result2.GlobalShadows
                                local result3 = result
                                local getChildren = result3.GetChildren
                                local result4, result5, result6 = ipairs(getChildren(result3))
                                result4, result5, result6 = resolveIterator(result4, result5, result6)
                                local result7, attribute, attribute2
                                for key, item in result4, result5, result6 do
                                    result7 = item
                                    attribute = item:IsA("Atmosphere")
                                    if attribute then
                                        attribute = result10
                                        if attribute then
                                            if item:GetAttribute("AerisOrigDensity") == nil then
                                                item:SetAttribute("AerisOrigDensity", item.Density)
                                            end
                                            if result7:GetAttribute("AerisOrigHaze") == nil then
                                                result7:SetAttribute("AerisOrigHaze", result7.Haze)
                                            end
                                            result7.Density = 0
                                            result7.Haze = 0
                                        else
                                            attribute = item:GetAttribute("AerisOrigDensity")
                                            attribute2 = item:GetAttribute("AerisOrigHaze")
                                            if builtinType(attribute) == "number" then
                                                item.Density = attribute
                                                item:SetAttribute("AerisOrigDensity", nil)
                                            end
                                            if builtinType(attribute2) == "number" then
                                                result7.Haze = attribute2
                                                result7:SetAttribute("AerisOrigHaze", nil)
                                            end
                                        end
                                    end
                                end
                            end
                            pcall(handler2)
                            result13 = false
                        end
                    end
                end
                lookupGlobal("getgenv")().AerisRestoreWorldLighting = handler5
                local function handler6()
                    return result9 ~= "Default" or result10
                end
                local function handler7()
                    result14 = result14 + 1
                    local result = result15
                    local result2, result3, result4 = ipairs(result)
                    result2, result3, result4 = resolveIterator(result2, result3, result4)
                    local handler
                    for key, item in result2, result3, result4 do
                        local value = item
                        handler = function()
                            local result = value
                            result:Disconnect()
                        end
                        pcall(handler)
                    end
                    table.clear(result15)
                    local result5 = result16
                    local result6, result7, result8 = pairs(result5)
                    result6, result7, result8 = resolveIterator(result6, result7, result8)
                    local handler2, result9, result10, result11
                    for key2, item2 in result6, result7, result8 do
                        result9 = key2
                        result10, handler, result11 = ipairs(item2)
                        result10, handler, result11 = resolveIterator(result10, handler, result11)
                        for key3, item3 in result10, handler, result11 do
                            local value2 = item3
                            handler2 = function()
                                local result = value2
                                result:Disconnect()
                            end
                            pcall(handler2)
                        end
                        result16[result9] = nil
                    end
                end
                local function handler8(item)
                    local result = item
                    local handler = not result
                    if not handler then
                        handler = not result:IsA("Atmosphere")
                    end
                    if not handler then
                        handler = result16[result]
                    end
                    if not handler then
                        handler = result10
                        if handler then
                            if result:GetAttribute("AerisOrigDensity") == nil then
                                result:SetAttribute("AerisOrigDensity", result.Density)
                            end
                            if result:GetAttribute("AerisOrigHaze") == nil then
                                result:SetAttribute("AerisOrigHaze", result.Haze)
                            end
                        end
                        handler = function(value)
                            if not result13 and not lookupGlobal("getgenv")()._aerisFinisherBackdropActive and result10 then
                                local result2
                                if value ~= "Density" or not (result.Density > 0.001) then
                                    if value == "Haze" and result.Haze > 0.001 then
                                        result2 = result
                                        result2:SetAttribute("AerisOrigHaze", result.Haze)
                                    end
                                else
                                    result2 = result
                                    result2:SetAttribute("AerisOrigDensity", result.Density)
                                end
                                if handler4() then
                                    handler5()
                                end
                            end
                        end
                        local result2 = result16
                        local result3 = result
                        local result4 = {}
                        local signal = result:GetPropertyChangedSignal("Density")
                        local connection = signal:Connect(function()
                            handler("Density")
                        end)
                        signal = result:GetPropertyChangedSignal("Haze")
                        local connect = signal.Connect
                        local function handler2()
                            handler("Haze")
                        end
                        local listValues = packArguments(connection, connect(signal, handler2))
                        for listIndex = 1, listValues.n do
                            result4[1 + listIndex - 1] = listValues[listIndex]
                        end
                        result2[result3] = result4
                    end
                end
                local function handler9()
                    local result = not handler6()
                    if result then
                        handler7()
                    else
                        local result2 = #result15
                        if not (result2 > 0) then
                            result = handler()
                            result2 = result14 + 1
                            result14 = result2
                            result2 = result14
                            local getChildren = result.GetChildren
                            local insert, result3
                            insert, getChildren, result3 = ipairs(getChildren(result))
                            insert, getChildren, result3 = resolveIterator(insert, getChildren, result3)
                            for key, item in insert, getChildren, result3 do
                                if item:IsA("Atmosphere") then
                                    handler8(item)
                                end
                            end
                            result3 = {
                                [1] = "ClockTime",
                                [2] = "Ambient",
                                [3] = "OutdoorAmbient",
                                [4] = "FogStart",
                                [5] = "FogEnd",
                                [6] = "FogColor",
                            }
                            insert, getChildren, result3 = ipairs(result3)
                            insert, getChildren, result3 = resolveIterator(insert, getChildren, result3)
                            local insert2, signal, result4
                            for key2, item2 in insert, getChildren, result3 do
                                insert2 = table.insert
                                result4 = result15
                                signal = result:GetPropertyChangedSignal(item2)
                                insert2(result4, signal:Connect(function()
                                    if not result13 and not lookupGlobal("getgenv")()._aerisFinisherBackdropActive and handler6() and handler4() then
                                        handler5()
                                    end
                                end))
                            end
                            insert = table.insert
                            getChildren = result15
                            local childAdded = result.ChildAdded
                            insert(getChildren, childAdded:Connect(function(value)
                                if handler6() then
                                    if value:IsA("Atmosphere") then
                                        handler8(value)
                                    end
                                    if value:IsA("Atmosphere") or value:IsA("Sky") then
                                        task.delay(0.15, function()
                                            if result14 == result2 and handler6() and not lookupGlobal("getgenv")()._aerisFinisherBackdropActive then
                                                handler3()
                                                handler5()
                                            end
                                        end)
                                    end
                                end
                            end))
                            insert = table.insert
                            getChildren = result15
                            childAdded = workspace2.ChildAdded
                            insert(getChildren, childAdded:Connect(function(value)
                                local name = not handler6()
                                if not name then
                                    name = value.Name
                                    if name ~= "Balls" and name ~= "TrainingBalls" and name ~= "Runtime" and name ~= "Alive" and name ~= "Dead" and (name == "Map" or value:IsA("Model") or value:IsA("Folder")) then
                                        task.delay(0.15, function()
                                            if result14 == result2 and handler6() and not lookupGlobal("getgenv")()._aerisFinisherBackdropActive then
                                                handler3()
                                                handler5()
                                            end
                                        end)
                                    end
                                end
                            end))
                            task.spawn(function()
                                local result
                                while true do
                                    if result14 ~= result2 or not handler6() then
                                        result = 45
                                        break
                                    end
                                    task.wait(0.5)
                                    if result14 == result2 and handler6() then
                                        if not result13 and not lookupGlobal("getgenv")()._aerisFinisherBackdropActive and handler4() then
                                            handler5()
                                        end
                                    else
                                        result = 28
                                        break
                                    end
                                end
                                if result == 28 then
                                end
                            end)
                        end
                    end
                end
                local function handler10(item)
                    local parent = item
                    local result, result2, players2
                    while true do
                        result2 = parent
                        if parent then
                            result2 = parent ~= workspace2
                        end
                        if result2 then
                            if parent.Name ~= "Runtime" and parent.Name ~= "Balls" and parent.Name ~= "TrainingBalls" and parent.Name ~= "Alive" then
                                if parent:IsA("Camera") then
                                    result = 28
                                    break
                                end
                                players2 = players
                                if players2:GetPlayerFromCharacter(parent) then
                                    result = 28
                                    break
                                end
                                parent = parent.Parent
                            else
                                result = 28
                                break
                            end
                        else
                            result = 45
                            break
                        end
                    end
                    if result == 28 then
                        return true
                    end
                    return false
                end
                local function handler11(value)
                    local result = value
                    result12 = result12 + 1
                    local result2 = result12
                    handler5()
                    task.spawn(function()
                        local result3 = result
                        local result4, parent, result5, result6, getDescendants, handler
                        if result3 then
                            result5 = workspace2
                            result3 = result5:FindFirstChild("Map") or workspace2
                            result5 = 0
                            getDescendants = result3.GetDescendants
                            result6, getDescendants, result4 = ipairs(getDescendants(result3))
                            result6, getDescendants, result4 = resolveIterator(result6, getDescendants, result4)
                            local handler2
                            for key, item in result6, getDescendants, result4 do
                                parent = item
                                handler = result12 ~= result2 or not result11
                                if handler then
                                    break
                                end
                                handler = not handler10(item)
                                if handler then
                                    handler = item:IsA("BasePart")
                                    if handler then
                                        if not result17[item] then
                                            result17[item] = {Material = item.Material, CastShadow = item.CastShadow}
                                        end
                                        handler = pcall
                                        local parent2 = parent
                                        handler2 = function()
                                            parent2.Material = Enum.Material.SmoothPlastic
                                            parent2.CastShadow = false
                                        end
                                    else
                                        handler = item:IsA("Decal") or item:IsA("Texture")
                                        if handler then
                                            if result18[item] == nil then
                                                result18[item] = item.Transparency
                                            end
                                            handler = pcall
                                            local parent3 = parent
                                            handler2 = function()
                                                parent3.Transparency = 1
                                            end
                                        else
                                            handler = item:IsA("ParticleEmitter") or item:IsA("Trail") or item:IsA("Beam") or item:IsA("Fire") or item:IsA("Smoke") or item:IsA("Sparkles")
                                            if handler then
                                                if result19[item] == nil then
                                                    result19[item] = item.Enabled
                                                end
                                                handler = pcall
                                                local parent4 = parent
                                                handler2 = function()
                                                    parent4.Enabled = false
                                                end
                                            else
                                                handler = result5 + 1
                                                result5 = handler
                                                if handler % 250 == 0 then
                                                    task.wait()
                                                end
                                                continue
                                            end
                                        end
                                    end
                                    handler(handler2)
                                end
                                handler = result5 + 1
                                result5 = handler
                                if handler % 250 == 0 then
                                    task.wait()
                                end
                            end
                        else
                            result3 = 0
                            result6 = result17
                            result5, result6, getDescendants = pairs(result6)
                            result5, result6, getDescendants = resolveIterator(result5, result6, getDescendants)
                            local matched = false
                            local result7
                            for key2, item2 in result5, result6, getDescendants do
                                result4 = key2
                                result7 = item2
                                parent = result12 ~= result2
                                if parent then
                                    matched = true
                                    break
                                end
                                parent = key2
                                if key2 then
                                    parent = key2.Parent
                                end
                                if parent then
                                    local value, value2 = result4, result7
                                    handler = function()
                                        value.Material = value2.Material
                                        value.CastShadow = value2.CastShadow
                                    end
                                    pcall(handler)
                                end
                                result17[result4] = nil
                                parent = result3 + 1
                                result3 = parent
                                if parent % 250 == 0 then
                                    task.wait()
                                end
                            end
                            if not matched then
                                result6 = result18
                                result5, result6, getDescendants = pairs(result6)
                                result5, result6, getDescendants = resolveIterator(result5, result6, getDescendants)
                                local matched2 = false
                                for key3, item3 in result5, result6, getDescendants do
                                    result4 = key3
                                    result7 = item3
                                    parent = result12 ~= result2
                                    if parent then
                                        matched2 = true
                                        break
                                    end
                                    parent = key3
                                    if key3 then
                                        parent = key3.Parent
                                    end
                                    if parent then
                                        local value3, value4 = result4, result7
                                        handler = function()
                                            value3.Transparency = value4
                                        end
                                        pcall(handler)
                                    end
                                    result18[result4] = nil
                                end
                                if not matched2 then
                                    result6 = result19
                                    result5, result6, getDescendants = pairs(result6)
                                    result5, result6, getDescendants = resolveIterator(result5, result6, getDescendants)
                                    for key4, item4 in result5, result6, getDescendants do
                                        result4 = key4
                                        result7 = item4
                                        parent = result12 ~= result2
                                        if parent then
                                            break
                                        end
                                        parent = key4
                                        if key4 then
                                            parent = key4.Parent
                                        end
                                        if parent then
                                            local value5, enabled = result4, result7
                                            handler = function()
                                                value5.Enabled = enabled
                                            end
                                            pcall(handler)
                                        end
                                        result19[result4] = nil
                                    end
                                end
                            end
                        end
                    end)
                end
                local addDropdown = result2.AddDropdown
                local result20 = {Title = "World Theme"}
                result20.Values = {[1] = "Default", [2] = "Aeris Purple Night", [3] = "Midnight", [4] = "Fullbright", [5] = "Sunset"}
                result20.Default = "Default"
                result20.Multi = false
                result20.Callback = function(value)
                    result9 = value
                    handler5()
                    handler9()
                end
                addDropdown(result2, "AerisWorldTheme", result20)
                local addToggle = result2.AddToggle
                addToggle(result2, "AerisNoFog", {
                    Title = "No Fog",
                    Description = "Removes map fog & Atmosphere haze/density (restores original on disable)",
                    Default = false,
                    Callback = function(value)
                        result10 = value == true
                        handler5()
                        handler9()
                    end,
                })
                local addToggle2 = result2.AddToggle
                addToggle2(result2, "AerisSoftFPSBoost", {
                    Title = "Soft FPS Boost",
                    Description = "Optimizes map lighting, materials & map particles (keeps explosions working)",
                    Default = false,
                    Callback = function(value)
                        result11 = value
                        handler11(value)
                    end,
                })
            end)();
            (function()
                local visuals = child2.Visuals
                local result = visuals:AddSection("Parry Visualizer", "target")
                local result2 = {
                    Purple = Color3.fromRGB(165, 85, 255),
                    Cyan = Color3.fromRGB(50, 225, 255),
                    White = Color3.fromRGB(255, 255, 255),
                    Green = Color3.fromRGB(65, 240, 130),
                    Pink = Color3.fromRGB(255, 95, 195),
                    Yellow = Color3.fromRGB(255, 220, 60),
                }
                local result3 = Color3.fromRGB(255, 65, 95)
                local result4 = 36
                local result5 = {enabled = false, colorName = "Purple", redFlash = true, transparency = 0.2}
                local result7 = {}
                local result8 = {}
                local connection = nil
                local result9 = 15
                local color = result2.Purple
                local result10 = false
                local result11 = nil
                local function handler()
                    if result5.colorName ~= "Rainbow" then
                        return result2[result5.colorName] or result2.Purple
                    end
                    return Color3.fromHSV(os.clock() * 0.45 % 1, 0.9, 1)
                end
                local function handler2()
                    local result = result7
                    local result2, result3, result4 = ipairs(result)
                    result2, result3, result4 = resolveIterator(result2, result3, result4)
                    local handler
                    for key, item in result2, result3, result4 do
                        local value = item
                        handler = function()
                            value.Visible = false
                        end
                        pcall(handler)
                    end
                end
                local function handler3()
                    local handler
                    if connection then
                        handler = function()
                            local connection2 = connection
                            connection2:Disconnect()
                        end
                        pcall(handler)
                        connection = nil
                    end
                    local result = result7
                    local result2, result3, result4 = ipairs(result)
                    result2, result3, result4 = resolveIterator(result2, result3, result4)
                    local handler2
                    for key, item in result2, result3, result4 do
                        local value = item
                        handler2 = function()
                            value.Visible = false
                            local result
                            if value.Remove then
                                result = value
                                result:Remove()
                            else
                                if value.Destroy then
                                    result = value
                                    result:Destroy()
                                end
                            end
                        end
                        pcall(handler2)
                    end
                    table.clear(result7)
                    table.clear(result8)
                end
                local function createDrawing()
                    local result = #result7
                    local new = result4
                    if result ~= new then
                        handler3()
                        new = lookupGlobal("Drawing")
                        local result2 = builtinType(new) == "table"
                        if not result2 then
                            new = lookupGlobal("Drawing")
                            result2 = builtinType(new) == "userdata"
                        end
                        if result2 then
                            new = lookupGlobal("Drawing").new
                            result2 = builtinType(new) == "function"
                        end
                        result = not result2
                        if not result then
                            new = result4
                            result = 0
                            new = tonumber(new)
                            local new2, result3, result6, success, handler
                            while true do
                                result6 = result + 1
                                if result6 <= new then
                                    result = result6
                                    new2 = lookupGlobal("Drawing").new
                                    success, new2 = pcall(new2, "Line")
                                    if success and new2 then
                                        local value = new2
                                        handler = function()
                                            value.Thickness = 2.5
                                            value.Color = color
                                            value.Transparency = math.clamp(1 - result5.transparency, 0.05, 1)
                                            value.Visible = false
                                        end
                                        pcall(handler)
                                        result7[result6] = new2
                                    else
                                        result3 = 43
                                        break
                                    end
                                else
                                    result3 = 5
                                    break
                                end
                            end
                            if result3 == 5 then
                                return true
                            end
                            handler3()
                        end
                        return false
                    end
                    return true
                end
                local function handler4()
                    local result = 15
                    local result2 = false
                    local name = player.Name
                    local result3 = nil
                    local huge = math.huge
                    local character = player.Character
                    local result4 = character
                    if character then
                        result4 = character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart
                    end
                    local result5 = {[1] = "Balls", [2] = "TrainingBalls"}
                    local child, assemblyLinearVelocity, magnitude = ipairs(result5)
                    child, assemblyLinearVelocity, magnitude = resolveIterator(child, assemblyLinearVelocity, magnitude)
                    local matched = false
                    local matched2, child2, result7, getChildren, result8, result9, magnitude2
                    for key, item in child, assemblyLinearVelocity, magnitude do
                        result7 = workspace2
                        child2 = result7:FindFirstChild(item)
                        if child2 then
                            getChildren = child2.GetChildren
                            result7, getChildren, result8 = ipairs(getChildren(child2))
                            result7, getChildren, result8 = resolveIterator(result7, getChildren, result8)
                            matched2 = false
                            for key2, item2 in result7, getChildren, result8 do
                                result9 = item2
                                magnitude2 = item2:IsA("BasePart") and item2:GetAttribute("realBall") == true
                                if magnitude2 then
                                    if item2:GetAttribute("target") ~= name then
                                        if result4 then
                                            magnitude2 = (item2.Position - result4.Position).Magnitude
                                            if magnitude2 < huge then
                                                huge = magnitude2
                                                result3 = item2
                                            end
                                        else
                                            if not result3 then
                                                result3 = item2
                                            end
                                        end
                                    else
                                        matched2 = true
                                        break
                                    end
                                end
                            end
                            if matched2 then
                                result2 = true
                                result3 = result9
                            end
                        end
                        if result2 then
                            matched = true
                            break
                        end
                    end
                    if matched then
                    end
                    if result3 then
                        child = result3:FindFirstChild("zoomies")
                        assemblyLinearVelocity = child
                        if child then
                            assemblyLinearVelocity = child.VectorVelocity
                        end
                        if not assemblyLinearVelocity then
                            assemblyLinearVelocity = result3.AssemblyLinearVelocity
                        end
                        magnitude = assemblyLinearVelocity
                        if assemblyLinearVelocity then
                            magnitude = assemblyLinearVelocity.Magnitude
                        end
                        if not magnitude then
                            magnitude = 0
                        end
                        local function handler()
                            local dataPing = stats.Network.ServerStatsItem["Data Ping"]
                            return dataPing:GetValue()
                        end
                        local success
                        success, handler = pcall(handler)
                        result7 = success
                        if success then
                            result7 = builtinType(handler) == "number"
                        end
                        if result7 then
                            result7 = handler
                        end
                        if not result7 then
                            result7 = 50
                        end
                        child2 = result7 / 10
                        result7 = math.clamp(child2 / 10, 5, 17)
                        getChildren = math.min(math.max(magnitude - 9.5, 0), 650)
                        result8 = result6 and result6.__properties and result6.__properties.__divisor_multiplier or 1.1
                        local result10 = (2.4 + getChildren * 0.002) * result8
                        result9 = result7 + math.max(magnitude / result10, 9.5)
                        result = math.clamp(result9, 5, 250)
                    end
                    return result, result2
                end
                local function handler6(value)
                    local currentCamera = not result5.enabled or #result7 == 0
                    if not currentCamera then
                        currentCamera = workspace2.CurrentCamera
                        local character = player.Character
                        local result = character
                        if character then
                            result = character:FindFirstChildOfClass("Humanoid")
                        end
                        local result2 = character
                        if character then
                            result2 = character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart
                        end
                        local clamp = workspace2
                        local child = clamp:FindFirstChild("Dead")
                        clamp = not currentCamera or not character or not character.Parent or not result or result.Health <= 0 or not result2
                        if not clamp then
                            clamp = child
                            if child then
                                clamp = character.Parent == child
                            end
                        end
                        if clamp then
                            handler2()
                        else
                            clamp = math.clamp
                            local result6 = value
                            if not value then
                                result6 = 0.016
                            end
                            clamp = clamp(result6 * 14, 0.08, 1)
                            local result10, result12 = handler4()
                            result9 = result9 + (result10 - result9) * clamp
                            local result13 = {[1] = character}
                            local result14 = {[1] = "Alive", [2] = "Dead", [3] = "Runtime"}
                            local position
                            result6, position, result14 = ipairs(result14)
                            result6, position, result14 = resolveIterator(result6, position, result14)
                            local child2, clamp2
                            for key, item in result6, position, result14 do
                                clamp2 = workspace2
                                child2 = clamp2:FindFirstChild(item)
                                if child2 then
                                    table.insert(result13, child2)
                                end
                            end
                            table.insert(result13, currentCamera)
                            if not result11 then
                                result11 = RaycastParams.new()
                                result11.FilterType = Enum.RaycastFilterType.Exclude
                            end
                            result11.FilterDescendantsInstances = result13
                            position = workspace2
                            result6 = position:Raycast(result2.Position, Vector3.new(0, -60, 0), result11)
                            position = result6
                            if result6 then
                                position = result6.Position
                            end
                            if position then
                                position = result6.Position.Y + 0.08
                            end
                            if not position then
                                position = result2.Position.Y - 2.9
                            end
                            result14 = result5.redFlash and result12 and result3 or handler()
                            local x = color
                            local lerp = x.Lerp
                            child2 = result14
                            clamp2 = math.clamp
                            local result15 = value
                            if not value then
                                result15 = 0.016
                            end
                            color = lerp(x, child2, clamp2(result15 * 16, 0.12, 1))
                            lerp = math.clamp(1 - result5.transparency, 0.05, 1)
                            x = result2.Position.X
                            child2 = result2.Position.Z
                            clamp2 = math.pi * 2
                            local result16 = result4
                            local result17 = 0
                            result16 = tonumber(result16)
                            local result18, result19
                            for index = result17 + 1, result16 do
                                result18 = (index - 1) * (clamp2 / result4)
                                result19 = Vector3.new(x + math.cos(result18) * result9, position, child2 + math.sin(result18) * result9)
                                result8[index] = currentCamera:WorldToViewportPoint(result19)
                            end
                            result16 = result4
                            result17 = 0
                            result16 = tonumber(result16)
                            local result20, result21
                            for index2 = result17 + 1, result16 do
                                result18 = result7[index2]
                                result19 = result8[index2]
                                result20 = result8[index2 % result4 + 1]
                                result21 = result19
                                if result19 then
                                    result21 = result20
                                end
                                if result21 then
                                    result21 = result19.Z > 0.1
                                end
                                if result21 then
                                    result21 = result20.Z > 0.1
                                end
                                if result21 then
                                    result18.From = Vector2.new(result19.X, result19.Y)
                                    result18.To = Vector2.new(result20.X, result20.Y)
                                    result18.Color = color
                                    result18.Transparency = lerp
                                    result18.Visible = true
                                else
                                    result18.Visible = false
                                end
                            end
                        end
                    end
                end
                local result12 = "AerisParryVisualizerEnabled"
                local function handler7(value)
                    if not result10 then
                        result5.enabled = value == true
                        if result5.enabled then
                            color = handler()
                            local renderStepped
                            if createDrawing() then
                                if not connection then
                                    renderStepped = runService.RenderStepped
                                    connection = renderStepped:Connect(function(value)
                                        handler6(value)
                                    end)
                                end
                            else
                                result5.enabled = false
                                result10 = true
                                task.defer(function()
                                    local result = handler5
                                    local result2 = result12
                                    pcall(result, result2, false)
                                    result10 = false
                                end)
                                renderStepped = windUI
                                renderStepped:Notify({Title = "Parry Visualizer", Content = "Drawing.new is unavailable on this executor!", Duration = 3.5})
                            end
                        else
                            handler3()
                        end
                    end
                end
                local addToggle = result.AddToggle
                addToggle(result, "AerisParryVisualizerEnabled", {
                    Title = "Parry Range Ring",
                    Description = "Draws dynamic auto-parry range ring under your character (Drawing API)",
                    Default = false,
                    Callback = function(value)
                        handler7(value)
                    end,
                })
                local addDropdown = result.AddDropdown
                local result13 = {Title = "Ring Color"}
                result13.Values = {
                    [1] = "Purple",
                    [2] = "Cyan",
                    [3] = "White",
                    [4] = "Green",
                    [5] = "Pink",
                    [6] = "Yellow",
                    [7] = "Rainbow",
                }
                result13.Default = "Purple"
                result13.Multi = false
                result13.Callback = function(value)
                    result5.colorName = value
                    if not result5.redFlash then
                        color = handler()
                    end
                end
                addDropdown(result, "AerisParryRingColor", result13)
                local addToggle2 = result.AddToggle
                addToggle2(result, "AerisParryRingRedFlash", {
                    Title = "Target Red Flash",
                    Description = "Smoothly flashes the ring red while the ball targets you",
                    Default = true,
                    Callback = function(value)
                        result5.redFlash = value == true
                    end,
                })
                local addSlider = result.AddSlider
                addSlider(result, "AerisParryRingTransparency", {
                    Title = "Ring Transparency",
                    Min = 0,
                    Max = 0.9,
                    Default = 0.2,
                    Step = 0.01,
                    Rounding = 2,
                    Callback = function(value)
                        result5.transparency = value
                        local result = math.clamp(1 - value, 0.05, 1)
                        local result2 = result7
                        local result3, result4, result6 = ipairs(result2)
                        result3, result4, result6 = resolveIterator(result3, result4, result6)
                        local handler
                        for key, item in result3, result4, result6 do
                            local value2 = item
                            handler = function()
                                value2.Transparency = result
                            end
                            pcall(handler)
                        end
                    end,
                })
            end)();
            (function(value, value2, value3, value4, value5, value6)
                return function()
                    local result = {
                        initialized = false,
                        swordsList = {},
                        swordsSet = {},
                        swordsLowerMap = {},
                        swordDisplayToId = {},
                        explosionsList = {},
                        explosionsSet = {},
                        explosionsLowerMap = {},
                        explosionDisplayToId = {},
                        swordsMod = nil,
                        explosionsMod = nil,
                        swordsInst = nil,
                        explosionsInst = nil,
                    }
                    local function handler(value, value2)
                        if builtinType(value) == "string" and value ~= "" then
                            if not result.swordsSet[value] then
                                result.swordsSet[value] = true
                                result.swordsLowerMap[string.lower(value)] = value
                                table.insert(result.swordsList, value)
                            end
                            if builtinType(value2) == "string" and value2 ~= "" then
                                result.swordDisplayToId[string.lower(value2)] = value
                            end
                        end
                    end
                    local function handler2(value, value2)
                        if builtinType(value) == "string" and value ~= "" then
                            if not result.explosionsSet[value] then
                                result.explosionsSet[value] = true
                                result.explosionsLowerMap[string.lower(value)] = value
                                table.insert(result.explosionsList, value)
                            end
                            if builtinType(value2) == "string" and value2 ~= "" then
                                result.explosionDisplayToId[string.lower(value2)] = value
                            end
                        end
                    end
                    local function handler3(value, child, value2, handler)
                        local success = builtinType(value)
                        local success2, success3, name, name2, result, result2, getupvalues, result3
                        if success == "table" then
                            getupvalues = {
                                [1] = "GetAll",
                                [2] = "GetAllSwords",
                                [3] = "GetSwords",
                                [4] = "GetAllExplosions",
                                [5] = "GetExplosions",
                            }
                            result2, success, getupvalues = ipairs(getupvalues)
                            result2, success, getupvalues = resolveIterator(result2, success, getupvalues)
                            local result4, result5, result6, result7
                            for key, item in result2, success, getupvalues do
                                success2 = builtinRawget(value, item)
                                success3 = builtinType(success2) == "function"
                                if success3 then
                                    success3, name = pcall(success2, value)
                                    name2 = success3
                                    if success3 then
                                        name2 = builtinType(name) == "table"
                                    end
                                    if name2 then
                                        name2, result, result4 = pairs(name)
                                        name2, result, result4 = resolveIterator(name2, result, result4)
                                        for key2, item2 in name2, result, result4 do
                                            result6 = builtinType(key2)
                                            if result6 ~= "string" then
                                                result6 = builtinType(item2)
                                                if result6 ~= "string" then
                                                    result5 = builtinType(item2) == "table" and (item2.Name or item2.Id)
                                                    if result5 then
                                                        handler(tostring(item2.Id or item2.Name), tostring(item2.DisplayName or item2.Name or item2.Id))
                                                        continue
                                                    end
                                                    continue
                                                end
                                                result5 = handler
                                                result6 = item2
                                                result7 = item2
                                            else
                                                result5 = handler
                                                result6 = key2
                                                result7 = builtinType(item2) == "table" and (item2.DisplayName or item2.Name) or key2
                                            end
                                            result5(result6, result7)
                                        end
                                    end
                                end
                            end
                            result2, success, getupvalues = pairs(value)
                            result2, success, getupvalues = resolveIterator(result2, success, getupvalues)
                            for key3, item3 in result2, success, getupvalues do
                                success2 = builtinType(key3) == "string" and builtinType(item3) ~= "function" and key3:sub(1, 1) ~= "_"
                                if success2 then
                                    success3 = builtinType(item3)
                                    if success3 ~= "table" then
                                        success2 = typeof(item3) == "Instance"
                                        if success2 then
                                            success2 = handler
                                            success3 = key3
                                            name = item3.Name
                                        else
                                            continue
                                        end
                                    else
                                        success2 = item3.Name or item3.DisplayName or item3.SlashName or item3.Id
                                        if success2 then
                                            success2 = handler
                                            success3 = key3
                                            name = item3.DisplayName or item3.Name or key3
                                        else
                                            success2 = key3 == "Instances" or key3 == "Data" or key3 == "Cache" or key3 == "Items"
                                            if success2 then
                                                success2, success3, name = pairs(item3)
                                                success2, success3, name = resolveIterator(success2, success3, name)
                                                for key4, item4 in success2, success3, name do
                                                    if builtinType(key4) == "string" and builtinType(item4) ~= "function" then
                                                        handler(key4, builtinType(item4) == "table" and (item4.DisplayName or item4.Name) or key4)
                                                    end
                                                end
                                                continue
                                            end
                                            continue
                                        end
                                    end
                                    success2(success3, name)
                                end
                            end
                            result2 = builtinRawget(value, value2)
                            success = builtinType(result2) == "function" and lookupGlobal("debug") and lookupGlobal("debug").getupvalues
                            local result8, result9, result10
                            if success then
                                getupvalues = lookupGlobal("debug").getupvalues
                                success, getupvalues = pcall(getupvalues, result2)
                                result10 = success
                                if success then
                                    result10 = builtinType(getupvalues) == "table"
                                end
                                if result10 then
                                    result10, result3, success2 = pairs(getupvalues)
                                    result10, result3, success2 = resolveIterator(result10, result3, success2)
                                    for key5, item5 in result10, result3, success2 do
                                        name2 = builtinType(item5) == "table"
                                        if name2 then
                                            name2, result = builtinNext(item5)
                                            result4 = builtinType(name2) == "string" and (builtinType(result) == "table" or typeof(result) == "Instance")
                                            if result4 then
                                                result4, result8, result9 = pairs(item5)
                                                result4, result8, result9 = resolveIterator(result4, result8, result9)
                                                for key6, item6 in result4, result8, result9 do
                                                    if builtinType(key6) == "string" and builtinType(item6) ~= "function" then
                                                        handler(key6, builtinType(item6) == "table" and (item6.DisplayName or item6.Name) or key6)
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                        if child then
                            success = child.GetChildren
                            result2, success, getupvalues = ipairs(success(child))
                            result2, success, getupvalues = resolveIterator(result2, success, getupvalues)
                            for key7, item7 in result2, success, getupvalues do
                                result3 = item7
                                success2 = not item7:IsA("ModuleScript")
                                if success2 then
                                    handler(item7.Name, item7:GetAttribute("DisplayName") or item7.Name)
                                else
                                    success2 = builtinType(value) == "table"
                                    if success2 then
                                        name = value[value2]
                                        success2 = builtinType(name) == "function"
                                    end
                                    if success2 then
                                        success3 = value[value2]
                                        name2 = result3.Name
                                        success2, success3 = pcall(success3, value, name2)
                                        name = success2
                                        if success2 then
                                            name = success3 ~= nil
                                        end
                                        if name then
                                            handler(result3.Name, builtinType(success3) == "table" and (success3.DisplayName or success3.Name) or result3.Name)
                                        end
                                    end
                                end
                            end
                        end
                    end
                    local function handler4(value2)
                        local child = result.initialized and not value2
                        if not child then
                            result.initialized = true
                            value()
                            local child2 = replicatedStorage
                            child = child2:FindFirstChild("Shared")
                            child2 = child
                            if child then
                                child2 = child:FindFirstChild("ReplicatedInstances")
                            end
                            local child3 = child2
                            if child2 then
                                child3 = child2:FindFirstChild("Swords")
                            end
                            local child4 = child2
                            if child2 then
                                child4 = child2:FindFirstChild("Explosions")
                            end
                            result.swordsInst = child3
                            result.explosionsInst = child4
                            local result2 = child3
                            if child3 then
                                result2 = safeRequire(child3)
                            end
                            local result3 = child4
                            if child4 then
                                result3 = safeRequire(child4)
                            end
                            result.swordsMod = builtinType(result2) == "table" and result2 or nil
                            result.explosionsMod = builtinType(result3) == "table" and result3 or nil
                            handler3(result.swordsMod, child3, "GetSword", handler)
                            handler3(result.explosionsMod, child4, "GetExplosion", handler2)
                            local child5 = result73
                            local child6
                            if child5 then
                                child6 = result73.OwnedBases
                                child5 = builtinType(child6) == "table"
                            end
                            local child7
                            if child5 then
                                child6 = result73.OwnedBases.Sword
                                child7 = builtinType(child6)
                                if child7 == "table" then
                                    child7 = result73.OwnedBases.Sword
                                    child5, child7, child6 = pairs(child7)
                                    child5, child7, child6 = resolveIterator(child5, child7, child6)
                                    for key, item in child5, child7, child6 do
                                        handler(tostring(key), tostring(key))
                                    end
                                end
                                child6 = result73.OwnedBases.Explosion
                                child7 = builtinType(child6)
                                if child7 == "table" then
                                    child7 = result73.OwnedBases.Explosion
                                    child5, child7, child6 = pairs(child7)
                                    child5, child7, child6 = resolveIterator(child5, child7, child6)
                                    for key2, item2 in child5, child7, child6 do
                                        handler2(tostring(key2), tostring(key2))
                                    end
                                end
                            end
                            child5 = result81
                            if child5 then
                                child6 = result81.Sword
                                child7 = builtinType(child6)
                                if child7 == "table" then
                                    child7 = result81.Sword
                                    child5, child7, child6 = pairs(child7)
                                    child5, child7, child6 = resolveIterator(child5, child7, child6)
                                    for key3, item3 in child5, child7, child6 do
                                        handler(tostring(key3), builtinType(item3) == "table" and item3.DisplayName or tostring(key3))
                                    end
                                end
                                child6 = result81.Explosion
                                child7 = builtinType(child6)
                                if child7 == "table" then
                                    child7 = result81.Explosion
                                    child5, child7, child6 = pairs(child7)
                                    child5, child7, child6 = resolveIterator(child5, child7, child6)
                                    for key4, item4 in child5, child7, child6 do
                                        handler2(tostring(key4), builtinType(item4) == "table" and item4.DisplayName or tostring(key4))
                                    end
                                end
                            end
                            child7 = replicatedStorage
                            child5 = child7:FindFirstChild("Misc")
                            local getChildren, getChildren2, result4
                            if child5 then
                                child7 = child5:FindFirstChild("Swords")
                                if child7 then
                                    getChildren = child7.GetChildren
                                    child6, getChildren, getChildren2 = ipairs(getChildren(child7))
                                    child6, getChildren, getChildren2 = resolveIterator(child6, getChildren, getChildren2)
                                    for key5, item5 in child6, getChildren, getChildren2 do
                                        handler(item5.Name, item5:GetAttribute("DisplayName") or item5.Name)
                                    end
                                end
                                child6 = child5:FindFirstChild("Explosions")
                                if child6 then
                                    getChildren2 = child6.GetChildren
                                    getChildren, getChildren2, result4 = ipairs(getChildren2(child6))
                                    getChildren, getChildren2, result4 = resolveIterator(getChildren, getChildren2, result4)
                                    for key6, item6 in getChildren, getChildren2, result4 do
                                        handler2(item6.Name, item6:GetAttribute("DisplayName") or item6.Name)
                                    end
                                end
                            end
                        end
                    end
                    local function handler6(value)
                        local result2 = builtinType(value) ~= "string" or value == ""
                        if not result2 then
                            local success = result.swordsSet
                            if not success[value] then
                                result2 = string.lower(value)
                                local swordDisplayToId = result.swordsLowerMap
                                if swordDisplayToId[result2] then
                                    swordDisplayToId = result.swordsLowerMap
                                else
                                    swordDisplayToId = result.swordDisplayToId
                                    if swordDisplayToId[result2] then
                                        swordDisplayToId = result.swordDisplayToId
                                    else
                                        success = result.swordsMod
                                        local getSword
                                        if success then
                                            getSword = result.swordsMod.GetSword
                                            success = builtinType(getSword) == "function"
                                        end
                                        if success then
                                            swordDisplayToId = result.swordsMod.GetSword
                                            getSword = result.swordsMod
                                            success, swordDisplayToId = pcall(swordDisplayToId, getSword, value)
                                            getSword = success
                                            if success then
                                                getSword = swordDisplayToId ~= nil
                                            end
                                            if getSword then
                                                handler(value, builtinType(swordDisplayToId) == "table" and (swordDisplayToId.DisplayName or swordDisplayToId.Name) or value)
                                                return value
                                            end
                                        end
                                        success = result.swordsInst
                                        if success then
                                            swordDisplayToId = result.swordsInst
                                            success = swordDisplayToId:FindFirstChild(value)
                                        end
                                        if success then
                                            handler(value, value)
                                            return value
                                        end
                                        return nil
                                    end
                                end
                                return swordDisplayToId[result2]
                            end
                            return value
                        end
                        return nil
                    end
                    local function handler7(value)
                        local result2 = builtinType(value) ~= "string" or value == ""
                        if not result2 then
                            local success = result.explosionsSet
                            if not success[value] then
                                result2 = string.lower(value)
                                local explosionDisplayToId = result.explosionsLowerMap
                                if explosionDisplayToId[result2] then
                                    explosionDisplayToId = result.explosionsLowerMap
                                else
                                    explosionDisplayToId = result.explosionDisplayToId
                                    if explosionDisplayToId[result2] then
                                        explosionDisplayToId = result.explosionDisplayToId
                                    else
                                        success = result.explosionsMod
                                        local explosionsMod
                                        if success then
                                            explosionsMod = result.explosionsMod.GetExplosion
                                            success = builtinType(explosionsMod) == "function"
                                        end
                                        if success then
                                            explosionDisplayToId = result.explosionsMod.GetExplosion
                                            explosionsMod = result.explosionsMod
                                            success, explosionDisplayToId = pcall(explosionDisplayToId, explosionsMod, value)
                                            explosionsMod = success
                                            if success then
                                                explosionsMod = explosionDisplayToId ~= nil
                                            end
                                            if explosionsMod then
                                                handler2(value, builtinType(explosionDisplayToId) == "table" and (explosionDisplayToId.DisplayName or explosionDisplayToId.Name) or value)
                                                return value
                                            end
                                        end
                                        success = result.explosionsInst
                                        if success then
                                            explosionDisplayToId = result.explosionsInst
                                            success = explosionDisplayToId:FindFirstChild(value)
                                        end
                                        if success then
                                            handler2(value, value)
                                            return value
                                        end
                                        return nil
                                    end
                                end
                                return explosionDisplayToId[result2]
                            end
                            return value
                        end
                        return nil
                    end
                    local function handler8(item)
                        local lower = string.lower
                        local result = tostring
                        local result2 = item
                        if not item then
                            result2 = ""
                        end
                        local result3 = lower(result(result2))
                        return result3:gsub("[%s_%-']", "")
                    end
                    local function handler9(value)
                        local result = tostring
                        local result2 = value
                        if not value then
                            result2 = ""
                        end
                        local result3 = result(result2)
                        local result4 = result3:gsub("(%l)(%u)", "%1 %2")
                        local result5 = result4:gsub("(%a)(%d)", "%1 %2")
                        local result6 = result5:gsub("(%d)(%a)", "%1 %2")
                        local result7 = {}
                        local result8 = string.lower(result6)
                        local result9, result10, result11 = result8:gmatch("[%w]+")
                        result9, result10, result11 = resolveIterator(result9, result10, result11)
                        for key, item in result9, result10, result11 do
                            table.insert(result7, key)
                        end
                        return result7
                    end
                    local function handler10(item, value, value2, value3)
                        local lower = string.lower
                        local result = tostring
                        local result2 = item
                        if not item then
                            result2 = ""
                        end
                        local result3 = lower(result(result2))
                        local result4 = handler8(item)
                        local result5 = result4 == "" or value2 == ""
                        if not result5 then
                            if result4 ~= value2 then
                                result5 = handler9(item)
                                local result6 = handler9(value)
                                local result7 = #result6
                                local result8, result9, result10
                                if result7 ~= 1 then
                                    result10 = table.concat(result5, " ")
                                    result7 = table.concat(result6, " ")
                                    result9 = " " .. result10 .. " "
                                    if result9:find(" " .. result7 .. " ", 1, true) then
                                        return 3000 + value3 - #result3
                                    end
                                else
                                    result10 = result6[1]
                                    result7, result8, result9 = ipairs(result5)
                                    result7, result8, result9 = resolveIterator(result7, result8, result9)
                                    local matched = false
                                    for key, item2 in result7, result8, result9 do
                                        if item2 == result10 then
                                            matched = true
                                            break
                                        end
                                    end
                                    local result11
                                    if matched then
                                        result11 = 3000 + value3
                                    else
                                        result7, result8, result9 = ipairs(result5)
                                        result7, result8, result9 = resolveIterator(result7, result8, result9)
                                        local matched2 = false
                                        for key2, item3 in result7, result8, result9 do
                                            if item3:sub(1, #result10) == result10 then
                                                matched2 = true
                                                break
                                            end
                                        end
                                        if matched2 then
                                            result11 = 2000 + value3
                                        else
                                            if not result3:find(value, 1, true) and not result4:find(value2, 1, true) then
                                                return nil
                                            end
                                            return 1000 + value3 - #result3
                                        end
                                    end
                                    return result11 - #result3
                                end
                                if result3:find(value, 1, true) or result4:find(value2, 1, true) then
                                    return 1000 + value3 - #result3
                                end
                            else
                                return 4000 + value3 - #result3
                            end
                        end
                        return nil
                    end
                    local function handler11(value, value2, handler, value3, value4)
                        local result, result2, result3 = ipairs(value)
                        result, result2, result3 = resolveIterator(result, result2, result3)
                        local matched = false
                        local result4
                        for key, item in result, result2, result3 do
                            result4 = handler(item)
                            if result4 then
                                matched = true
                                break
                            end
                        end
                        if matched then
                            return result4
                        end
                        result = #value3 > 0 and value2
                        if result then
                            local result5 = nil
                            local result6 = -math.huge
                            result, result2, result3 = ipairs(value2)
                            result, result2, result3 = resolveIterator(result, result2, result3)
                            local result7, result8, result9, result10, result11, result12, result13, result14
                            for key2, item2 in result, result2, result3 do
                                result4 = string.lower(item2)
                                result7 = handler8(item2)
                                result8 = (#value2 - key2 + 1) * 100
                                result9, result10, result11 = ipairs(value3)
                                result9, result10, result11 = resolveIterator(result9, result10, result11)
                                for key3, item3 in result9, result10, result11 do
                                    result12 = item3
                                    result13 = handler10(item3, result4, result7, result8)
                                    result14 = result13
                                    if result13 then
                                        result14 = result13 > result6
                                    end
                                    if result14 then
                                        result6 = result13
                                        result5 = result12
                                    end
                                end
                                result9, result10, result11 = pairs(value4)
                                result9, result10, result11 = resolveIterator(result9, result10, result11)
                                for key4, item4 in result9, result10, result11 do
                                    result13 = handler10(key4, result4, result7, result8)
                                    if result13 then
                                        result14 = result13 - 10
                                        if result14 > result6 then
                                            result6 = result14
                                            result5 = item4
                                        end
                                    end
                                end
                            end
                            if result5 then
                                return result5
                            end
                        end
                        return value[1]
                    end
                    local function handler12(value5, value6, value7)
                        local result = value6
                        if not lookupGlobal("getgenv")().unlockAllEnabled then
                            handler5("AerisUnlockAll", true)
                            lookupGlobal("getgenv")().unlockAllEnabled = true
                            value4()
                        end
                        local setSkinChangerToggleUI
                        if builtinType(result) == "string" and result ~= "" then
                            lookupGlobal("getgenv")().swordModel = result
                            lookupGlobal("getgenv")().swordAnimations = result
                            lookupGlobal("getgenv")().swordFX = result
                            lookupGlobal("getgenv")().skinChanger = true
                            lookupGlobal("getgenv")().skinChangerEnabled = true
                            result2.AerisSwordName = result
                            result2.AerisSkinChanger = true
                            value()
                            if result80 and result80.Sword and result80.Sword.Set then
                                setSkinChangerToggleUI = function()
                                    local sword = result80.Sword
                                    sword:Set(result)
                                end
                                pcall(setSkinChangerToggleUI)
                            end
                            setSkinChangerToggleUI = lookupGlobal("getgenv")()
                            if setSkinChangerToggleUI.setSkinChangerToggleUI then
                                setSkinChangerToggleUI = lookupGlobal("getgenv")().setSkinChangerToggleUI
                                pcall(setSkinChangerToggleUI, true)
                            end
                            if lookupGlobal("getgenv")().updateSword then
                                task.spawn(lookupGlobal("getgenv")().updateSword)
                            end
                        end
                        if builtinType(value7) == "string" and value7 ~= "" then
                            value2()
                            value3(value7)
                        end
                        local windUI2 = windUI
                        local notify = windUI2.Notify
                        local result3 = {Title = "Sets | " .. tostring(value5)}
                        local format = string.format
                        local result4 = tostring
                        local result5 = result
                        if not result then
                            result5 = "None"
                        end
                        local result6 = result4(result5)
                        local result7 = tostring
                        local result8 = value7
                        if not value7 then
                            result8 = "None"
                        end
                        result3.Content = format("Equipped Sword: %s\nExplosion: %s", result6, result7(result8))
                        result3.Duration = 4
                        notify(windUI2, result3)
                    end
                    local result3 = {}
                    local result4 = {title = "Chroma Set", icon = "rainbow"}
                    result4.swords = {
                        [1] = "Chroma Blade",
                        [2] = "Chroma",
                        [3] = "Dual Chroma Set",
                        [4] = "Chroma Sword",
                        [5] = "Chroma Oni Katana",
                    }
                    result4.swordKeywords = {[1] = "chroma"}
                    result4.explosions = {[1] = "Chroma", [2] = "Chroma Explosion", [3] = "Chroma Burst", [4] = "Prismatic", [5] = "Rainbow"}
                    result4.explosionKeywords = {[1] = "chroma", [2] = "prism", [3] = "rainbow"}
                    local result5 = {title = "Oni Set", icon = "flame"}
                    result5.swords = {
                        [1] = "Oni Claws",
                        [2] = "Black Oni Katana",
                        [3] = "Blue Oni Katana",
                        [4] = "Chroma Oni Katana",
                        [5] = "Oni Katana",
                        [6] = "Oni's Pact",
                    }
                    result5.swordKeywords = {[1] = "oni"}
                    result5.explosions = {
                        [1] = "Oni",
                        [2] = "Oni Explosion",
                        [3] = "Oni Slash",
                        [4] = "Oni Burst",
                        [5] = "Oni Flame",
                        [6] = "Demon",
                        [7] = "Samurai",
                        [8] = "Blood Moon",
                    }
                    result5.explosionKeywords = {[1] = "oni", [2] = "demon", [3] = "samurai", [4] = "crimson", [5] = "blood"}
                    local result6 = {title = "Sakura Set", icon = "flower-2"}
                    result6.swords = {
                        [1] = "Sakura Katana",
                        [2] = "Dual Sakura Katana",
                        [3] = "Sakura Scythe",
                        [4] = "Gleaming Sakura",
                        [5] = "Sakura",
                    }
                    result6.swordKeywords = {[1] = "sakura", [2] = "blossom"}
                    result6.explosions = {[1] = "Sakura", [2] = "Sakura Explosion", [3] = "Sakura Tree", [4] = "Cherry Blossom", [5] = "Blossom"}
                    result6.explosionKeywords = {[1] = "sakura", [2] = "blossom"}
                    local result7 = {title = "Void / Blackhole Set", icon = "orbit"}
                    result7.swords = {
                        [1] = "Void Blade",
                        [2] = "Blackhole Blade",
                        [3] = "Blackhole",
                        [4] = "Void Edge",
                        [5] = "Singularity",
                        [6] = "Void",
                    }
                    result7.swordKeywords = {[1] = "blackhole", [2] = "void", [3] = "singularity"}
                    result7.explosions = {[1] = "Blackhole", [2] = "Black Hole", [3] = "Void", [4] = "Void Explosion", [5] = "Singularity"}
                    result7.explosionKeywords = {[1] = "blackhole", [2] = "black hole", [3] = "void"}
                    local result8 = {title = "Celestial / Astraea Set", icon = "sparkles"}
                    result8.swords = {
                        [1] = "Astraea",
                        [2] = "Celestial",
                        [3] = "Celestial Blade",
                        [4] = "Dual Celestial",
                        [5] = "Astraea Blade",
                    }
                    result8.swordKeywords = {[1] = "astraea", [2] = "celestial"}
                    result8.explosions = {[1] = "Celestial", [2] = "Astraea", [3] = "Celestial Explosion", [4] = "Galaxy", [5] = "Starlight"}
                    result8.explosionKeywords = {[1] = "astraea", [2] = "celestial", [3] = "galaxy"}
                    local result9 = {title = "Dragon Set", icon = "swords"}
                    result9.swords = {[1] = "Dragon Blade", [2] = "Dragon Katana", [3] = "Dual Dragon", [4] = "Dragon Scythe", [5] = "Dragon"}
                    result9.swordKeywords = {[1] = "dragon"}
                    result9.explosions = {[1] = "Dragon", [2] = "Dragon Explosion", [3] = "Dragon Fire", [4] = "Dragon Breath"}
                    result9.explosionKeywords = {[1] = "dragon"}
                    local result10 = {title = "Frost / Blizzard Set", icon = "snowflake"}
                    result10.swords = {
                        [1] = "Frost Blade",
                        [2] = "Blizzard Blade",
                        [3] = "Frostbite",
                        [4] = "Frost",
                        [5] = "Blizzard",
                        [6] = "Ice Blade",
                    }
                    result10.swordKeywords = {[1] = "frost", [2] = "blizzard", [3] = "ice"}
                    result10.explosions = {[1] = "Blizzard", [2] = "Frost", [3] = "Frostbite", [4] = "Ice", [5] = "Subzero"}
                    result10.explosionKeywords = {[1] = "blizzard", [2] = "frost", [3] = "ice"}
                    local result11 = {title = "Seraphim Set", icon = "feather"}
                    result11.swords = {
                        [1] = "Seraphim",
                        [2] = "Seraphim Blade",
                        [3] = "Azure Seraph Blade",
                        [4] = "Seraph",
                        [5] = "Angel Blade",
                    }
                    result11.swordKeywords = {[1] = "seraphim", [2] = "seraph", [3] = "angel"}
                    result11.explosions = {[1] = "Seraphim", [2] = "Seraph", [3] = "Heavenly", [4] = "Angelic", [5] = "Divine"}
                    result11.explosionKeywords = {[1] = "seraphim", [2] = "seraph", [3] = "angel", [4] = "divine"}
                    local result12 = {title = "Prince Set", icon = "crown"}
                    result12.swords = {[1] = "DualPrince", [2] = "Dual Prince", [3] = "Prince Blade", [4] = "Prince", [5] = "Royal Prince"}
                    result12.swordKeywords = {[1] = "prince"}
                    result12.explosions = {[1] = "Prince", [2] = "Royal", [3] = "Crown", [4] = "Royalty"}
                    result12.explosionKeywords = {[1] = "prince", [2] = "royal", [3] = "crown"}
                    local result13 = {title = "King / Queen Set", icon = "gem"}
                    result13.swords = {
                        [1] = "King Blade",
                        [2] = "Queen Blade",
                        [3] = "Dual King",
                        [4] = "Dual Queen",
                        [5] = "King",
                        [6] = "Queen",
                        [7] = "Monarch",
                    }
                    result13.swordKeywords = {[1] = "king", [2] = "queen", [3] = "monarch"}
                    result13.explosions = {[1] = "King", [2] = "Queen", [3] = "Monarch", [4] = "Crown", [5] = "Royal"}
                    result13.explosionKeywords = {[1] = "king", [2] = "queen", [3] = "monarch", [4] = "crown"}
                    local result14 = {title = "Hacker Set", icon = "terminal"}
                    result14.swords = {
                        [1] = "Hacker",
                        [2] = "Hacker Blade",
                        [3] = "Cyber Blade",
                        [4] = "Glitch",
                        [5] = "Matrix",
                        [6] = "Binary",
                    }
                    result14.swordKeywords = {[1] = "hacker", [2] = "glitch", [3] = "cyber"}
                    result14.explosions = {[1] = "Hacker", [2] = "Glitch", [3] = "Cyber", [4] = "Binary", [5] = "Matrix"}
                    result14.explosionKeywords = {[1] = "hacker", [2] = "glitch", [3] = "cyber"}
                    local result15 = {title = "Yin Yang Set", icon = "circle-dot"}
                    result15.swords = {
                        [1] = "Yin Yang",
                        [2] = "Yin Yang Katana",
                        [3] = "Dual Yin Yang",
                        [4] = "YinYang",
                        [5] = "Yin Yang Blade",
                    }
                    result15.swordKeywords = {[1] = "yinyang", [2] = "yin yang", [3] = "yin"}
                    result15.explosions = {[1] = "Yin Yang", [2] = "YinYang", [3] = "Yin Yang Explosion"}
                    result15.explosionKeywords = {[1] = "yinyang", [2] = "yin yang", [3] = "yin"}
                    local result16 = {title = "Heart / Valentine Set", icon = "heart"}
                    result16.swords = {
                        [1] = "Valentine",
                        [2] = "Heart Blade",
                        [3] = "Dual Heart",
                        [4] = "Cupid",
                        [5] = "Heartbreaker",
                        [6] = "Love Blade",
                    }
                    result16.swordKeywords = {[1] = "valentine", [2] = "heart", [3] = "cupid", [4] = "love"}
                    result16.explosions = {[1] = "Valentine", [2] = "Heart", [3] = "Heart Explosion", [4] = "Cupid", [5] = "Love"}
                    result16.explosionKeywords = {[1] = "valentine", [2] = "heart", [3] = "cupid"}
                    local result17 = {title = "Kitty Set", icon = "cat"}
                    result17.swords = {[1] = "Kitty", [2] = "Kitty Blade", [3] = "Cat Blade", [4] = "Neko", [5] = "Kitty Katana"}
                    result17.swordKeywords = {[1] = "kitty", [2] = "neko", [3] = "cat"}
                    result17.explosions = {[1] = "Kitty", [2] = "Meow", [3] = "Cat", [4] = "Neko"}
                    result17.explosionKeywords = {[1] = "kitty", [2] = "meow", [3] = "neko", [4] = "cat"}
                    result3[1] = result4
                    result3[2] = result5
                    result3[3] = result6
                    result3[4] = result7
                    result3[5] = result8
                    result3[6] = result9
                    result3[7] = result10
                    result3[8] = result11
                    result3[9] = result12
                    result3[10] = result13
                    result3[11] = result14
                    result3[12] = result15
                    result3[13] = result16
                    result3[14] = result17
                    local result18 = result3
                    local function handler13(value, value2)
                        local result = builtinType(value)
                        local result2
                        if result ~= "string" then
                            if builtinType(value) == "number" and value > 0 then
                                return "rbxassetid://" .. tostring(value)
                            end
                        else
                            result2 = value:match("rbxassetid://(%d+)") or value:match("id=(%d+)") or value:match("^(%d+)$")
                            result = result2
                            if result2 then
                                result = builtinTonumber(result2)
                            end
                            if result then
                                result = builtinTonumber(result2) > 0
                            end
                            if result then
                                return "rbxassetid://" .. result2
                            end
                        end
                        local result3 = value2
                        if not value2 then
                            result3 = "sparkles"
                        end
                        return result3
                    end
                    local function handler14(value)
                        local result = builtinType(value)
                        if result == "string" then
                            local result2 = value:match("rbxassetid://(%d+)")
                            result = result2
                            if result2 then
                                result = builtinTonumber(result2)
                            end
                            if result then
                                result = builtinTonumber(result2) > 0
                            end
                            if result then
                                return result2
                            end
                        end
                        return nil
                    end
                    local function handler15(value, value2, value3, value4)
                        local result = handler14(value3)
                        local result2 = handler14(value4)
                        local result3 = result
                        if result then
                            result3 = string.format("Sword: %s [ID: %s]", tostring(value), result)
                        end
                        if not result3 then
                            result3 = "Sword: " .. tostring(value)
                        end
                        local result4 = result2
                        if result2 then
                            result4 = string.format("Explosion: %s [ID: %s]", tostring(value2), result2)
                        end
                        if not result4 then
                            result4 = "Explosion: " .. tostring(value2)
                        end
                        return result3 .. "\n" .. result4
                    end
                    local function handler16(value, value2)
                        local result = builtinType(value) ~= "table" or builtinType(value2) ~= "string" or value2 == ""
                        if not result then
                            local result2 = value[value2]
                            local result3 = builtinType(result2)
                            if result3 ~= "table" then
                                result = string.lower(value2)
                                local result4
                                result3, result2, result4 = pairs(value)
                                result3, result2, result4 = resolveIterator(result3, result2, result4)
                                local matched = false
                                local displayName, result5, result6
                                for key, item in result3, result2, result4 do
                                    result5 = item
                                    if builtinType(item) == "table" then
                                        result6 = string.lower(tostring(key)) == result
                                        if not result6 then
                                            displayName = item.DisplayName
                                            result6 = builtinType(displayName) == "string" and string.lower(item.DisplayName) == result
                                        end
                                        if not result6 then
                                            displayName = result5.Name
                                            result6 = builtinType(displayName) == "string" and string.lower(result5.Name) == result
                                        end
                                        if result6 then
                                            matched = true
                                            break
                                        end
                                    end
                                end
                                if matched then
                                    return result5
                                end
                            else
                                return value[value2]
                            end
                        end
                        return nil
                    end
                    local function handler17(getExplosionData)
                        local result = builtinType(getExplosionData)
                        if result == "table" then
                            local result2 = {
                                [1] = "Icon",
                                [2] = "Image",
                                [3] = "ImageId",
                                [4] = "IconId",
                                [5] = "Thumbnail",
                                [6] = "Texture",
                                [7] = "TextureId",
                                [8] = "AssetId",
                                [9] = "icon",
                                [10] = "image",
                            }
                            local result3
                            result3, result, result2 = ipairs(result2)
                            result3, result, result2 = resolveIterator(result3, result, result2)
                            local matched = false
                            local result4, result5
                            for key, item in result3, result, result2 do
                                result4 = builtinRawget(getExplosionData, item)
                                if result4 ~= nil then
                                    result5 = handler13(result4, "")
                                    if result5 ~= "" then
                                        matched = true
                                        break
                                    end
                                end
                            end
                            if matched then
                                return result5
                            end
                        end
                        return ""
                    end
                    local function handler18()
                        local sword = result81
                        if builtinType(sword) == "table" then
                            sword = result81.Sword
                            local result = builtinType(sword) == "table" and result81.Sword
                            if not result then
                                sword = result81.Swords
                                result = builtinType(sword) == "table" and result81.Swords
                            end
                            if not result then
                                result = nil
                            end
                            return result
                        end
                        return nil
                    end
                    local function handler19()
                        local explosion = result81
                        if builtinType(explosion) == "table" then
                            explosion = result81.Explosion
                            local result = builtinType(explosion) == "table" and result81.Explosion
                            if not result then
                                explosion = result81.Explosions
                                result = builtinType(explosion) == "table" and result81.Explosions
                            end
                            if not result then
                                result = nil
                            end
                            return result
                        end
                        return nil
                    end
                    local function handler20(item)
                        value()
                        local result2 = handler18()
                        local result3, getSword
                        if result2 then
                            result3 = handler16(result2, item)
                            getSword = handler17(result3)
                            if getSword ~= "" then
                                return getSword
                            end
                        end
                        local success = result73
                        local getSword2
                        if success then
                            getSword2 = result73.GetSwordData
                            success = builtinType(getSword2) == "function"
                        end
                        if success then
                            getSword = result73.GetSwordData
                            getSword2 = result73
                            success, getSword = pcall(getSword, getSword2, item)
                            if success then
                                getSword2 = handler17(getSword)
                                if getSword2 ~= "" then
                                    return getSword2
                                end
                            end
                        end
                        local success2 = result.swordsMod
                        if success2 then
                            getSword2 = result.swordsMod.GetSword
                            success2 = builtinType(getSword2) == "function"
                        end
                        if success2 then
                            getSword = result.swordsMod.GetSword
                            getSword2 = result.swordsMod
                            success2, getSword = pcall(getSword, getSword2, item)
                            if success2 then
                                getSword2 = handler17(getSword)
                                if getSword2 ~= "" then
                                    return getSword2
                                end
                            end
                        end
                        local child = result.swordsInst
                        if child then
                            getSword = result.swordsInst
                            child = getSword:FindFirstChild(item)
                            if child then
                                getSword = handler13(child:GetAttribute("Icon") or child:GetAttribute("Image") or child:GetAttribute("ImageId"), "")
                                if getSword ~= "" then
                                    return getSword
                                end
                            end
                        end
                        return "sparkles"
                    end
                    local function handler21(item)
                        value()
                        local result2 = handler19()
                        local result3, explosionsInst
                        if result2 then
                            result3 = handler16(result2, item)
                            explosionsInst = handler17(result3)
                            if explosionsInst ~= "" then
                                return explosionsInst
                            end
                        end
                        local success = result73
                        local explosionsMod
                        if success then
                            explosionsMod = result73.GetExplosionData
                            success = builtinType(explosionsMod) == "function"
                        end
                        if success then
                            explosionsInst = result73.GetExplosionData
                            explosionsMod = result73
                            success, explosionsInst = pcall(explosionsInst, explosionsMod, item)
                            if success then
                                explosionsMod = handler17(explosionsInst)
                                if explosionsMod ~= "" then
                                    return explosionsMod
                                end
                            end
                        end
                        local success2 = result.explosionsMod
                        if success2 then
                            explosionsMod = result.explosionsMod.GetExplosion
                            success2 = builtinType(explosionsMod) == "function"
                        end
                        if success2 then
                            explosionsInst = result.explosionsMod.GetExplosion
                            explosionsMod = result.explosionsMod
                            success2, explosionsInst = pcall(explosionsInst, explosionsMod, item)
                            if success2 then
                                explosionsMod = handler17(explosionsInst)
                                if explosionsMod ~= "" then
                                    return explosionsMod
                                end
                            end
                        end
                        local child = result.explosionsInst
                        if child then
                            explosionsInst = result.explosionsInst
                            child = explosionsInst:FindFirstChild(item)
                            if child then
                                explosionsInst = handler13(child:GetAttribute("Icon") or child:GetAttribute("Image") or child:GetAttribute("ImageId"), "")
                                if explosionsInst ~= "" then
                                    return explosionsInst
                                end
                            end
                        end
                        return "sparkles"
                    end
                    local function handler22(icon, value)
                        local result = icon
                        local result2 = not result
                        if not result2 then
                            result2 = not result:IsA("ImageLabel")
                        end
                        if not result2 then
                            local result3 = value
                            result2 = builtinType(result3) == "string"
                            if result2 then
                                result2 = result3:find("rbxassetid://", 1, true)
                            end
                            if result2 then
                                result.ImageRectOffset = Vector2.zero
                                result.ImageRectSize = Vector2.zero
                                result.Image = result3
                            else
                                result2 = false
                                local function zero()
                                    local result4 = nil
                                    local creator = windUI.Creator
                                    local icon
                                    if creator then
                                        icon = windUI.Creator.Icon
                                        creator = builtinType(icon) == "function"
                                    end
                                    local result5
                                    if creator then
                                        result4 = windUI.Creator.Icon(result3 or "sparkles")
                                    else
                                        icon = windUI.Icon
                                        result5 = builtinType(icon)
                                        if result5 == "function" then
                                            result5 = windUI
                                            result4 = result5:Icon(result3 or "sparkles")
                                        end
                                    end
                                    if builtinType(result4) ~= "table" or not result4[1] then
                                        if builtinType(result4) == "string" and result4:find("rbxassetid://", 1, true) then
                                            result.ImageRectOffset = Vector2.zero
                                            result.ImageRectSize = Vector2.zero
                                            result.Image = result4
                                            result2 = true
                                        end
                                    else
                                        result.Image = result4[1]
                                        icon = result4[2]
                                        if builtinType(icon) == "table" then
                                            result.ImageRectSize = result4[2].ImageRectSize or Vector2.zero
                                            result.ImageRectOffset = result4[2].ImageRectPosition or result4[2].ImageRectOffset or Vector2.zero
                                        end
                                        result2 = true
                                    end
                                end
                                pcall(zero)
                                if not result2 then
                                    zero = Vector2.zero
                                    result.ImageRectOffset = zero
                                    zero = Vector2.zero
                                    result.ImageRectSize = zero
                                    result.Image = ""
                                end
                            end
                        end
                    end
                    local result19 = {
                        Randomizer = true,
                        ["Random Set"] = true,
                        ["Random Emotes in Wheel"] = true,
                        ["Random Set Preview"] = true,
                        ["Featured Skin Sets"] = true,
                    }
                    local result20, handler23, result21 = ipairs(result3)
                    if type(result20) == "table" then
                        local result22 = getmetatable(result20)
                        local result23 = type(result22) == "table" and rawget(result22, "__iter")
                        if type(result23) == "function" then
                            result20, handler23, result21 = result23(result20)
                        else
                            result20, handler23, result21 = next, result20, nil
                        end
                    end
                    local result24, result25
                    while true do
                        result24, result25 = result20(handler23, result21)
                        if result24 ~= nil then
                            result21 = result24
                            result19[result25.title] = true
                        else
                            break
                        end
                    end
                    local function handler24(value)
                        local result = tostring
                        local result2 = value
                        if not value then
                            result2 = ""
                        end
                        local result3 = result(result2)
                        local result4 = result3:gsub("<[^>]->", "")
                        local result5 = result4:gsub("^%s+", "")
                        return (result5:gsub("%s+$", ""))
                    end
                    handler23 = function(item, value, value2, value3)
                        local result = builtinType(item) ~= "table" or value > 4 or value2[item]
                        if not result then
                            value2[item] = true
                            local result2, result3
                            result, result2, result3 = pairs(item)
                            result, result2, result3 = resolveIterator(result, result2, result3)
                            for key, item2 in result, result2, result3 do
                                if typeof(item2) ~= "Instance" then
                                    if builtinType(item2) == "table" then
                                        handler23(item2, value + 1, value2, value3)
                                    end
                                else
                                    if item2:IsA("GuiObject") or item2:IsA("ScreenGui") then
                                        table.insert(value3, item2)
                                    end
                                end
                            end
                        end
                    end
                    local function handler25(success, value)
                        local success2 = not success
                        if not success2 then
                            local getDescendants = success.GetDescendants
                            success2, getDescendants = pcall(getDescendants, success)
                            if success2 and builtinType(getDescendants) == "table" then
                                local result, result2, result3 = ipairs(getDescendants)
                                result, result2, result3 = resolveIterator(result, result2, result3)
                                local matched = false
                                local result4
                                for key, item in result, result2, result3 do
                                    result4 = item:IsA("TextLabel") and item.Name ~= "AerisDualTitle"
                                    if result4 then
                                        result4 = handler24(item.Text)
                                        if result4 ~= value and result19[result4] then
                                            matched = true
                                            break
                                        end
                                    end
                                end
                                if matched then
                                    return true
                                end
                            end
                        end
                        return false
                    end
                    local function handler26(item, value)
                        local parent = not item
                        if parent then
                            return nil
                        end
                        parent = item.Parent
                        local result = nil
                        local result2 = 0
                        local result3, result4, parent2
                        while true do
                            result4 = result2 + 1
                            if result4 <= 14 then
                                result2 = result4
                                parent2 = not parent or parent:IsA("ScreenGui") or parent:IsA("CoreGui") or parent:IsA("PlayerGui")
                                if parent2 then
                                    result3 = 31
                                    break
                                end
                                parent2 = parent:IsA("GuiObject")
                                if parent2 then
                                    parent2 = parent:IsA("ScrollingFrame")
                                    if parent2 then
                                        result3 = 43
                                        break
                                    end
                                    result = parent
                                    parent2 = parent.Parent
                                    if parent2 and (parent2:IsA("ScrollingFrame") or handler25(parent2, value)) then
                                        result3 = 60
                                        break
                                    end
                                end
                                parent = parent.Parent
                            else
                                result3 = 43
                                break
                            end
                        end
                        if result3 == 31 then
                            return result
                        elseif result3 == 43 then
                            return result
                        else
                            return parent
                        end
                    end
                    local function showSplashScreen()
                        local result = {}
                        local result2 = {}
                        local function handler(item)
                            local result3 = typeof(item)
                            if result3 == "Instance" then
                                local result4 = item:IsA("ScreenGui") and item or item:FindFirstAncestorWhichIsA("ScreenGui")
                                result3 = result4
                                if result4 then
                                    result3 = not result2[result4]
                                end
                                if result3 then
                                    result2[result4] = true
                                    table.insert(result, result4)
                                end
                            end
                        end
                        local result3 = {}
                        handler23(child2.Sets, 0, {}, result3)
                        handler23(createWindow, 0, {}, result3)
                        local result4, result5, result6 = ipairs(result3)
                        result4, result5, result6 = resolveIterator(result4, result5, result6)
                        for key, item in result4, result5, result6 do
                            handler(item)
                        end
                        local result7 = {
                            RobloxGui = true,
                            TopBarApp = true,
                            PlayerList = true,
                            Chat = true,
                            PurchasePrompt = true,
                            EmotesMenu = true,
                            Backpack = true,
                            Aeris_WindUI_Toggle = true,
                            Aeris_SplashScreen = true,
                            Aeris_KeySystem = true,
                            Aeris_UnsupportedExecutor = true,
                            AerisBallVelocityGUI = true,
                            AerisRealPing = true,
                        }
                        local result8 = {}
                        local result9 = getGuiParent()
                        if result9 then
                            table.insert(result8, result9)
                        end
                        if coreGui and coreGui ~= result9 then
                            table.insert(result8, coreGui)
                        end
                        local result10 = player
                        local player2
                        if result10 then
                            player2 = player
                            result10 = player2:FindFirstChildOfClass("PlayerGui")
                        end
                        local result11 = result10
                        if result10 then
                            result11 = result10 ~= result9
                        end
                        if result11 then
                            result11 = result10 ~= coreGui
                        end
                        if result11 then
                            table.insert(result8, result10)
                        end
                        local result12, result13, result14 = ipairs(result8)
                        result12, result13, result14 = resolveIterator(result12, result13, result14)
                        local success, getChildren, result15, result16, result17
                        for key2, item2 in result12, result13, result14 do
                            getChildren = item2.GetChildren
                            success, getChildren = pcall(getChildren, item2)
                            result15 = success
                            if success then
                                result15 = builtinType(getChildren) == "table"
                            end
                            if result15 then
                                result15, result16, result17 = ipairs(getChildren)
                                result15, result16, result17 = resolveIterator(result15, result16, result17)
                                for key3, item3 in result15, result16, result17 do
                                    if not result7[item3.Name] and not result2[item3] then
                                        result2[item3] = true
                                        table.insert(result, item3)
                                    end
                                end
                            end
                        end
                        return result
                    end
                    local function handler27(value, value2)
                        local result = builtinType(value2) ~= "string" or value2 == ""
                        if not result then
                            local success, getDescendants, parent, result2, result3, result4, result5, success2
                            if builtinType(value) == "table" then
                                result = {}
                                handler23(value, 0, {}, result)
                                local result6
                                result4, result5, result6 = ipairs(result)
                                result4, result5, result6 = resolveIterator(result4, result5, result6)
                                local result7 = 150
                                local result8, matched, result9, result10, parent2, parent3
                                for key, item in result4, result5, result6 do
                                    success2 = item
                                    success = item:IsA("GuiObject") and item:IsDescendantOf(game)
                                    if success then
                                        getDescendants = item.GetDescendants
                                        success, getDescendants = pcall(getDescendants, item)
                                        parent = success
                                        if success then
                                            parent = builtinType(getDescendants) == "table"
                                        end
                                        if parent then
                                            parent, result2, result10 = ipairs(getDescendants)
                                            parent, result2, result10 = resolveIterator(parent, result2, result10)
                                            matched = false
                                            for key2, item2 in parent, result2, result10 do
                                                result3 = item2
                                                parent2 = item2:IsA("TextLabel") and item2.Name ~= "AerisDualTitle" and handler24(item2.Text) == value2
                                                if parent2 then
                                                    parent2 = handler26(item2, value2)
                                                    if parent2 then
                                                        matched = true
                                                        break
                                                    end
                                                end
                                            end
                                            if matched then
                                                result7 = 90
                                                break
                                            end
                                        end
                                        parent = not handler25(success2, value2) and success2:IsA("GuiObject") and not success2:IsA("ScrollingFrame")
                                        if parent then
                                            parent = success2
                                            result2 = 0
                                            while true do
                                                result9 = result2 + 1
                                                if result9 <= 8 then
                                                    result2 = result9
                                                    parent2 = not parent or parent:IsA("ScrollingFrame") or parent:IsA("ScreenGui")
                                                    if parent2 then
                                                        result8 = 127
                                                        break
                                                    end
                                                    parent2 = parent.Parent
                                                    if parent2 then
                                                        parent3 = parent.Parent
                                                        parent2 = parent3:IsA("ScrollingFrame") or handler25(parent.Parent, value2)
                                                    end
                                                    if parent2 then
                                                        result8 = 144
                                                        break
                                                    end
                                                    parent = parent.Parent
                                                else
                                                    result8 = 149
                                                    break
                                                end
                                            end
                                            if result8 == 127 then
                                            elseif result8 == 144 then
                                                result7 = 144
                                                break
                                            end
                                        end
                                    end
                                end
                                if result7 == 90 then
                                    return parent2
                                elseif result7 == 144 then
                                    return parent
                                end
                            end
                            result4 = showSplashScreen
                            local result11
                            result11, result4, result5 = ipairs(result4())
                            result11, result4, result5 = resolveIterator(result11, result4, result5)
                            local matched2 = false
                            local matched3
                            for key3, item3 in result11, result4, result5 do
                                success = item3.GetDescendants
                                success2, success = pcall(success, item3)
                                getDescendants = success2
                                if success2 then
                                    getDescendants = builtinType(success) == "table"
                                end
                                if getDescendants then
                                    getDescendants, parent, result2 = ipairs(success)
                                    getDescendants, parent, result2 = resolveIterator(getDescendants, parent, result2)
                                    matched3 = false
                                    for key4, item4 in getDescendants, parent, result2 do
                                        result3 = item4:IsA("TextLabel") and item4.Name ~= "AerisDualTitle" and handler24(item4.Text) == value2
                                        if result3 then
                                            result3 = handler26(item4, value2)
                                            if result3 then
                                                matched3 = true
                                                break
                                            end
                                        end
                                    end
                                    if matched3 then
                                        matched2 = true
                                        break
                                    end
                                end
                            end
                            if matched2 then
                                return result3
                            end
                        end
                        return nil
                    end
                    local function handler28(parent, value, value2, color, text, value3)
                        local parent2 = Instance.new("Frame")
                        parent2.Name = value
                        parent2.Size = UDim2.fromOffset(54, 58)
                        parent2.Position = UDim2.fromOffset(value2, 5)
                        parent2.BackgroundColor3 = Color3.fromRGB(22, 11, 38)
                        parent2.BackgroundTransparency = 0.1
                        parent2.BorderSizePixel = 0
                        parent2.ClipsDescendants = true
                        parent2.Parent = parent
                        local corner = Instance.new("UICorner")
                        corner.CornerRadius = UDim.new(0, 8)
                        corner.Parent = parent2
                        local stroke = Instance.new("UIStroke")
                        stroke.Color = color
                        stroke.Thickness = 1
                        stroke.Transparency = 0.3
                        stroke.Parent = parent2
                        local icon = Instance.new("ImageLabel")
                        icon.Name = "Icon"
                        icon.Size = UDim2.fromOffset(44, 44)
                        icon.Position = UDim2.fromOffset(5, 2)
                        icon.BackgroundTransparency = 1
                        icon.ScaleType = Enum.ScaleType.Fit
                        icon.Parent = parent2
                        handler22(icon, value3)
                        local badge = Instance.new("TextLabel")
                        badge.Name = "Badge"
                        badge.Size = UDim2.new(1, 0, 0, 13)
                        badge.Position = UDim2.new(0, 0, 1, -13)
                        badge.BackgroundColor3 = Color3.fromRGB(16, 8, 28)
                        badge.BackgroundTransparency = 0.2
                        badge.BorderSizePixel = 0
                        badge.Font = Enum.Font.GothamBold
                        badge.TextSize = 8
                        badge.TextColor3 = Color3.fromRGB(225, 200, 255)
                        badge.Text = text
                        badge.Parent = parent2
                        return icon
                    end
                    local function handler29(parent, text, value, position, size, value2)
                        local textButton = Instance.new("TextButton")
                        textButton.Name = "Btn_" .. text:gsub("%s+", "")
                        textButton.Size = size
                        textButton.Position = position
                        local textButton2 = textButton
                        local result = value
                        if value then
                            result = Color3.fromRGB(122, 52, 224)
                        end
                        if not result then
                            result = Color3.fromRGB(52, 28, 82)
                        end
                        textButton2.BackgroundColor3 = result
                        textButton.BackgroundTransparency = 0.08
                        textButton.BorderSizePixel = 0
                        textButton.AutoButtonColor = false
                        textButton.Active = true
                        textButton.Selectable = true
                        textButton.ZIndex = (parent.ZIndex or 1) + 1
                        textButton.Font = Enum.Font.GothamSemibold
                        textButton.TextSize = 12
                        textButton.TextColor3 = Color3.fromRGB(248, 244, 255)
                        textButton.Text = text
                        textButton.Parent = parent
                        local corner = Instance.new("UICorner")
                        corner.CornerRadius = UDim.new(0, 7)
                        corner.Parent = textButton
                        local stroke = Instance.new("UIStroke")
                        local stroke2 = stroke
                        local color = value
                        if value then
                            color = Color3.fromRGB(185, 115, 255)
                        end
                        if not color then
                            color = Color3.fromRGB(120, 70, 195)
                        end
                        stroke2.Color = color
                        stroke.Thickness = 1
                        stroke.Transparency = 0.45
                        stroke.Parent = textButton
                        local mouseEnter = textButton.MouseEnter
                        mouseEnter:Connect(function()
                            textButton.BackgroundTransparency = 0
                        end)
                        local mouseLeave = textButton.MouseLeave
                        mouseLeave:Connect(function()
                            textButton.BackgroundTransparency = 0.08
                        end)
                        local callback = value2
                        local running = false

                        textButton.Activated:Connect(function()
                            if running or builtinType(callback) ~= "function" then
                                return
                            end
                            running = true
                            textButton.Text = text .. "..."
                            task.spawn(function()
                                local ok, err = pcall(callback)
                                running = false
                                if textButton.Parent then
                                    textButton.Text = text
                                end
                                if not ok then
                                    local message = "[Aeris Sets] " .. text .. ": " .. tostring(err)
                                    local logWarning = lookupGlobal("warn")
                                    if builtinType(logWarning) == "function" then
                                        pcall(logWarning, message)
                                    end
                                    pcall(function()
                                        windUI:Notify({
                                            Title = "Sets | " .. text,
                                            Content = "Action failed: " .. tostring(err),
                                            Duration = 8,
                                        })
                                    end)
                                end
                            end)
                        end)
                        return textButton
                    end
                    local function handler30(parent, value)
                        if parent then
                            local child = parent:FindFirstChild("AerisDualCard")
                            local child2, parent2, child3, result
                            if child then
                                parent2 = child:FindFirstChild("SwordSlot")
                                child3 = child:FindFirstChild("ExplosionSlot")
                                value.cardFrame = parent
                                value.titleLabel = child:FindFirstChild("AerisDualTitle")
                                value.descLabel = child:FindFirstChild("AerisDualDesc")
                                result = value
                                child2 = parent2
                                if parent2 then
                                    child2 = parent2:FindFirstChild("Icon")
                                end
                                result.swordImg = child2
                                result = value
                                child2 = child3
                                if child3 then
                                    child2 = child3:FindFirstChild("Icon")
                                end
                                result.explosionImg = child2
                                value.mounted = true
                            else
                                child3 = parent.GetChildren
                                local stroke
                                parent2, child3, stroke = ipairs(child3(parent))
                                parent2, child3, stroke = resolveIterator(parent2, child3, stroke)
                                for key, item in parent2, child3, stroke do
                                    if item:IsA("GuiObject") then
                                        item.Visible = false
                                        if item:IsA("GuiButton") then
                                            item.Active = false
                                        end
                                    else
                                        if item:IsA("UIPadding") then
                                            item:Destroy()
                                        else
                                            if item:IsA("UIStroke") then
                                                item.Enabled = false
                                            end
                                        end
                                    end
                                end
                                if parent:IsA("TextButton") then
                                    parent.Text = ""
                                    parent.AutoButtonColor = false
                                end
                                parent.BackgroundTransparency = 1
                                parent.AutomaticSize = Enum.AutomaticSize.None
                                parent.Size = UDim2.new(1, 0, 0, 126)
                                parent2 = Instance.new("Frame")
                                parent2.Name = "AerisDualCard"
                                parent2.Size = UDim2.fromScale(1, 1)
                                parent2.BackgroundColor3 = Color3.fromRGB(32, 16, 54)
                                parent2.BackgroundTransparency = 0.16
                                parent2.BorderSizePixel = 0
                                parent2.ClipsDescendants = true
                                parent2.ZIndex = (parent.ZIndex or 1) + 2
                                parent2.Parent = parent
                                child3 = Instance.new("UICorner")
                                child3.CornerRadius = UDim.new(0, 10)
                                child3.Parent = parent2
                                stroke = Instance.new("UIStroke")
                                stroke.Color = Color3.fromRGB(150, 75, 255)
                                stroke.Thickness = 1
                                stroke.Transparency = 0.45
                                stroke.Parent = parent2
                                local padding = Instance.new("UIPadding")
                                padding.PaddingLeft = UDim.new(0, 10)
                                padding.PaddingRight = UDim.new(0, 10)
                                padding.PaddingTop = UDim.new(0, 10)
                                padding.PaddingBottom = UDim.new(0, 10)
                                padding.Parent = parent2
                                result = handler28(parent2, "SwordSlot", 0, Color3.fromRGB(165, 95, 255), "SWORD", value.swordIcon)
                                child2 = handler28(parent2, "ExplosionSlot", 62, Color3.fromRGB(220, 95, 255), "VFX", value.explosionIcon)
                                local aerisDualTitle = Instance.new("TextLabel")
                                aerisDualTitle.Name = "AerisDualTitle"
                                aerisDualTitle.Position = UDim2.fromOffset(126, 0)
                                aerisDualTitle.Size = UDim2.new(1, -126, 0, 18)
                                aerisDualTitle.BackgroundTransparency = 1
                                aerisDualTitle.Font = Enum.Font.GothamBold
                                aerisDualTitle.TextSize = 14
                                aerisDualTitle.TextColor3 = Color3.fromRGB(245, 240, 255)
                                aerisDualTitle.TextXAlignment = Enum.TextXAlignment.Left
                                aerisDualTitle.TextYAlignment = Enum.TextYAlignment.Center
                                aerisDualTitle.TextTruncate = Enum.TextTruncate.AtEnd
                                aerisDualTitle.Text = value.currentTitle or value.title
                                aerisDualTitle.Parent = parent2
                                local aerisDualDesc = Instance.new("TextLabel")
                                aerisDualDesc.Name = "AerisDualDesc"
                                aerisDualDesc.Position = UDim2.fromOffset(126, 20)
                                aerisDualDesc.Size = UDim2.new(1, -126, 0, 48)
                                aerisDualDesc.BackgroundTransparency = 1
                                aerisDualDesc.Font = Enum.Font.Gotham
                                aerisDualDesc.TextSize = 12
                                aerisDualDesc.TextColor3 = Color3.fromRGB(205, 188, 232)
                                aerisDualDesc.TextXAlignment = Enum.TextXAlignment.Left
                                aerisDualDesc.TextYAlignment = Enum.TextYAlignment.Top
                                aerisDualDesc.TextWrapped = true
                                aerisDualDesc.Text = value.currentDesc or ""
                                aerisDualDesc.Parent = parent2
                                local result2 = value.buttonsSpec or {}
                                local result3 = #result2
                                local result4, title, primary, result5, result6, result7
                                if result3 ~= 1 then
                                    result3 = #result2
                                    if result3 >= 2 then
                                        handler29(parent2, result2[1].Title, result2[1].Primary, UDim2.new(0, 0, 0, 76), UDim2.new(0.5, -4, 0, 28), result2[1].Callback)
                                        result4 = handler29
                                        result3 = parent2
                                        title = result2[2].Title
                                        primary = result2[2].Primary
                                        result5 = UDim2.new(0.5, 4, 0, 76)
                                        result6 = UDim2.new(0.5, -4, 0, 28)
                                        result7 = result2[2]
                                    else
                                        value.cardFrame = parent
                                        value.titleLabel = aerisDualTitle
                                        value.descLabel = aerisDualDesc
                                        value.swordImg = result
                                        value.explosionImg = child2
                                        value.mounted = true
                                        return true
                                    end
                                else
                                    result4 = handler29
                                    result3 = parent2
                                    title = result2[1].Title
                                    primary = result2[1].Primary
                                    result5 = UDim2.new(0, 0, 0, 76)
                                    result6 = UDim2.new(1, 0, 0, 28)
                                    result7 = result2[1]
                                end
                                result4(result3, title, primary, result5, result6, result7.Callback)
                                value.cardFrame = parent
                                value.titleLabel = aerisDualTitle
                                value.descLabel = aerisDualDesc
                                value.swordImg = result
                                value.explosionImg = child2
                                value.mounted = true
                            end
                            return true
                        end
                        return false
                    end
                    local function handler31(item)
                        local result = item
                        local cardFrame = not result
                        if cardFrame then
                            return false
                        end
                        cardFrame = result.mounted
                        if cardFrame then
                            cardFrame = result.cardFrame
                        end
                        if cardFrame then
                            cardFrame = result.cardFrame.Parent
                        end
                        if cardFrame then
                            cardFrame = result.swordImg
                        end
                        if cardFrame then
                            cardFrame = result.explosionImg
                        end
                        if cardFrame then
                            return true
                        end
                        cardFrame = false
                        local function handler()
                            local result2 = handler27(result.card, result.title)
                            if result2 then
                                cardFrame = handler30(result2, result)
                            end
                        end
                        pcall(handler)
                        return cardFrame
                    end
                    local result26 = {}
                    local function handler32(paragraph, title, value, value2, value3, value4)
                        local result = {card = paragraph, title = title, currentTitle = title}
                        local result2 = value3
                        if not value3 then
                            result2 = ""
                        end
                        result.currentDesc = result2
                        result.swordIcon = value
                        result.explosionIcon = value2
                        result.buttonsSpec = value4
                        result.cardFrame = nil
                        result.titleLabel = nil
                        result.descLabel = nil
                        result.swordImg = nil
                        result.explosionImg = nil
                        result.mounted = false
                        table.insert(result26, result)
                        handler31(result)
                        return result
                    end
                    local function handler33(item, value, value2, value3, value4)
                        local setDesc = not item
                        if not setDesc then
                            if value then
                                item.currentTitle = value
                            end
                            if value2 then
                                item.currentDesc = value2
                            end
                            if value3 then
                                item.swordIcon = value3
                            end
                            if value4 then
                                item.explosionIcon = value4
                            end
                            if not item.mounted then
                                handler31(item)
                            end
                            if item.card then
                                setDesc = value
                                if value then
                                    setDesc = item.card.SetTitle
                                end
                                local setDesc2, card
                                if setDesc then
                                    setDesc2 = item.card.SetTitle
                                    card = item.card
                                    pcall(setDesc2, card, value)
                                end
                                setDesc = value2
                                if value2 then
                                    setDesc = item.card.SetDesc
                                end
                                if setDesc then
                                    setDesc2 = item.card.SetDesc
                                    card = item.card
                                    pcall(setDesc2, card, value2)
                                end
                                setDesc = value3
                                if value3 then
                                    setDesc = item.card.SetImage
                                end
                                if setDesc then
                                    setDesc2 = item.card.SetImage
                                    card = item.card
                                    pcall(setDesc2, card, value3)
                                end
                            end
                            if item.titleLabel and item.titleLabel.Parent and item.currentTitle then
                                item.titleLabel.Text = item.currentTitle
                            end
                            if item.descLabel and item.descLabel.Parent and item.currentDesc then
                                item.descLabel.Text = item.currentDesc
                            end
                            if item.swordImg and item.swordImg.Parent and item.swordIcon then
                                handler22(item.swordImg, item.swordIcon)
                            end
                            if item.explosionImg and item.explosionImg.Parent and item.explosionIcon then
                                handler22(item.explosionImg, item.explosionIcon)
                            end
                        end
                    end
                    local result27 = {}
                    local function handler34(value2)
                        value()
                        handler4(true)
                        local result2 = result27
                        local result3, result4, result5 = ipairs(result2)
                        result3, result4, result5 = resolveIterator(result3, result4, result5)
                        local def, exIcon
                        for key, item in result3, result4, result5 do
                            def = item.def
                            item.sword = handler11(def.swords, def.swordKeywords, handler6, result.swordsList, result.swordDisplayToId)
                            item.explosion = handler11(def.explosions, def.explosionKeywords, handler7, result.explosionsList, result.explosionDisplayToId)
                            item.swIcon = handler20(item.sword)
                            item.exIcon = handler21(item.explosion)
                            exIcon = item.swIcon
                            item.hasRealSwordIcon = exIcon:find("rbxassetid://", 1, true) ~= nil
                            exIcon = item.exIcon
                            item.hasRealExpIcon = exIcon:find("rbxassetid://", 1, true) ~= nil
                            item.needsResolve = false
                            handler33(item.handles, nil, handler15(item.sword, item.explosion, item.swIcon, item.exIcon), item.swIcon, item.exIcon)
                        end
                        if value2 then
                            result4 = windUI
                            result4:Notify({Title = "Sets", Content = "Loaded live Sword & Explosion icons and IDs!", Duration = 3})
                        end
                    end
                    local sets = child2.Sets
                    local result28 = sets:AddSection("Randomizer", "shuffle")
                    local addButton = result28.AddButton
                    local result29 = ""
                    addButton(result28, result29, {
                        Title = "Load Set Icons",
                        Description = "Loads live Sword & Explosion icons and IDs for all featured sets",
                        Icon = "download",
                        Callback = function()
                            handler34(true)
                        end,
                    })
                    local result30 = nil
                    local result31 = ""
                    local result32 = ""
                    local result33 = ""
                    local result34 = ""
                    local function handler35()
                        local result = result31 == "" and result32 == ""
                        local result2
                        if result then
                            result2 = windUI
                            result2:Notify({Title = "Random Set Preview", Content = "Press Random Set first!", Duration = 2})
                        else
                            result = handler14(result33) or "N/A"
                            result2 = handler14(result34) or "N/A"
                            local result3 = string.format("Random Set | Sword: %s (rbxassetid://%s) | Explosion: %s (rbxassetid://%s)", result31, result, result32, result2)
                            local function handler()
                                lookupGlobal("setclipboard")(result3)
                            end
                            pcall(handler)
                            handler = windUI
                            handler:Notify({
                                Title = "Asset IDs Copied",
                                Content = string.format("Sword ID: %s\nExplosion ID: %s", result, result2),
                                Duration = 3,
                            })
                        end
                    end
                    local addButton2 = result28.AddButton
                    addButton2(result28, "", {
                        Title = "Random Set",
                        Description = "Equips a random Sword + Explosion from itemInfosMod and updates preview",
                        Icon = "dices",
                        Callback = function()
                            local result2
                            if not lookupGlobal("getgenv")().unlockAllEnabled then
                                result2 = handler5
                                pcall(result2, "AerisUnlockAll", true)
                                lookupGlobal("getgenv")().unlockAllEnabled = true
                                result2 = value4
                                pcall(result2)
                            end
                            value()
                            handler4(true)
                            local result3 = {}
                            local result4 = {}
                            local result5 = handler18()
                            local result6, result7, result8, result9, result10
                            if result5 then
                                result7, result8, result9 = pairs(result5)
                                result7, result8, result9 = resolveIterator(result7, result8, result9)
                                for key, item in result7, result8, result9 do
                                    result10 = tostring(key)
                                    table.insert(result3, result10)
                                    result6 = handler20(result10)
                                    if result6:find("rbxassetid://", 1, true) then
                                        table.insert(result4, result10)
                                    end
                                end
                            end
                            local swordsList = #result4
                            if swordsList > 0 then
                                result3 = result4
                            else
                                swordsList = #result3
                                if swordsList == 0 then
                                    swordsList = result.swordsList
                                    result7, swordsList, result9 = ipairs(swordsList)
                                    result7, swordsList, result9 = resolveIterator(result7, swordsList, result9)
                                    for key2, item2 in result7, swordsList, result9 do
                                        table.insert(result3, item2)
                                        result6 = handler20(item2)
                                        if result6:find("rbxassetid://", 1, true) then
                                            table.insert(result4, item2)
                                        end
                                    end
                                    if #result4 > 0 then
                                        result3 = result4
                                    end
                                end
                            end
                            local result11 = {}
                            local result12 = {}
                            local result13 = handler19()
                            local result14, result15, result16, result17
                            if result13 then
                                result17, result10, result14 = pairs(result13)
                                result17, result10, result14 = resolveIterator(result17, result10, result14)
                                for key3, item3 in result17, result10, result14 do
                                    result15 = tostring(key3)
                                    table.insert(result11, result15)
                                    result16 = handler21(result15)
                                    if result16:find("rbxassetid://", 1, true) then
                                        table.insert(result12, result15)
                                    end
                                end
                            end
                            local explosionsList = #result12
                            if explosionsList > 0 then
                                result11 = result12
                            else
                                explosionsList = #result11
                                if explosionsList == 0 then
                                    explosionsList = result.explosionsList
                                    result17, explosionsList, result14 = ipairs(explosionsList)
                                    result17, explosionsList, result14 = resolveIterator(result17, explosionsList, result14)
                                    for key4, item4 in result17, explosionsList, result14 do
                                        table.insert(result11, item4)
                                        result16 = handler21(item4)
                                        if result16:find("rbxassetid://", 1, true) then
                                            table.insert(result12, item4)
                                        end
                                    end
                                    if #result12 > 0 then
                                        result11 = result12
                                    end
                                end
                            end
                            local result18 = #result3 > 0 and result3[math.random(1, #result3)] or (#result27 > 0 and result27[math.random(1, #result27)].sword or "")
                            local result19 = #result11 > 0 and result11[math.random(1, #result11)] or (#result27 > 0 and result27[math.random(1, #result27)].explosion or "")
                            local result20 = handler20(result18)
                            local result21 = handler21(result19)
                            result32 = result19
                            result31 = result18
                            result34 = result21
                            result33 = result20
                            handler33(result30, "Random Set Preview", handler15(result18, result19, result20, result21), result20, result21)
                            local result22 = handler12
                            pcall(result22, "Random Set", result18, result19)
                        end,
                    })
                    local addButton3 = result28.AddButton
                    addButton3(result28, "", {
                        Title = "Random Emotes in Wheel",
                        Description = "Fills all 40 Emote Wheel slots (5 pages x 8) with unique random emotes",
                        Icon = "smile",
                        Callback = function()
                            local result
                            if not lookupGlobal("getgenv")().unlockAllEnabled then
                                result = handler5
                                pcall(result, "AerisUnlockAll", true)
                                lookupGlobal("getgenv")().unlockAllEnabled = true
                                result = value4
                                pcall(result)
                            end
                            value()
                            local result2 = #value5
                            local result3, result4
                            if result2 ~= 0 then
                                result4 = {}
                                result = value5
                                result2, result, result3 = ipairs(result)
                                result2, result, result3 = resolveIterator(result2, result, result3)
                                for key, item in result2, result, result3 do
                                    result4[key] = item
                                end
                                lookupGlobal("getgenv")()._aerisCustomEmoteWheel = {}
                                result = #result4
                                result3 = math.min(40, result)
                                local result5 = 0
                                local result6 = tonumber(result3)
                                local result7, result8
                                for index = result5 + 1, result6 do
                                    result8 = math.random(index, result)
                                    result7 = result4[result8]
                                    result4[result8] = result4[index]
                                    result4[index] = result7
                                    lookupGlobal("getgenv")()._aerisCustomEmoteWheel[index] = result4[index].Id
                                end
                                if result3 < 40 and result > 0 then
                                    result6 = result3 + 1
                                    result6 = tonumber(result6) - 1
                                    for index2 = result6 + 1, 40 do
                                        lookupGlobal("getgenv")()._aerisCustomEmoteWheel[index2] = result4[(index2 - 1) % result + 1].Id
                                    end
                                end
                                value6(false)
                                result6 = windUI
                                result6:Notify({Title = "Random Emotes", Content = "Randomized all 40 Emote Wheel slots!", Duration = 3})
                            else
                                result2 = windUI
                                result2:Notify({
                                    Title = "Random Emotes",
                                    Content = "Emote database is still loading, try again in a second!",
                                    Duration = 3,
                                })
                            end
                        end,
                    })
                    local sets2 = child2.Sets
                    local paragraph = sets2.Paragraph
                    local result35 = {
                        Title = "Random Set Preview",
                        Desc = "Sword: Press 'Random Set' above\nExplosion: Waiting for roll",
                        Image = "dices",
                        ImageSize = 44,
                    }
                    local result36 = {}
                    result36[1] = {Title = "Copy IDs", Icon = "copy", Variant = "Secondary", Callback = handler35}
                    result35.Buttons = result36
                    local result37 = paragraph(sets2, result35)
                    local result38 = {}
                    result38[1] = {Title = "Copy IDs", Primary = false, Callback = handler35}
                    result30 = handler32(result37, "Random Set Preview", "sword", "sparkles", "Sword: Press 'Random Set' above\nExplosion: Waiting for roll", result38)
                    local sets3 = child2.Sets
                    local result39 = sets3:AddSection("Featured Skin Sets", "sparkles")
                    local result40, result41, result42 = ipairs(result18)
                    result40, result41, result42 = resolveIterator(result40, result41, result42)
                    local result43, handler36, result44, handler37, handler38, paragraph2, sets4, result45, title, result46, controlOptions, controlOptions2, result47, controlOptions3, controlOptions4, result48
                    for key, item in result40, result41, result42 do
                        result48 = item.swords[1] or "Unknown"
                        result38 = item.explosions[1] or "Default"
                        result44 = string.format("Sword: %s\nExplosion: %s", result48, result38)
                        handler36 = {
                            def = item,
                            sword = result48,
                            explosion = result38,
                            swIcon = "sword",
                            exIcon = "sparkles",
                            hasRealSwordIcon = false,
                            hasRealExpIcon = false,
                            needsResolve = true,
                            handles = nil,
                        }
                        result43 = handler36
                        table.insert(result27, handler36)
                        local value7, value8 = handler36, item
                        handler36 = function()
                            local result2 = not value7.needsResolve and handler6(value7.sword) and handler7(value7.explosion) and value7.hasRealSwordIcon and value7.hasRealExpIcon
                            if not result2 then


                                value()
                                handler4(true)
                                value7.sword = handler11(value8.swords, value8.swordKeywords, handler6, result.swordsList, result.swordDisplayToId)
                                value7.explosion = handler11(value8.explosions, value8.explosionKeywords, handler7, result.explosionsList, result.explosionDisplayToId)
                                value7.swIcon = handler20(value7.sword)
                                value7.exIcon = handler21(value7.explosion)
                                result2 = value7
                                local exIcon = value7.swIcon
                                result2.hasRealSwordIcon = exIcon:find("rbxassetid://", 1, true) ~= nil
                                result2 = value7
                                exIcon = value7.exIcon
                                result2.hasRealExpIcon = exIcon:find("rbxassetid://", 1, true) ~= nil
                                value7.needsResolve = false
                                handler33(value7.handles, nil, handler15(value7.sword, value7.explosion, value7.swIcon, value7.exIcon), value7.swIcon, value7.exIcon)
                            end
                        end
                        local value9, value10, value11 = handler36, item, result43
                        handler37 = function()
                            value9()
                            handler12(value10.title, value11.sword, value11.explosion)
                        end
                        local value12, value13, value14 = handler36, result43, item
                        handler38 = function()
                            value12()
                            local result = handler14(value13.swIcon) or "N/A"
                            local result2 = handler14(value13.exIcon) or "N/A"
                            local result3 = string.format("%s | Sword: %s (rbxassetid://%s) | Explosion: %s (rbxassetid://%s)", value14.title, value13.sword, result, value13.explosion, result2)
                            local function handler()
                                lookupGlobal("setclipboard")(result3)
                            end
                            pcall(handler)
                            local windUI2 = windUI
                            local notify = windUI2.Notify
                            notify(windUI2, {
                                Title = "Asset IDs Copied",
                                Content = string.format("Sword ID: %s\nExplosion ID: %s", result, result2),
                                Duration = 3,
                            })
                        end
                        sets4 = child2.Sets
                        paragraph2 = sets4.Paragraph
                        result45 = {Title = item.title, Desc = result44, Image = "sword", ImageSize = 44}
                        result46 = {}
                        controlOptions = {Title = "Equip Set", Icon = "sparkles", Variant = "Primary", Callback = handler37}
                        controlOptions2 = {Title = "Copy IDs", Icon = "copy", Variant = "Secondary", Callback = handler38}
                        result46[1] = controlOptions
                        result46[2] = controlOptions2
                        result45.Buttons = result46
                        paragraph2 = paragraph2(sets4, result45)
                        title = item.title
                        result47 = {}
                        controlOptions3 = {Title = "Equip Set", Primary = true, Callback = handler37}
                        controlOptions4 = {Title = "Copy IDs", Primary = false, Callback = handler38}
                        result47[1] = controlOptions3
                        result47[2] = controlOptions4
                        result43.handles = handler32(paragraph2, title, "sword", "sparkles", result44, result47)
                    end
                    task.spawn(function()
                        local result = 0
                        local result2, result3, result4, result5, result6, result7
                        while true do
                            result3 = result + 1
                            if result3 <= 25 then
                                result = result3
                                result4 = true
                                result6 = result26
                                result5, result6, result7 = ipairs(result6)
                                result5, result6, result7 = resolveIterator(result5, result6, result7)
                                for key, item in result5, result6, result7 do
                                    if not item.mounted then
                                        handler31(item)
                                        if item.mounted then
                                            handler33(item, item.currentTitle, item.currentDesc, item.swordIcon, item.explosionIcon)
                                        else
                                            result4 = false
                                        end
                                    end
                                end
                                if result4 then
                                    result2 = 37
                                    break
                                end
                                task.wait(0.2)
                            else
                                result2 = 43
                                break
                            end
                        end
                        if result2 == 37 then
                        end
                    end)
                end
            end)(result47, result29, result48, result30, result44, result54)()
            result84 = false;
            (function(value)
                return function()
                    local misc = child2.Misc
                    local result = misc:AddSection("Unlock All", "sparkles")
                    local addToggle = result.AddToggle
                    addToggle(result, "AerisUnlockAll", {
                        Title = "Unlock All",
                        Description = "Unlocks all Swords, Explosions & Emotes in Shop",
                        Default = false,
                        Callback = function(value2)
                            lookupGlobal("getgenv")().unlockAllEnabled = value2
                            local notify, result, result2
                            if value2 then
                                value()
                                result = windUI2
                                notify = result.Notify
                                result2 = {Title = "Unlock All", Content = "Enabled! Open Shop to equip any Sword/Explosion.", Duration = 3}
                            else
                                result = windUI2
                                notify = result.Notify
                                result2 = {Title = "Unlock All", Content = "Disabled", Duration = 2}
                            end
                            notify(result, result2)
                        end,
                    })
                    lookupGlobal("getgenv")().setSkinChangerToggleUI = function(value)
                        lookupGlobal("getgenv")().skinChanger = value
                        lookupGlobal("getgenv")().skinChangerEnabled = value
                    end
                end
            end)(result30)();
            (function(value, value2, value3)
                return function()
                    local lighting = nil
                    local function handler()
                        if not lighting then
                            lighting = lookupGlobal("cloneref")(game:GetService("Lighting"))
                        end
                        return lighting
                    end
                    local misc = child2.Misc
                    local result = misc:AddSection("Finishers", "sparkles")
                    local result3 = nil
                    local result4 = {}
                    local result5 = false
                    local result6 = ""
                    local result7 = nil
                    local startedAt = 0
                    local result8 = false
                    local result9 = 0
                    local result10 = nil
                    local result11 = nil
                    local result12 = 0
                    local result13 = nil
                    local connection = nil
                    local result14 = nil
                    local function handler2(value, ...)
                        local result = lookupGlobal("getthreadidentity") and lookupGlobal("getthreadidentity")()
                        local result2
                        if lookupGlobal("setthreadidentity") then
                            result2 = lookupGlobal("setthreadidentity")
                            pcall(result2, 2)
                        end
                        local result3 = {pcall(value, ...)}
                        local result4 = result
                        if result then
                            result4 = lookupGlobal("setthreadidentity")
                        end
                        if result4 then
                            local result5 = lookupGlobal("setthreadidentity")
                            pcall(result5, result)
                        end
                        return unpack(result3)
                    end
                    local function handler3()
                        lookupGlobal("getgenv")()._aerisFinisherBackdropActive = false
                        local result = result11
                        local handler2
                        if result then
                            result = result11
                            result11 = nil
                            local value = result
                            handler2 = function()
                                local result = value
                                local result2, result3, result4 = pairs(result)
                                result2, result3, result4 = resolveIterator(result2, result3, result4)
                                local result5, result6, parent
                                for key, item in result2, result3, result4 do
                                    result5 = key
                                    result6 = item
                                    parent = key
                                    if key then
                                        parent = key.Parent
                                    end
                                    if parent then
                                        result5.Haze = result6.Haze
                                        result5.Glare = result6.Glare
                                        result5.Color = result6.Color
                                        result5.Decay = result6.Decay
                                    end
                                end
                            end
                            pcall(handler2)
                        end
                        local result2 = result10
                        if result2 then
                            result2 = result10
                            result10 = nil
                            local value2, value3 = handler(), result2
                            local function handler3()
                                value2.ClockTime = value3.ClockTime
                                value2.Brightness = value3.Brightness
                                value2.Ambient = value3.Ambient
                                value2.OutdoorAmbient = value3.OutdoorAmbient
                                value2.ColorShift_Top = value3.ColorShift_Top
                                value2.ColorShift_Bottom = value3.ColorShift_Bottom
                            end
                            pcall(handler3)
                        end
                        if lookupGlobal("getgenv")().AerisRestoreWorldLighting and lookupGlobal("getgenv")().AerisHasCustomLighting then
                            local aerisRestoreWorldLighting = lookupGlobal("getgenv")().AerisRestoreWorldLighting
                            pcall(aerisRestoreWorldLighting)
                        end
                    end
                    local function handler4(value)
                        local result = not result8
                        if not result then
                            result = result9 + 1
                            result9 = result
                            result = result9
                            lookupGlobal("getgenv")()._aerisFinisherBackdropActive = true
                            local result2 = handler()
                            if not result10 then
                                result10 = {
                                    ClockTime = result2.ClockTime,
                                    Brightness = result2.Brightness,
                                    Ambient = result2.Ambient,
                                    OutdoorAmbient = result2.OutdoorAmbient,
                                    ColorShift_Top = result2.ColorShift_Top,
                                    ColorShift_Bottom = result2.ColorShift_Bottom,
                                }
                            end
                            local result3 = not result11
                            local getChildren
                            if result3 then
                                result11 = {}
                                getChildren = result2.GetChildren
                                local result4
                                result3, getChildren, result4 = ipairs(getChildren(result2))
                                result3, getChildren, result4 = resolveIterator(result3, getChildren, result4)
                                for key, item in result3, getChildren, result4 do
                                    if item:IsA("Atmosphere") then
                                        result11[item] = {Haze = item.Haze, Glare = item.Glare, Color = item.Color, Decay = item.Decay}
                                    end
                                end
                            end
                            getChildren = function()
                                result2.ClockTime = 0
                                result2.Brightness = 1.6
                                result2.Ambient = Color3.fromRGB(150, 150, 150)
                                result2.OutdoorAmbient = Color3.fromRGB(150, 150, 150)
                                result2.ColorShift_Top = Color3.new(0, 0, 0)
                                result2.ColorShift_Bottom = Color3.new(0, 0, 0)
                                local result = result2
                                local getChildren = result.GetChildren
                                local result3, result4, result5 = ipairs(getChildren(result))
                                result3, result4, result5 = resolveIterator(result3, result4, result5)
                                for key, item in result3, result4, result5 do
                                    if item:IsA("Atmosphere") then
                                        item.Haze = 0
                                        item.Glare = 0
                                        item.Color = Color3.new(0, 0, 0)
                                        item.Decay = Color3.new(0, 0, 0)
                                    end
                                end
                            end
                            pcall(getChildren)
                            task.spawn(function()
                                local startedAt = os.clock()
                                local result2 = false
                                local result3, child, character, currentCamera, result4
                                while true do
                                    character = result9
                                    currentCamera = result
                                    if character ~= currentCamera then
                                        result3 = 59
                                        break
                                    end
                                    character = workspace2
                                    child = character:FindFirstChild("Alive")
                                    character = player.Character
                                    currentCamera = not character or not character.Parent
                                    if not currentCamera then
                                        currentCamera = child
                                        if child then
                                            currentCamera = character.Parent ~= child
                                        end
                                    end
                                    if currentCamera then
                                        result3 = 26
                                        break
                                    end
                                    currentCamera = workspace2.CurrentCamera
                                    result4 = currentCamera
                                    if currentCamera then
                                        result4 = currentCamera.CameraType == Enum.CameraType.Scriptable
                                    end
                                    if result4 then
                                        result2 = true
                                    else
                                        if result2 then
                                            result3 = 26
                                            break
                                        end
                                    end
                                    if os.clock() - startedAt >= 7 then
                                        result3 = 26
                                        break
                                    end
                                    task.wait(0.05)
                                end
                                if result3 == 26 then
                                end
                                if result9 == result then
                                    handler3()
                                end
                            end)
                        end
                    end
                    local function handler5(character)
                        local workspace3 = workspace2
                        local child = workspace3:FindFirstChild("Alive")
                        local result = not character or not character.Parent
                        if not result then
                            result = child
                            if child then
                                result = character.Parent ~= child
                            end
                            if not result then
                                result = character:FindFirstChildOfClass("Humanoid")
                                return result ~= nil and result.Health > 0
                            end
                        end
                        return false
                    end
                    local function handler6(value)
                        if value == nil or result12 == value then
                            result9 = result9 + 1
                            local handler = handler3
                            pcall(handler)
                            if connection then
                                handler = function()
                                    local connection2 = connection
                                    connection2:Disconnect()
                                end
                                pcall(handler)
                                connection = nil
                            end
                            if result14 then
                                handler = function()
                                    local result = result14
                                    result:Disconnect()
                                end
                                pcall(handler)
                                result14 = nil
                            end
                            lookupGlobal("getgenv")()._aerisFinisherPoseLock = false
                            local function handler2()
                                local workspace3 = workspace2
                                local child = workspace3:FindFirstChild("Runtime")
                                local child2 = child
                                if child then
                                    child2 = child:FindFirstChild("AerisFinisherVictimClone")
                                end
                                if child2 then
                                    child2:Destroy()
                                end
                            end
                            pcall(handler2)
                            handler2 = function()
                                userInputService.MouseBehavior = Enum.MouseBehavior.Default
                                userInputService.MouseIconEnabled = true
                            end
                            pcall(handler2)
                            handler2 = function()
                                local result = UserSettings()
                                result:GetService("UserGameSettings").RotationType = Enum.RotationType.MovementRelative
                            end
                            pcall(handler2)
                            handler2 = function()
                                local currentCamera = workspace2.CurrentCamera
                                local result = currentCamera
                                if currentCamera then
                                    result = currentCamera.CameraType == Enum.CameraType.Scriptable
                                end
                                if result then
                                    currentCamera.CameraType = Enum.CameraType.Custom
                                end
                            end
                            pcall(handler2)
                            handler = result13
                            result13 = nil
                            local character
                            if handler then
                                handler2 = handler.spinbotWasEnabled
                                if handler2 then
                                    character = not result2
                                    if not character then
                                        character = result2.AerisSpinbot ~= false
                                    end
                                    if character then
                                        lookupGlobal("getgenv")().SpinbotCheckboxEnabled = true
                                    end
                                end
                                handler2 = handler.autoRotate ~= nil
                                if handler2 then
                                    handler2 = handler.autoRotate
                                end
                                if not handler2 then
                                    handler2 = true
                                end
                                character = handler.hum
                                if character then
                                    character = handler.hum.Parent
                                end
                                local handler4
                                if character then
                                    handler4 = function()
                                        handler.hum.AutoRotate = handler2
                                    end
                                    pcall(handler4)
                                else
                                    character = player.Character
                                    handler4 = character
                                    if character then
                                        handler4 = character:FindFirstChildOfClass("Humanoid")
                                    end
                                    if handler4 then
                                        local function handler5()
                                            handler4.AutoRotate = true
                                        end
                                        pcall(handler5)
                                    end
                                end
                            else
                                handler2 = player.Character
                                character = handler2
                                if handler2 then
                                    character = handler2:FindFirstChildOfClass("Humanoid")
                                end
                                if character then
                                    local function handler6()
                                        character.AutoRotate = true
                                    end
                                    pcall(handler6)
                                end
                            end
                        end
                    end
                    local function handler7(value)
                        result12 = result12 + 1
                        local result = result12
                        local handler
                        if connection then
                            handler = function()
                                local connection2 = connection
                                connection2:Disconnect()
                            end
                            pcall(handler)
                            connection = nil
                        end
                        if result14 then
                            handler = function()
                                local result = result14
                                result:Disconnect()
                            end
                            pcall(handler)
                            result14 = nil
                        end
                        local character = typeof(value) == "Instance"
                        if character then
                            character = value
                        end
                        if not character then
                            character = player.Character
                        end
                        local result2 = not handler5(character)
                        local result3
                        if result2 then
                            result3 = handler6
                            pcall(result3, result)
                        else
                            result2 = character:FindFirstChildOfClass("Humanoid")
                            local autoRotate, connection2
                            if not result13 then
                                connection2 = {}
                                connection2.hum = result2
                                autoRotate = result2
                                if result2 then
                                    autoRotate = result2.AutoRotate ~= nil
                                end
                                if autoRotate then
                                    autoRotate = result2.AutoRotate
                                end
                                if not autoRotate then
                                    autoRotate = true
                                end
                                connection2.autoRotate = autoRotate
                                connection2.spinbotWasEnabled = lookupGlobal("getgenv")().SpinbotCheckboxEnabled == true
                                result13 = connection2
                            end
                            lookupGlobal("getgenv")()._aerisFinisherPoseLock = true
                            connection2 = lookupGlobal("getgenv")().SpinbotCheckboxEnabled
                            if connection2 then
                                lookupGlobal("getgenv")().SpinbotCheckboxEnabled = false
                            end
                            if result2 then
                                autoRotate = function()
                                    result2.AutoRotate = false
                                end
                                pcall(autoRotate)
                            end
                            autoRotate = function()
                                userInputService.MouseBehavior = Enum.MouseBehavior.Default
                            end
                            pcall(autoRotate)
                            autoRotate = function()
                                local result = UserSettings()
                                result:GetService("UserGameSettings").RotationType = Enum.RotationType.MovementRelative
                            end
                            pcall(autoRotate)
                            autoRotate = player.CharacterAdded
                            connection2 = autoRotate.Connect(autoRotate, function()
                                local result2 = result12
                                local result3 = result
                                if result2 == result3 then
                                    result2 = handler6
                                    result3 = result
                                    pcall(result2, result3)
                                end
                            end)
                            result14 = connection2
                            connection2 = os.clock()
                            autoRotate = false
                            local renderStepped = runService.RenderStepped
                            connection = renderStepped:Connect(function()
                                local child = result12
                                local character2 = result
                                if child == character2 then
                                    local result2 = os.clock() - connection2
                                    character2 = workspace2
                                    child = character2:FindFirstChild("Alive")
                                    character2 = player.Character
                                    local result3 = character2
                                    if character2 then
                                        result3 = character2:FindFirstChildOfClass("Humanoid")
                                    end
                                    local currentCamera = not character2 or not character2.Parent
                                    if not currentCamera then
                                        currentCamera = child
                                        if child then
                                            currentCamera = character2.Parent ~= child
                                        end
                                    end
                                    if not currentCamera then
                                        currentCamera = character and character2 ~= character
                                    end
                                    if not currentCamera then
                                        currentCamera = not result3
                                    end
                                    if not currentCamera then
                                        currentCamera = result3.Health <= 0
                                    end
                                    local result4, result5
                                    if currentCamera then
                                        result4 = handler6
                                        result5 = result
                                        pcall(result4, result5)
                                    else
                                        currentCamera = workspace2.CurrentCamera
                                        result4 = currentCamera
                                        if currentCamera then
                                            result4 = currentCamera.CameraType == Enum.CameraType.Scriptable
                                        end
                                        local handler, result6
                                        if result4 then
                                            autoRotate = true
                                        else
                                            if autoRotate or result2 >= 0.5 then
                                                handler = handler6
                                                result6 = result
                                                pcall(handler, result6)
                                                return
                                            end
                                        end
                                        if result2 >= 6 then
                                            handler = handler6
                                            result6 = result
                                            pcall(handler, result6)
                                        else
                                            handler = function()
                                                result3.AutoRotate = false
                                            end
                                            pcall(handler)
                                            handler = function()
                                                userInputService.MouseBehavior = Enum.MouseBehavior.Default
                                            end
                                            pcall(handler)
                                            handler = function()
                                                local result = UserSettings()
                                                local userGameSettings = result:GetService("UserGameSettings")
                                                if userGameSettings.RotationType ~= Enum.RotationType.MovementRelative then
                                                    userGameSettings.RotationType = Enum.RotationType.MovementRelative
                                                end
                                            end
                                            pcall(handler)
                                        end
                                    end
                                else
                                    child = handler6
                                    pcall(child)
                                end
                            end)
                            task.delay(6.05, function()
                                local result2 = result12
                                local result3 = result
                                if result2 == result3 then
                                    result2 = handler6
                                    result3 = result
                                    pcall(result2, result3)
                                end
                            end)
                        end
                    end
                    local function handler8(lookVector, value, value2, value3)
                        local result = lookVector
                        local result2 = value
                        local result3 = value2
                        local result4 = value3
                        local function handler()
                            local result5 = {}
                            local result6 = {[1] = "Alive", [2] = "Dead", [3] = "Runtime", [4] = "Balls", [5] = "TrainingBalls"}
                            local result7, result8, result9 = ipairs(result6)
                            result7, result8, result9 = resolveIterator(result7, result8, result9)
                            local child, workspace3
                            for key, item in result7, result8, result9 do
                                workspace3 = workspace2
                                child = workspace3:FindFirstChild(item)
                                if child then
                                    table.insert(result5, child)
                                end
                            end
                            if player.Character then
                                table.insert(result5, player.Character)
                            end
                            local result10 = result3
                            if typeof(result10) == "Instance" then
                                table.insert(result5, result3)
                            end
                            local result11 = result4
                            if typeof(result11) == "Instance" then
                                table.insert(result5, result4)
                            end
                            local result12 = RaycastParams.new()
                            result12.FilterType = Enum.RaycastFilterType.Exclude
                            result12.FilterDescendantsInstances = result5
                            local result13 = Vector3.new(result.X, (result2 or 10) + 8, result.Z)
                            local workspace4 = workspace2
                            local result14 = workspace4:Raycast(result13, Vector3.new(0, -180, 0), result12)
                            local position = result14
                            if result14 then
                                position = result14.Position
                            end
                            if position then
                                return result14.Position + Vector3.new(0, 3, 0)
                            end
                            return nil
                        end
                        local success, result5 = pcall(handler)
                        local new = success
                        if success then
                            new = result5
                        end
                        if not new then
                            new = Vector3.new
                            local x = result.X
                            local result6 = result2
                            if not result2 then
                                result6 = 3
                            end
                            new = new(x, result6, result.Z)
                        end
                        return new
                    end
                    local function handler9(value, value2, value3)
                        local result = value2
                        local child = typeof(value) == "Instance"
                        if child then
                            child = value:FindFirstChild("HumanoidRootPart")
                            if not child then
                                child = value:FindFirstChild("Torso")
                            end
                            if not child then
                                child = value.PrimaryPart
                            end
                        end
                        local child2 = typeof(result) == "Instance"
                        if child2 then
                            child2 = result:FindFirstChild("HumanoidRootPart")
                            if not child2 then
                                child2 = result:FindFirstChild("Torso")
                            end
                            if not child2 then
                                child2 = result.PrimaryPart
                            end
                        end
                        local result2 = typeof(value3) == "CFrame" and value3 or CFrame.new()
                        local position = not child
                        if position then
                            return result2
                        end
                        position = child.Position
                        local position2 = child2
                        if child2 then
                            position2 = child2.Position
                        end
                        if not position2 then
                            position2 = result2.Position
                        end
                        local result3 = Vector3.new(position2.X - position.X, 0, position2.Z - position.Z)
                        local magnitude = result3.Magnitude
                        local unit, lookVector, result4
                        if magnitude >= 0.05 then
                            unit = result3.Unit
                        else
                            lookVector = child.CFrame.LookVector
                            result4 = Vector3.new(lookVector.X, 0, lookVector.Z)
                            unit = result4.Magnitude >= 0.05 and result4.Unit or Vector3.new(0, 0, -1)
                        end
                        lookVector = position2
                        if magnitude < 4 then
                            lookVector = position + unit * 5
                        end
                        result4 = typeof(value3) == "CFrame" and value3.Position.Y or position.Y
                        local result5 = handler8(lookVector, result4, value, result)
                        local result6 = Vector3.new(lookVector.X, result5.Y, lookVector.Z)
                        local handler
                        if value == player.Character and handler5(value) then
                            handler = function()
                                local result = Vector3.new(result6.X, position.Y, result6.Z)
                                if (result - position).Magnitude >= 0.05 then
                                    child.CFrame = CFrame.lookAt(position, result)
                                end
                            end
                            pcall(handler)
                        end
                        if typeof(result) == "Instance" and child2 then
                            handler = function()
                                local result2 = Vector3.new(position.X, result6.Y, position.Z)
                                local result3 = (result2 - result6).Magnitude >= 0.05 and CFrame.lookAt(result6, result2) or CFrame.lookAt(result6, result6 - unit)
                                local result4 = result
                                result4:PivotTo(result3)
                                child2.Anchored = true
                            end
                            pcall(handler)
                        end
                        return CFrame.lookAt(result5, result5 + unit)
                    end
                    local function handler10(value, value2)
                        local result = typeof(value) == "Instance" and value.Parent and value or player.Character
                        local function handler(value)
                            local result = value
                            local archivable = typeof(result) ~= "Instance" or not result.Parent
                            if archivable then
                                return nil
                            end
                            archivable = result.Archivable
                            result.Archivable = true
                            local function handler()
                                local result2 = result
                                return result2:Clone()
                            end
                            local success
                            success, handler = pcall(handler)
                            result.Archivable = archivable
                            local result2 = success
                            if success then
                                result2 = handler
                            end
                            if not result2 then
                                result2 = nil
                            end
                            return result2
                        end
                        local result2 = handler(result)
                        local aerisFinisherVictimClone = result2
                        if not result2 and player.Character and result ~= player.Character then
                            aerisFinisherVictimClone = handler(player.Character)
                        end
                        local parent = not aerisFinisherVictimClone
                        if parent then
                            return value
                        end
                        local result3 = value2
                        local result4 = nil
                        local result5 = nil
                        aerisFinisherVictimClone.Name = "AerisFinisherVictimClone"
                        local getDescendants = aerisFinisherVictimClone.GetDescendants
                        local result6
                        parent, getDescendants, result6 = ipairs(getDescendants(aerisFinisherVictimClone))
                        parent, getDescendants, result6 = resolveIterator(parent, getDescendants, result6)
                        local result7, attribute, handler2
                        for key, item in parent, getDescendants, result6 do
                            result7 = item
                            attribute = item
                            if item then
                                attribute = item.Parent
                            end
                            if attribute then
                                attribute = result7:IsA("Script") or result7:IsA("LocalScript") or result7:IsA("ModuleScript")
                                if attribute then
                                    attribute = pcall
                                    local value3 = result7
                                    handler2 = function()
                                        local result = value3
                                        result:Destroy()
                                    end
                                else
                                    attribute = result7:GetAttribute("AerisRealSword")
                                    if attribute then
                                        attribute = pcall
                                        local value4 = result7
                                        handler2 = function()
                                            local result = value4
                                            result:Destroy()
                                        end
                                    else
                                        if result7:IsA("BasePart") then
                                            result7.CanCollide = false
                                        else
                                            if not result7:IsA("Decal") and not result7:IsA("Texture") then
                                                continue
                                            end
                                        end
                                        result7.LocalTransparencyModifier = 0
                                        continue
                                    end
                                end
                                attribute(handler2)
                            end
                        end
                        parent = aerisFinisherVictimClone:FindFirstChildOfClass("Humanoid")
                        result4 = parent
                        if parent then
                            getDescendants = function()
                                result4.Health = result4.MaxHealth
                                result4.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
                            end
                            pcall(getDescendants)
                        end
                        parent = aerisFinisherVictimClone:FindFirstChild("HumanoidRootPart") or aerisFinisherVictimClone.PrimaryPart
                        result5 = parent
                        if result5 then
                            parent = result5:IsA("BasePart")
                        end
                        if parent then
                            getDescendants = function()
                                local result = result3
                                local result2 = typeof(result)
                                if result2 == "CFrame" then
                                    result2 = aerisFinisherVictimClone
                                    result2:PivotTo(result3)
                                end
                                result5.Anchored = true
                            end
                            pcall(getDescendants)
                        else
                            getDescendants = typeof(result3)
                            if getDescendants == "CFrame" then
                                getDescendants = function()
                                    local aerisFinisherVictimClone2 = aerisFinisherVictimClone
                                    aerisFinisherVictimClone2:PivotTo(result3)
                                end
                                pcall(getDescendants)
                            end
                        end
                        getDescendants = workspace2
                        parent = getDescendants:FindFirstChild("Runtime") or workspace2
                        aerisFinisherVictimClone.Parent = parent
                        getDescendants = debris
                        getDescendants:AddItem(aerisFinisherVictimClone, 9)
                        return aerisFinisherVictimClone
                    end
                    value.cloneVictim = handler10
                    local function handler11(selected, value, value3)
                        local result = typeof(value3) == "CFrame" and value3 or value2(value)
                        local result2 = typeof(value) == "Instance" and value.Name == "AerisFinisherVictimClone" and value.Parent and value or handler10(value, result)
                        local result3 = handler9(selected, result2, result)
                        handler7(selected)
                        handler4(result3)
                        return result2, result3
                    end
                    local function handler12(child)
                        local result = builtinType(child) ~= "table" or lookupGlobal("getgenv")()._origPlayFinisher
                        if not result then
                            local playFinisher = child.PlayFinisher
                            result = builtinType(playFinisher) ~= "function"
                        end
                        if not result then
                            lookupGlobal("getgenv")()._origPlayFinisher = child.PlayFinisher
                            child.PlayFinisher = function(selected, selected2, value2, value3, value4, ...)
                                local result = builtinType(selected)
                                local character, result2
                                if result ~= "table" then
                                    character = value.enabled and value.selected ~= "" and value.selected ~= "None"
                                    if character then
                                        character = player.Character
                                        result = (selected2 == character or typeof(selected2) == "Instance" and selected2.Name == player.Name) and handler5(character)
                                        if result then
                                            selected = value.selected
                                            startedAt = os.clock()
                                            result, result2 = handler11(selected2, value2, value3)
                                            value3 = result2
                                            value2 = result
                                        end
                                    end
                                else
                                    character = value.enabled and value.selected ~= "" and value.selected ~= "None"
                                    if character then
                                        character = player.Character
                                        result = (value2 == character or typeof(value2) == "Instance" and value2.Name == player.Name) and handler5(character)
                                        if result then
                                            selected2 = value.selected
                                            startedAt = os.clock()
                                            result, result2 = handler11(value2, value3, value4)
                                            value4 = result2
                                            value3 = result
                                        end
                                    end
                                end
                                return lookupGlobal("getgenv")()._origPlayFinisher(selected, selected2, value2, value3, value4, ...)
                            end
                        end
                    end
                    local function handler13()
                        if result3 then
                            handler12(result3)
                        end
                        local child = result5 and #result4 > 0
                        if not child then
                            local result = replicatedStorage
                            child = result:FindFirstChild("Controllers")
                            local child2 = child
                            child = not child
                            if not child then
                                child = child2:FindFirstChild("FinishersController") or child2:FindFirstChild("FinishersController", true)
                                local child3 = child
                                child = not child or not child:IsA("ModuleScript")
                                if not child then
                                    child = safeRequire(child3)
                                    result = builtinType(child)
                                    if result == "table" then
                                        result3 = child
                                        handler12(child)
                                        child = builtinRawget(child, "_finishers") or builtinRawget(child, "Finishers") or child._finishers
                                        result = builtinType(child)
                                        if result == "table" then
                                            local result2 = {}
                                            table.clear(result4)
                                            local result6
                                            child, result, result6 = pairs(child)
                                            child, result, result6 = resolveIterator(child, result, result6)
                                            local result7, name
                                            for key, item in child, result, result6 do
                                                result7 = nil
                                                name = builtinType(key) == "string" and key ~= ""
                                                if name then
                                                    name = key
                                                else
                                                    if typeof(item) ~= "Instance" then
                                                        if builtinType(item) ~= "table" then
                                                            if builtinType(item) ~= "string" then
                                                                name = result7
                                                                if result7 then
                                                                    name = result7 ~= ""
                                                                end
                                                                if name then
                                                                    name = result7 ~= "None"
                                                                end
                                                                if name then
                                                                    name = not result2[result7]
                                                                end
                                                                if name then
                                                                    result2[result7] = true
                                                                    table.insert(result4, result7)
                                                                    continue
                                                                end
                                                                continue
                                                            end
                                                            name = item
                                                        else
                                                            name = tostring(item.DisplayName or item.Name or item.Id or "")
                                                        end
                                                    else
                                                        name = item.Name
                                                    end
                                                end
                                                result7 = name
                                                name = name
                                                if result7 then
                                                    name = result7 ~= ""
                                                end
                                                if name then
                                                    name = result7 ~= "None"
                                                end
                                                if name then
                                                    name = not result2[result7]
                                                end
                                                if name then
                                                    result2[result7] = true
                                                    table.insert(result4, result7)
                                                end
                                            end
                                            table.sort(result4)
                                        end
                                        result5 = #result4 > 0
                                    end
                                end
                            end
                        end
                    end
                    local function handler14(value, value2)
                        handler13()
                        local result = value2
                        if not value2 then
                            result = 25
                        end
                        local lower = string.lower
                        local result2 = tostring
                        local result3 = value
                        if not value then
                            result3 = ""
                        end
                        local result5 = lower(result2(result3))
                        local result6 = {}
                        local result7 = result4
                        local result8, result9, result10 = ipairs(result7)
                        result8, result9, result10 = resolveIterator(result8, result9, result10)
                        local matched = false
                        for key, item in result8, result9, result10 do
                            if result5 == "" or string.find(string.lower(item), result5, 1, true) then
                                table.insert(result6, item)
                                if #result6 >= result then
                                    matched = true
                                    break
                                end
                            end
                        end
                        if matched then
                        end
                        if #result6 == 0 then
                            table.insert(result6, "None")
                        end
                        return result6
                    end
                    local function handler15(value2, value3)
                        local result = not result7
                        if not result then
                            result = handler14(value2, 25)
                            local result2 = value3
                            if value3 then
                                result2 = table.find(result, value3)
                            end
                            if result2 then
                                result2 = value3
                            end
                            if not result2 then
                                result2 = table.find(result, result6)
                                if result2 then
                                    result2 = result6
                                end
                            end
                            if not result2 then
                                result2 = result[1]
                            end
                            local function handler()
                                local result3
                                if result7.Refresh then
                                    result3 = result7
                                    result3:Refresh(result, result2)
                                else
                                    if result7.SetValues then
                                        result3 = result7
                                        result3:SetValues(result)
                                    end
                                end
                            end
                            pcall(handler)
                            if result2 ~= "None" then
                                result6 = result2
                                value.selected = result2
                            end
                        end
                    end
                    local function handler16(value, value2, value3, value4)
                        handler13()
                        local result = not result3 or builtinType(value) ~= "string" or value == "" or value == "None"
                        if not result then
                            result = lookupGlobal("getgenv")()._origPlayFinisher or result3.PlayFinisher
                            local result2 = result
                            local result4 = builtinType(result)
                            if result4 == "function" then
                                result = player.Character or value3
                                local result5 = result
                                result = not handler5(result)
                                if result then
                                    result4 = handler6
                                    pcall(result4)
                                else
                                    result, result4 = handler11(result5, value2, value4)
                                    local result6 = result4
                                    result4 = workspace2
                                    local result7 = result4:GetServerTimeNow()
                                    return handler2(result2, result3, value, result5, result, result6, result7)
                                end
                            end
                        end
                        return false
                    end
                    value.trigger = function(value2, value3, value4)
                        local startedAt2 = os.clock()
                        if not (startedAt2 - startedAt < 1.2) then
                            startedAt = startedAt2
                            if value.enabled and value.selected ~= "" and value.selected ~= "None" then
                                handler16(value.selected, value2, value3, value4)
                            end
                        end
                    end
                    value.refreshDropdown = function(value2)
                        if builtinType(value2) == "string" and value2 ~= "" and value2 ~= "None" then
                            result6 = value2
                            value.selected = value2
                            handler15(value2, value2)
                        end
                    end
                    local result15 = {[1] = "None"}
                    result6 = ""
                    value.selected = ""
                    local addToggle = result.AddToggle
                    addToggle(result, "AerisCustomFinisherEnabled", {
                        Title = "Custom Finisher",
                        Description = "Plays selected finisher on final 1v1 winning kill",
                        Default = false,
                        Callback = function(value2)
                            value.enabled = value2
                            if value2 then
                                handler13()
                                value3()
                                handler15("")
                            end
                        end,
                    })
                    local addToggle2 = result.AddToggle
                    addToggle2(result, "AerisFinisherDarkBackdrop", {
                        Title = "Finisher Dark Backdrop",
                        Description = "Temporarily switches sky to night with lit characters during custom finisher",
                        Default = false,
                        Callback = function(value)
                            result8 = value
                        end,
                    })
                    local addInput = result.AddInput
                    addInput(result, "", {
                        Title = "Filter Finisher",
                        Placeholder = "Search finisher name...",
                        Default = "",
                        Callback = function(value)
                            local result = tostring
                            local result2 = value
                            if not value then
                                result2 = ""
                            end
                            if result(result2) ~= "" or result5 then
                                handler15(value)
                            end
                        end,
                    })
                    local addDropdown = result.AddDropdown
                    result7 = addDropdown(result, "AerisSelectedFinisher", {
                        Title = "Select Finisher",
                        Values = result15,
                        Default = result15[1],
                        Multi = false,
                        Callback = function(value2)
                            if value2 ~= "None" then
                                result6 = value2
                                value.selected = value2
                            end
                        end,
                    })
                    local addButton = result.AddButton
                    addButton(result, "", {
                        Title = "Refresh Finishers",
                        Description = "Loads available finishers list into the selector",
                        Icon = "refresh-cw",
                        Callback = function()
                            handler15("")
                            local windUI2 = windUI
                            local notify = windUI2.Notify
                            notify(windUI2, {
                                Title = "Finishers",
                                Content = #result4 > 0 and string.format("Loaded %d finishers!", #result4) or "No finishers found yet.",
                                Duration = 2.5,
                            })
                        end,
                    })
                    local addButton2 = result.AddButton
                    addButton2(result, "", {
                        Title = "Preview Finisher",
                        Description = "Opens the official finisher showroom preview",
                        Icon = "play",
                        Callback = function()
                            handler13()
                            if result6 == "" or result6 == "None" then
                                handler15("")
                            end
                            local result = result6 == "" or result6 == "None"
                            local notify, preview
                            if result then
                                notify = windUI
                                notify:Notify({Title = "Finishers", Content = "Select a finisher first!", Duration = 2.5})
                            else
                                result = false
                                notify = result3
                                if notify then
                                    preview = result3.Preview
                                    notify = builtinType(preview) == "function"
                                end
                                if notify then
                                    result = handler2(result3.Preview, result3, result6)
                                end
                                local windUI2 = windUI
                                notify = windUI2.Notify
                                local result2 = {Title = "Finishers"}
                                local result4 = result
                                if result then
                                    result4 = "Previewing: " .. result6
                                end
                                if not result4 then
                                    result4 = "Could not preview: " .. result6
                                end
                                result2.Content = result4
                                result2.Duration = 2.5
                                notify(windUI2, result2)
                            end
                        end,
                    })
                end
            end)(result27, handler14, result29)();
            (function(value, value2, value3, value4)
                return function()
                    local misc = child2.Misc
                    local result = misc:AddSection("Camera FOV", "monitor")
                    local addToggle = result.AddToggle
                    addToggle(result, "AerisFOVEnabled", {
                        Title = "Enable FOV",
                        Description = "Overrides camera Field of View",
                        Default = false,
                        Callback = function(value)
                            lookupGlobal("getgenv")().CameraEnabled = value
                            local currentCamera = workspace2.CurrentCamera
                            local fOVLoop
                            if value then
                                lookupGlobal("getgenv")().CameraFOV = lookupGlobal("getgenv")().CameraFOV or 70
                                currentCamera.FieldOfView = lookupGlobal("getgenv")().CameraFOV
                                local result = not lookupGlobal("getgenv")().FOVLoop
                                if result then
                                    result = lookupGlobal("getgenv")()
                                    local renderStepped = runService.RenderStepped
                                    result.FOVLoop = renderStepped:Connect(function()
                                        if lookupGlobal("getgenv")().CameraEnabled and workspace2.CurrentCamera then
                                            workspace2.CurrentCamera.FieldOfView = lookupGlobal("getgenv")().CameraFOV
                                        end
                                    end)
                                end
                            else
                                if currentCamera then
                                    currentCamera.FieldOfView = 70
                                end
                                fOVLoop = lookupGlobal("getgenv")()
                                if fOVLoop.FOVLoop then
                                    fOVLoop = lookupGlobal("getgenv")().FOVLoop
                                    fOVLoop:Disconnect()
                                    lookupGlobal("getgenv")().FOVLoop = nil
                                end
                            end
                        end,
                    })
                    local addSlider = result.AddSlider
                    addSlider(result, "AerisFOVValue", {
                        Title = "Camera FOV",
                        Default = 70,
                        Min = 50,
                        Max = 120,
                        Rounding = 0,
                        Callback = function(value)
                            lookupGlobal("getgenv")().CameraFOV = value
                            if lookupGlobal("getgenv")().CameraEnabled and workspace2.CurrentCamera then
                                workspace2.CurrentCamera.FieldOfView = value
                            end
                        end,
                    })
                    local misc2 = child2.Misc
                    local result2 = misc2:AddSection("Character Modifiers", "user")
                    local addToggle2 = result2.AddToggle
                    addToggle2(result2, "AerisCharacterEnabled", {
                        Title = "Enable Character Modifiers",
                        Description = "Master switch for speed, jump, spin, gravity & hip height",
                        Default = false,
                        Callback = function(value2)
                            value(value2)
                        end,
                    })
                    local addToggle3 = result2.AddToggle
                    addToggle3(result2, "AerisInfiniteJump", {
                        Title = "Infinite Jump",
                        Default = false,
                        Callback = function(value)
                            value2(value)
                        end,
                    })
                    local addToggle4 = result2.AddToggle
                    addToggle4(result2, "AerisSpinbot", {
                        Title = "Spin",
                        Default = false,
                        Callback = function(value)
                            lookupGlobal("getgenv")().SpinbotCheckboxEnabled = value
                            local character = not value and lookupGlobal("getgenv")().CharacterModifierEnabled
                            if character then
                                character = player.Character
                                local child = character
                                if character then
                                    child = character:FindFirstChild("Humanoid")
                                end
                                if child then
                                    child = lookupGlobal("getgenv")().OriginalValues
                                end
                                if child then
                                    character.Humanoid.AutoRotate = lookupGlobal("getgenv")().OriginalValues.AutoRotate or true
                                end
                            end
                        end,
                    })
                    local addSlider2 = result2.AddSlider
                    addSlider2(result2, "AerisSpinSpeed", {
                        Title = "Spin Speed",
                        Default = 5,
                        Min = 1,
                        Max = 50,
                        Rounding = 0,
                        Callback = function(value)
                            lookupGlobal("getgenv")().CustomSpinSpeed = value
                        end,
                    })
                    local addToggle5 = result2.AddToggle
                    addToggle5(result2, "AerisWalkSpeedToggle", {
                        Title = "Walk Speed",
                        Default = false,
                        Callback = function(value)
                            lookupGlobal("getgenv")().WalkspeedCheckboxEnabled = value
                            local character = not value and lookupGlobal("getgenv")().CharacterModifierEnabled
                            if character then
                                character = player.Character
                                local child = character
                                if character then
                                    child = character:FindFirstChild("Humanoid")
                                end
                                if child then
                                    child = lookupGlobal("getgenv")().OriginalValues
                                end
                                if child then
                                    character.Humanoid.WalkSpeed = lookupGlobal("getgenv")().OriginalValues.WalkSpeed or 16
                                end
                            end
                        end,
                    })
                    local addSlider3 = result2.AddSlider
                    addSlider3(result2, "AerisWalkSpeedValue", {
                        Title = "Walk Speed Value",
                        Default = 36,
                        Min = 16,
                        Max = 500,
                        Rounding = 0,
                        Callback = function(value)
                            lookupGlobal("getgenv")().CustomWalkSpeed = value
                            local character = lookupGlobal("getgenv")().CharacterModifierEnabled and lookupGlobal("getgenv")().WalkspeedCheckboxEnabled
                            if character then
                                character = player.Character
                                local child = character
                                if character then
                                    child = character:FindFirstChild("Humanoid")
                                end
                                if child then
                                    character.Humanoid.WalkSpeed = value
                                end
                            end
                        end,
                    })
                    local addToggle6 = result2.AddToggle
                    addToggle6(result2, "AerisJumpPowerToggle", {
                        Title = "Jump Power",
                        Default = false,
                        Callback = function(value)
                            lookupGlobal("getgenv")().JumpPowerCheckboxEnabled = value
                            local character = not value and lookupGlobal("getgenv")().CharacterModifierEnabled
                            if character then
                                character = player.Character
                                local child = character
                                if character then
                                    child = character:FindFirstChild("Humanoid")
                                end
                                if child then
                                    child = lookupGlobal("getgenv")().OriginalValues
                                end
                                if child then
                                    child = character.Humanoid
                                    if child.UseJumpPower then
                                        child.JumpPower = lookupGlobal("getgenv")().OriginalValues.JumpPower or 50
                                    else
                                        child.JumpHeight = lookupGlobal("getgenv")().OriginalValues.JumpHeight or 7.2
                                    end
                                end
                            end
                        end,
                    })
                    local addSlider4 = result2.AddSlider
                    addSlider4(result2, "AerisJumpPowerValue", {
                        Title = "Jump Power Value",
                        Default = 50,
                        Min = 50,
                        Max = 200,
                        Rounding = 0,
                        Callback = function(value)
                            lookupGlobal("getgenv")().CustomJumpPower = value
                            lookupGlobal("getgenv")().CustomJumpHeight = value * 0.144
                            local character = lookupGlobal("getgenv")().CharacterModifierEnabled and lookupGlobal("getgenv")().JumpPowerCheckboxEnabled
                            if character then
                                character = player.Character
                                local child = character
                                if character then
                                    child = character:FindFirstChild("Humanoid")
                                end
                                if child then
                                    child = character.Humanoid
                                    if child.UseJumpPower then
                                        child.JumpPower = value
                                    else
                                        child.JumpHeight = value * 0.144
                                    end
                                end
                            end
                        end,
                    })
                    local addToggle7 = result2.AddToggle
                    addToggle7(result2, "AerisGravityToggle", {
                        Title = "Gravity",
                        Default = false,
                        Callback = function(value)
                            lookupGlobal("getgenv")().GravityCheckboxEnabled = value
                            if not value and lookupGlobal("getgenv")().CharacterModifierEnabled then
                                workspace3.Gravity = 196.2
                            end
                        end,
                    })
                    local addSlider5 = result2.AddSlider
                    local result3 = "AerisGravityValue"
                    addSlider5(result2, result3, {
                        Title = "Gravity Value",
                        Default = 196.2,
                        Min = 0,
                        Max = 400,
                        Rounding = 1,
                        Callback = function(value)
                            lookupGlobal("getgenv")().CustomGravity = value
                            if lookupGlobal("getgenv")().CharacterModifierEnabled and lookupGlobal("getgenv")().GravityCheckboxEnabled then
                                workspace3.Gravity = value
                            end
                        end,
                    })
                    local addToggle8 = result2.AddToggle
                    local result4 = "AerisHipHeightToggle"
                    addToggle8(result2, result4, {
                        Title = "Hip Height",
                        Default = false,
                        Callback = function(value)
                            lookupGlobal("getgenv")().HipHeightCheckboxEnabled = value
                            local character = not value and lookupGlobal("getgenv")().CharacterModifierEnabled
                            if character then
                                character = player.Character
                                local child = character
                                if character then
                                    child = character:FindFirstChild("Humanoid")
                                end
                                if child then
                                    child = lookupGlobal("getgenv")().OriginalValues
                                end
                                if child then
                                    character.Humanoid.HipHeight = lookupGlobal("getgenv")().OriginalValues.HipHeight or 0
                                end
                            end
                        end,
                    })
                    local addSlider6 = result2.AddSlider
                    addSlider6(result2, "AerisHipHeightValue", {
                        Title = "Hip Height Value",
                        Default = 0,
                        Min = -5,
                        Max = 20,
                        Rounding = 1,
                        Callback = function(value)
                            lookupGlobal("getgenv")().CustomHipHeight = value
                            local character = lookupGlobal("getgenv")().CharacterModifierEnabled and lookupGlobal("getgenv")().HipHeightCheckboxEnabled
                            if character then
                                character = player.Character
                                local child = character
                                if character then
                                    child = character:FindFirstChild("Humanoid")
                                end
                                if child then
                                    character.Humanoid.HipHeight = value
                                end
                            end
                        end,
                    })
                    local result5 = false
                    local connection = nil
                    local misc3 = child2.Misc
                    local result7 = misc3:AddSection("Other Misc", "settings")
                    local addToggle9 = result7.AddToggle
                    addToggle9(result7, "AerisAutoJump", {
                        Title = "Auto Jump",
                        Description = "Automatically jumps when grounded",
                        Default = false,
                        Callback = function(value)
                            result84 = value
                            local heartbeat
                            if value then
                                if not connection then
                                    heartbeat = runService.Heartbeat
                                    connection = heartbeat:Connect(function()
                                        local character = not result84
                                        if not character then
                                            character = player.Character
                                            local result = character
                                            if character then
                                                result = character:FindFirstChildOfClass("Humanoid")
                                            end
                                            if result then
                                                local result2 = result.FloorMaterial ~= Enum.Material.Air
                                                local result3 = result2
                                                if result2 then
                                                    result3 = not result5
                                                end
                                                if result3 then
                                                    result:ChangeState(Enum.HumanoidStateType.Jumping)
                                                end
                                                result5 = result2
                                            end
                                        end
                                    end)
                                end
                            else
                                result5 = false
                                if connection then
                                    heartbeat = connection
                                    heartbeat:Disconnect()
                                    connection = nil
                                end
                            end
                            local windUI = windUI2
                            local notify = windUI.Notify
                            local result = {Title = "Auto Jump"}
                            local result2 = value
                            if value then
                                result2 = "ON"
                            end
                            if not result2 then
                                result2 = "OFF"
                            end
                            result.Content = result2
                            result.Duration = 1.5
                            notify(windUI, result)
                        end,
                    })
                    local addToggle10 = result7.AddToggle
                    addToggle10(result7, "AerisHeadlessToggle", {
                        Title = "Headless",
                        Description = "Makes your character headless",
                        Default = false,
                        Callback = function(value)
                            result6.__properties.__headless_enabled = value
                            local character = player.Character
                            local headless
                            if character then
                                if value then
                                    headless = value3.Headless
                                else
                                    headless = value3.Restore_Head
                                end
                                headless(character)
                            end
                            local windUI = windUI2
                            local notify = windUI.Notify
                            local result = {Title = "Headless"}
                            local result2 = value
                            if value then
                                result2 = "Enabled"
                            end
                            if not result2 then
                                result2 = "Disabled"
                            end
                            result.Content = result2
                            result.Duration = 2
                            notify(windUI, result)
                        end,
                    })
                    local addToggle11 = result7.AddToggle
                    addToggle11(result7, "AerisKorbloxToggle", {
                        Title = "Korblox",
                        Description = "Gives you Korblox leg",
                        Default = false,
                        Callback = function(value)
                            result6.__properties.__korblox_enabled = value
                            local character = player.Character
                            local korblox
                            if character then
                                if value then
                                    korblox = value3.Korblox
                                else
                                    korblox = value3.Restore_Leg
                                end
                                korblox(character)
                            end
                            local windUI = windUI2
                            local notify = windUI.Notify
                            local result = {Title = "Korblox"}
                            local result2 = value
                            if value then
                                result2 = "Enabled"
                            end
                            if not result2 then
                                result2 = "Disabled"
                            end
                            result.Content = result2
                            result.Duration = 2
                            notify(windUI, result)
                        end,
                    })
                    local addToggle12 = result7.AddToggle
                    addToggle12(result7, "AerisThunderDashToggle", {
                        Title = "Thunder Dash",
                        Description = "Removes all ability cooldowns (Infinite Thunder Dash)",
                        Default = false,
                        Callback = function(value)
                            local notify, result, result2
                            if value then
                                result = value4
                                result:Enable()
                                result = windUI2
                                notify = result.Notify
                                result2 = {Title = "Thunder Dash", Content = "Enabled - Infinite Abilities!", Duration = 3}
                            else
                                result = value4
                                result:Disable()
                                result = windUI2
                                notify = result.Notify
                                result2 = {Title = "Thunder Dash", Content = "Disabled", Duration = 2}
                            end
                            notify(result, result2)
                        end,
                    })
                    local result8 = {}
                    local addToggle13 = result7.AddToggle
                    addToggle13(result7, "AerisNoRender", {
                        Title = "No Render",
                        Description = "Disables ClientFX for FPS boost",
                        Default = false,
                        Callback = function(value)
                            local child = player.PlayerScripts
                            local child2 = child:FindFirstChild("EffectScripts")
                            if child2 then
                                child = child2:FindFirstChild("ClientFX")
                                if child then
                                    child.Disabled = value
                                end
                            end
                            if value then
                                child = result8
                                local childAdded = workspace2.Runtime.ChildAdded
                                child["No Render"] = childAdded:Connect(function(value)
                                    local debris2 = debris
                                    debris2:AddItem(value, 0)
                                end)
                            else
                                local noRender = result8
                                if noRender["No Render"] then
                                    noRender = result8["No Render"]
                                    noRender:Disconnect()
                                    result8["No Render"] = nil
                                end
                            end
                        end,
                    })
                end
            end)(result36, handler22, result41, onClientEvent)();
            (function()
                local misc = child2.Misc
                local result = misc:AddSection("Utilities & QoL", "wrench")
                local result2 = false
                local result3 = "Aeris User"
                local result4 = {}
                local result5 = {}
                local result6 = {}
                local result7 = {}
                local result8 = {}
                local function handler(value)
                    local result = tostring
                    local result2 = value
                    if not value then
                        result2 = ""
                    end
                    local result3 = result(result2)
                    local result4 = result3:gsub("^%s+", "")
                    local result5 = result4:gsub("%s+$", "")
                    if result5 ~= "" then
                        return result5
                    end
                    return "Aeris User"
                end
                local function handler2(handler2, value)
                    local result = builtinType(handler2) ~= "string" or handler2 == ""
                    if not result then
                        result = handler(value)
                        local result2 = tostring(player.Name or "")
                        local result3 = tostring(player.DisplayName or "")
                        local result4 = {}
                        if result2 ~= "" then
                            table.insert(result4, "@" .. result2)
                            table.insert(result4, result2)
                        end
                        if result3 ~= "" then
                            table.insert(result4, "@" .. result3)
                            table.insert(result4, result3)
                        end
                        local result5 = {}
                        local result6 = {}
                        local result7, result8, result9 = ipairs(result4)
                        result7, result8, result9 = resolveIterator(result7, result8, result9)
                        for key, item in result7, result8, result9 do
                            if not result5[item] then
                                result5[item] = true
                                table.insert(result6, item)
                            end
                        end
                        table.sort(result6, function(value, value2)
                            return #value > #value2
                        end)
                        result8 = #result6
                        local result10, result11
                        if result8 ~= 0 then
                            result7 = {}
                            result8 = 1
                            result9 = false
                            local result12 = #handler2
                            local result13, result14, result15, result16, result17, result18, result19
                            while true do
                                if result8 <= result12 then
                                    result10 = nil
                                    result11 = nil
                                    result14, result15, result16 = ipairs(result6)
                                    result14, result15, result16 = resolveIterator(result14, result15, result16)
                                    for key2, item2 in result14, result15, result16 do
                                        result17, result18 = handler2:find(item2, result8, true)
                                        result19 = result17
                                        if result17 then
                                            result19 = not result10 or result17 < result10 or result17 == result10 and result18 - result17 > result11 - result10
                                        end
                                        if result19 then
                                            result11 = result18
                                            result10 = result17
                                        end
                                    end
                                    if result10 then
                                        if result10 > result8 then
                                            table.insert(result7, handler2:sub(result8, result10 - 1))
                                        end
                                        table.insert(result7, result)
                                        result9 = true
                                        result8 = result11 + 1
                                    else
                                        result13 = 136
                                        break
                                    end
                                else
                                    result13 = 168
                                    break
                                end
                            end
                            if result13 == 136 then
                                table.insert(result7, handler2:sub(result8))
                            end
                            result10 = result9
                            if result9 then
                                result10 = table.concat(result7)
                            end
                            if not result10 then
                                result10 = handler2
                            end
                            return result10, result9
                        end
                    end
                    return handler2, false
                end
                local function handler3(value)
                    local result = value
                    local result2 = nil
                    local function handler()
                        result2 = getGuiParent()
                    end
                    pcall(handler)
                    local function handler2()
                        local parent = result
                        local result3 = parent:FindFirstAncestorWhichIsA("LayerCollector")
                        if not result3 then
                            parent = result
                            result3 = parent:FindFirstAncestorOfClass("Folder")
                        end
                        local result4, result5
                        if result3 then
                            parent = tostring(result3.Name or "")
                            if parent ~= "Aeris_WindUI_Toggle" and parent ~= "Aeris_KeyPrompt" and parent ~= "Aeris_Splash" and parent ~= "Aeris_UnsupportedExecutor" and parent ~= "AerisESPFolder" and not parent:find("WindUI", 1, true) then
                                local result6 = parent:find("Aeris", 1, true) and result2 and result3:IsDescendantOf(result2)
                                if not result6 then
                                    result6 = createWindow and createWindow.UIElements and createWindow.UIElements.Main
                                    if result6 then
                                        local result7 = result
                                        result6 = result7:IsDescendantOf(createWindow.UIElements.Main)
                                    end
                                    if not result6 then
                                        parent = result
                                        while true do
                                            result5 = parent
                                            if parent then
                                                result5 = parent ~= game
                                            end
                                            if result5 then
                                                result5 = parent == createWindow or createWindow and createWindow.UIElements and parent == createWindow.UIElements.Main
                                                if result5 then
                                                    result4 = 235
                                                    break
                                                end
                                                result5 = tostring(parent.Name or "")
                                                if not result5:find("WindUI", 1, true) and result5 ~= "Aeris_WindUI_Toggle" then
                                                    parent = parent.Parent
                                                else
                                                    result4 = 235
                                                    break
                                                end
                                            else
                                                result4 = 347
                                                break
                                            end
                                        end
                                        if result4 ~= 235 then
                                            return false
                                        end
                                    end
                                end
                            end
                        else
                            parent = result
                            while true do
                                result5 = parent
                                if parent then
                                    result5 = parent ~= game
                                end
                                if result5 then
                                    result5 = parent == createWindow or createWindow and createWindow.UIElements and parent == createWindow.UIElements.Main
                                    if result5 then
                                        result4 = 235
                                        break
                                    end
                                    result5 = tostring(parent.Name or "")
                                    if not result5:find("WindUI", 1, true) and result5 ~= "Aeris_WindUI_Toggle" then
                                        parent = parent.Parent
                                    else
                                        result4 = 235
                                        break
                                    end
                                else
                                    result4 = 347
                                    break
                                end
                            end
                            if result4 ~= 235 then
                                return false
                            end
                        end
                        return true
                    end
                    local success, result3 = pcall(handler2)
                    local result4 = success
                    if success then
                        result4 = result3 == true
                    end
                    return result4
                end
                local function handler4(value, value2)
                    local result = value
                    local success = not result2
                    local attribute, handler
                    if not success then
                        handler = result7
                        attribute = value
                        success = handler[value]
                    end
                    if not success then
                        local value3 = result
                        handler = function()
                            return value3.Text
                        end
                        success, handler = pcall(handler)
                        attribute = not success
                        if not attribute then
                            attribute = builtinType(handler) ~= "string"
                        end
                        if not attribute then
                            attribute = nil
                            local value4 = result
                            local function handler3()
                                local result = value4
                                attribute = result:GetAttribute("AerisOrigText")
                            end
                            pcall(handler3)
                            local result4, handler4, result5, handler5
                            if value2 then
                                result4 = result8[result] == handler and attribute ~= nil
                                if not result4 then
                                    result4, handler3 = handler2(handler, result3)
                                    if handler3 then
                                        attribute = handler
                                        local value5, value6 = result, handler
                                        handler5 = function()
                                            local result = value5
                                            result:SetAttribute("AerisOrigText", value6)
                                        end
                                        pcall(handler5)
                                    else
                                        if attribute ~= nil then
                                            local value7 = result
                                            handler5 = function()
                                                local result = value7
                                                result:SetAttribute("AerisOrigText", nil)
                                            end
                                            pcall(handler5)
                                            result8[result] = nil
                                            return
                                        end
                                    end
                                    result4 = builtinType(attribute) == "string" and attribute or handler
                                    handler3, result5 = handler2(result4, result3)
                                    if result5 then
                                        handler4 = builtinType(attribute)
                                        if handler4 ~= "string" then
                                            local value8, value9 = result, result4
                                            handler4 = function()
                                                local result = value8
                                                result:SetAttribute("AerisOrigText", value9)
                                            end
                                            pcall(handler4)
                                        end
                                        result6[result] = true
                                        result8[result] = handler3
                                        if handler ~= handler3 then
                                            result7[result] = true
                                            local value10, text = result, handler3
                                            handler4 = function()
                                                value10.Text = text
                                            end
                                            pcall(handler4)
                                            result7[result] = nil
                                        end
                                    end
                                end
                                return
                            end
                            result4 = builtinType(attribute) == "string" and attribute or handler
                            handler3, result5 = handler2(result4, result3)
                            if result5 then
                                handler4 = builtinType(attribute)
                                if handler4 ~= "string" then
                                    local value11, value12 = result, result4
                                    handler4 = function()
                                        local result = value11
                                        result:SetAttribute("AerisOrigText", value12)
                                    end
                                    pcall(handler4)
                                end
                                result6[result] = true
                                result8[result] = handler3
                                if handler ~= handler3 then
                                    result7[result] = true
                                    local value13, text2 = result, handler3
                                    handler4 = function()
                                        value13.Text = text2
                                    end
                                    pcall(handler4)
                                    result7[result] = nil
                                end
                            end
                        end
                    end
                end
                local function handler5(item)
                    local result = item
                    local success = not result2 or not result
                    if not success then
                        local function handler()
                            local result2 = result
                            local result3 = result2:IsA("TextLabel")
                            if not result3 then
                                result2 = result
                                result3 = result2:IsA("TextButton")
                            end
                            if not result3 then
                                result2 = result
                                result3 = result2:IsA("TextBox")
                            end
                            return result3
                        end
                        success, handler = pcall(handler)
                        local success2 = not success or not handler
                        if not success2 then
                            success2 = handler3(result)
                            if not success2 then
                                handler4(result, false)
                                success2 = not result5[result]
                                if success2 then
                                    local function handler2()
                                        local result2 = result
                                        local signal = result2:GetPropertyChangedSignal("Text")
                                        return signal:Connect(function()
                                            handler4(result, true)
                                        end)
                                    end
                                    success2, handler2 = pcall(handler2)
                                    local result3 = success2
                                    if success2 then
                                        result3 = handler2
                                    end
                                    if result3 then
                                        result5[result] = handler2
                                    end
                                end
                            end
                        end
                    end
                end
                local function handler6(coreGui, value)
                    local result = coreGui
                    local success = not result or not result2
                    if not success then
                        local result3 = value
                        local function handler()
                            local result2 = result
                            local getDescendants = result2.GetDescendants
                            local result4, result5, result6 = ipairs(getDescendants(result2))
                            result4, result5, result6 = resolveIterator(result4, result5, result6)
                            for key, item in result4, result5, result6 do
                                if not result3 or item:FindFirstAncestorOfClass("BillboardGui") or item:FindFirstAncestorOfClass("SurfaceGui") then
                                    handler5(item)
                                end
                            end
                        end
                        pcall(handler)
                        handler = function()
                            local descendantAdded = result.DescendantAdded
                            return descendantAdded:Connect(function(value)
                                local result = not result2
                                if not result then
                                    local result4 = value
                                    result = result3
                                    local handler
                                    if result then
                                        result = pcall
                                        handler = function()
                                            local getDescendants = result4
                                            local result = getDescendants:IsA("BillboardGui")
                                            if not result then
                                                getDescendants = result4
                                                result = getDescendants:IsA("SurfaceGui")
                                            end
                                            if result then
                                                local result2 = result4
                                                getDescendants = result2.GetDescendants
                                                result, getDescendants, result2 = ipairs(getDescendants(result2))
                                                result, getDescendants, result2 = resolveIterator(result, getDescendants, result2)
                                                for key, item in result, getDescendants, result2 do
                                                    handler5(item)
                                                end
                                            else
                                                getDescendants = result4
                                                result = getDescendants:FindFirstAncestorOfClass("BillboardGui")
                                                if not result then
                                                    getDescendants = result4
                                                    result = getDescendants:FindFirstAncestorOfClass("SurfaceGui")
                                                end
                                                if result then
                                                    handler5(result4)
                                                end
                                            end
                                        end
                                    else
                                        result = handler5
                                        handler = result4
                                    end
                                    result(handler)
                                end
                            end)
                        end
                        success, handler = pcall(handler)
                        local result5 = success
                        if success then
                            result5 = handler
                        end
                        if result5 then
                            table.insert(result4, handler)
                        end
                    end
                end
                local function handler7(value)
                    result3 = handler(value)
                    local result = not result2
                    if not result then
                        local result4 = result6
                        local result5
                        result, result4, result5 = pairs(result4)
                        result, result4, result5 = resolveIterator(result, result4, result5)
                        local result7, parent
                        for key, item in result, result4, result5 do
                            result7 = key
                            parent = key
                            if key then
                                parent = key.Parent
                            end
                            if parent then
                                handler4(result7, false)
                            else
                                result6[result7] = nil
                                result8[result7] = nil
                            end
                        end
                    end
                end
                local function handler8(value)
                    result2 = value == true
                    local result = result4
                    local result3, result9, result10 = ipairs(result)
                    result3, result9, result10 = resolveIterator(result3, result9, result10)
                    local handler
                    for key, item in result3, result9, result10 do
                        local value2 = item
                        handler = function()
                            local result = value2
                            result:Disconnect()
                        end
                        pcall(handler)
                    end
                    table.clear(result4)
                    local result11 = result5
                    local result12, result13, result14 = pairs(result11)
                    result12, result13, result14 = resolveIterator(result12, result13, result14)
                    for key2, item2 in result12, result13, result14 do
                        local value3 = item2
                        handler = function()
                            local result = value3
                            result:Disconnect()
                        end
                        pcall(handler)
                    end
                    table.clear(result5)
                    local result15 = result2
                    local parent, result16
                    if result15 then
                        result13 = player
                        result15 = result13:FindFirstChildOfClass("PlayerGui")
                        if result15 then
                            handler6(result15, false)
                        end
                        handler6(coreGui, false)
                        handler6(workspace2, true)
                    else
                        result13 = result6
                        result15, result13, result14 = pairs(result13)
                        result15, result13, result14 = resolveIterator(result15, result13, result14)
                        local handler2
                        for key3, item3 in result15, result13, result14 do
                            result16 = key3
                            parent = key3
                            if key3 then
                                parent = key3.Parent
                            end
                            if parent then
                                local value4 = result16
                                handler2 = function()
                                    local result = value4
                                    local attribute = result:GetAttribute("AerisOrigText")
                                    if builtinType(attribute) == "string" then
                                        result7[value4] = true
                                        value4.Text = attribute
                                        result7[value4] = nil
                                    end
                                    local result2 = value4
                                    result2:SetAttribute("AerisOrigText", nil)
                                end
                                pcall(handler2)
                            end
                        end
                        table.clear(result6)
                        table.clear(result8)
                    end
                end
                local addInput = result.AddInput
                addInput(result, "AerisStreamerName", {
                    Title = "Streamer Name",
                    Placeholder = "Enter custom fake name...",
                    Default = "Aeris User",
                    Callback = function(value)
                        handler7(value)
                    end,
                })
                local addToggle = result.AddToggle
                addToggle(result, "AerisStreamerMode", {
                    Title = "Streamer Mode",
                    Description = "Hides your username & DisplayName across PlayerGui, CoreGui & BillboardGuis",
                    Default = false,
                    Callback = function(value)
                        handler8(value)
                    end,
                })
                local addButton = result.AddButton
                addButton(result, "", {
                    Title = "Rejoin Server",
                    Description = "Reconnects to the current game server",
                    Icon = "refresh-cw",
                    Callback = function()
                        local windUI2 = windUI
                        local notify = windUI2.Notify
                        notify(windUI2, {Title = "Rejoin", Content = "Rejoining current server...", Duration = 2.5})
                        local function handler()
                            local teleportService = lookupGlobal("cloneref")(game:GetService("TeleportService"))
                            teleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, player)
                        end
                        local success, result = pcall(handler)
                        local windUI3
                        if not success then
                            windUI3 = windUI
                            windUI3:Notify({Title = "Rejoin Failed", Content = tostring(result), Duration = 3.5})
                        end
                    end,
                })
                local addButton2 = result.AddButton
                addButton2(result, "", {
                    Title = "Server Hop",
                    Description = "Finds another open public server and joins it",
                    Icon = "globe",
                    Callback = function()
                        local windUI2 = windUI
                        local notify = windUI2.Notify
                        notify(windUI2, {Title = "Server Hop", Content = "Searching for an open server...", Duration = 2.5})
                        task.spawn(function()
                            local result = nil
                            local result2 = nil
                            local result3 = ""
                            local success = 0
                            local success2, handler, result4, result5, success3, handler2, result6, result7, data, result8, result9, result10, maxPlayers
                            while true do
                                result5 = success + 1
                                if result5 <= 2 then
                                    success = result5
                                    local value = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100%s", game.PlaceId, result3 ~= "" and "&cursor=" .. result3 or "")
                                    handler = function()
                                        local httpGet = game.HttpGet
                                        local result = value
                                        return httpGet(game, result)
                                    end
                                    success2, handler = pcall(handler)
                                    success3 = not success2 or builtinType(handler) ~= "string"
                                    if success3 then
                                        result4 = 266
                                        break
                                    end
                                    local value2 = handler
                                    handler2 = function()
                                        local httpService2 = httpService
                                        return httpService2:JSONDecode(value2)
                                    end
                                    success3, handler2 = pcall(handler2)
                                    result6 = not success3 or builtinType(handler2) ~= "table"
                                    if not result6 then
                                        data = handler2.data
                                        result6 = builtinType(data) ~= "table"
                                    end
                                    if result6 then
                                        result4 = 289
                                        break
                                    end
                                    result6 = {}
                                    data = handler2.data
                                    result7, data, result8 = ipairs(data)
                                    result7, data, result8 = resolveIterator(result7, data, result8)
                                    for key, item in result7, data, result8 do
                                        result9 = item
                                        result10 = builtinType(item) == "table" and item.id and item.id ~= game.JobId
                                        if result10 then
                                            maxPlayers = item.playing
                                            result10 = builtinTonumber(maxPlayers)
                                        end
                                        if result10 then
                                            maxPlayers = result9.maxPlayers
                                            result10 = builtinTonumber(maxPlayers)
                                        end
                                        if result10 then
                                            result10 = result9.playing < result9.maxPlayers
                                        end
                                        if result10 then
                                            result10 = result9.playing > 0
                                        end
                                        if result10 then
                                            table.insert(result6, result9.id)
                                        end
                                    end
                                    data = #result6
                                    if data > 0 then
                                        result4 = 347
                                        break
                                    end
                                    if handler2.nextPageCursor and handler2.nextPageCursor ~= "" then
                                        data = handler2.nextPageCursor
                                        result3 = tostring(data)
                                    else
                                        result4 = 268
                                        break
                                    end
                                else
                                    result4 = 375
                                    break
                                end
                            end
                            if result4 == 266 then
                                result2 = "Failed to fetch server list"
                            elseif result4 == 268 then
                            elseif result4 == 289 then
                                result2 = "Invalid server list response"
                            elseif result4 == 347 then
                                result = result6[math.random(1, #result6)]
                            end
                            local result11, handler3, result12
                            if result then
                                handler3 = windUI
                                handler3:Notify({Title = "Server Hop", Content = "Teleporting to new server...", Duration = 2.5})
                                handler3 = function()
                                    local teleportService = lookupGlobal("cloneref")(game:GetService("TeleportService"))
                                    teleportService:TeleportToPlaceInstance(game.PlaceId, result, player)
                                end
                                success, handler3 = pcall(handler3)
                                if not success then
                                    result12 = windUI
                                    result12:Notify({Title = "Server Hop Failed", Content = tostring(handler3), Duration = 3.5})
                                end
                            else
                                handler3 = windUI
                                success = handler3.Notify
                                result12 = {Title = "Server Hop"}
                                result11 = result2
                                if not result2 then
                                    result11 = "No available public servers found."
                                end
                                result12.Content = result11
                                result12.Duration = 3.5
                                success(handler3, result12)
                            end
                        end)
                    end,
                })
            end)();
            (function()
                local parent = nil
                local misc = child2.Misc
                local result = misc:AddSection("Parry Hitsounds", "volume-2")
                local result2 = {
                    Bell = "rbxassetid://6534947240",
                    Osu = "rbxassetid://7147454322",
                    Skeet = "rbxassetid://5633695679",
                    Rust = "rbxassetid://6565371338",
                    Laser = "rbxassetid://7837461331",
                    Bubble = "rbxassetid://6534947588",
                }
                local result3 = {enabled = false, preset = "Bell", customId = "", volume = 1}
                local result4 = 0
                local result5 = {}
                local function handler(value)
                    local result = tostring
                    local result2 = value
                    if not value then
                        result2 = ""
                    end
                    local result3 = result(result2)
                    local result4 = result3:gsub("^%s+", "")
                    local result5 = result4:gsub("%s+$", "")
                    if result5 ~= "" then
                        result4 = result5:match("^%d+$")
                        if result4 then
                            return "rbxassetid://" .. result5
                        end
                        result3 = result5:lower()
                        result4 = result3:match("^rbxassetid://(%d+)$")
                        if result4 then
                            return "rbxassetid://" .. result4
                        end
                        return result5
                    end
                    return ""
                end
                local function handler2()
                    if result3.preset ~= "Custom" then
                        return result2[result3.preset] or result2.Bell
                    end
                    return handler(result3.customId)
                end
                local function handler3(value)
                    local startedAt = not value and not result3.enabled
                    if not startedAt then
                        startedAt = os.clock()
                        local result = not value
                        if result then
                            result = startedAt - result4 < 0.06
                        end
                        if not result then
                            result = handler2()
                            local handler
                            if result ~= "" then
                                result4 = startedAt
                                handler = function()
                                    parent = parent or lookupGlobal("cloneref")(game:GetService("SoundService"))
                                    local aerisParryHitsound = Instance.new("Sound")
                                    aerisParryHitsound.Name = "AerisParryHitsound"
                                    aerisParryHitsound.SoundId = result
                                    aerisParryHitsound.Volume = result3.volume
                                    aerisParryHitsound.Parent = parent
                                    aerisParryHitsound:Play()
                                    local debris2 = debris
                                    debris2:AddItem(aerisParryHitsound, 2)
                                end
                                pcall(handler)
                            else
                                if value then
                                    handler = windUI
                                    handler:Notify({Title = "Parry Hitsounds", Content = "Enter a valid Custom Sound ID first!", Duration = 2.5})
                                end
                            end
                        end
                    end
                end
                local function handler4()
                    local result = result5
                    local result2, result4, result6 = ipairs(result)
                    result2, result4, result6 = resolveIterator(result2, result4, result6)
                    local handler
                    for key, item in result2, result4, result6 do
                        local value = item
                        handler = function()
                            local result = value
                            result:Disconnect()
                        end
                        pcall(handler)
                    end
                    table.clear(result5)
                    local child2 = not result3.enabled
                    local child3
                    if not child2 then
                        result4 = replicatedStorage
                        child2 = result4:FindFirstChild("Remotes")
                        if child2 then
                            local child4 = child2:FindFirstChild("ParrySuccessAll")
                            child3 = child4
                            if child4 then
                                child3 = child4:IsA("RemoteEvent")
                            end
                            local insert
                            if child3 then
                                child3 = table.insert
                                insert = result5
                                local onClientEvent = child4.OnClientEvent
                                child3(insert, onClientEvent:Connect(function(value, value2)
                                    local character = player.Character
                                    local result = typeof(value2) == "Instance" and value2 or typeof(value) == "Instance" and value
                                    local result2 = result
                                    if result then
                                        result2 = character
                                    end
                                    if result2 then
                                        result2 = result:IsDescendantOf(character)
                                    end
                                    if result2 then
                                        handler3(false)
                                    end
                                end))
                            end
                            child3 = child2:FindFirstChild("ParrySuccess")
                            insert = child3
                            if child3 then
                                insert = child3:IsA("RemoteEvent")
                            end
                            if insert then
                                insert = table.insert
                                handler = result5
                                local onClientEvent2 = child3.OnClientEvent
                                insert(handler, onClientEvent2:Connect(function(value, value2)
                                    local character = player.Character
                                    local result = not character
                                    if not result then
                                        result = typeof(value2) == "Instance" and value2 or typeof(value) == "Instance" and value
                                        local child2
                                        if result then
                                            if result:IsDescendantOf(character) then
                                                handler3(false)
                                            end
                                        else
                                            child2 = child and character.Parent == child
                                            if not child2 then
                                                local workspace3 = workspace2
                                                child2 = workspace3:FindFirstChild("TrainingBalls")
                                            end
                                            if child2 then
                                                handler3(false)
                                            end
                                        end
                                    end
                                end))
                            end
                        end
                    end
                end
                local addToggle = result.AddToggle
                addToggle(result, "AerisParryHitsoundEnabled", {
                    Title = "Enable Parry Hitsound",
                    Description = "Plays a custom sound effect only on your own parries",
                    Default = false,
                    Callback = function(value)
                        result3.enabled = value == true
                        handler4()
                    end,
                })
                local addDropdown = result.AddDropdown
                local result6 = {Title = "Hitsound Preset"}
                result6.Values = {[1] = "Bell", [2] = "Osu", [3] = "Skeet", [4] = "Rust", [5] = "Laser", [6] = "Bubble", [7] = "Custom"}
                result6.Default = "Bell"
                result6.Multi = false
                result6.Callback = function(value)
                    result3.preset = value
                end
                addDropdown(result, "AerisParryHitsoundPreset", result6)
                local addInput = result.AddInput
                addInput(result, "AerisParryHitsoundCustomId", {
                    Title = "Custom Sound ID",
                    Placeholder = "rbxassetid://... or numbers",
                    Default = "",
                    Callback = function(value)
                        local result = result3
                        local result2 = tostring
                        local result4 = value
                        if not value then
                            result4 = ""
                        end
                        result.customId = result2(result4)
                    end,
                })
                local addSlider = result.AddSlider
                addSlider(result, "AerisParryHitsoundVolume", {
                    Title = "Hitsound Volume",
                    Min = 0.1,
                    Max = 3,
                    Default = 1,
                    Step = 0.1,
                    Rounding = 1,
                    Callback = function(value)
                        result3.volume = value
                    end,
                })
                local addButton = result.AddButton
                addButton(result, "", {
                    Title = "Test Hitsound",
                    Description = "Plays the selected hitsound once to check volume",
                    Icon = "play",
                    Callback = function()
                        handler3(true)
                    end,
                })
            end)()
            if lookupGlobal("setthreadidentity") then
                local result85 = lookupGlobal("setthreadidentity")
                pcall(result85, 8)
            end;
            (function(value, value2, value3, value4, value5, value6, value7)
                return function()
                    local settings = child2.Settings
                    local result3 = settings:AddSection("Config Manager", "folder")
                    local result7 = ""
                    local result8 = ""
                    local result9 = nil
                    local function handler(value)
                        local result = tostring
                        local result2 = value
                        if not value then
                            result2 = ""
                        end
                        local result3 = result(result2)
                        return result3:gsub("[^%w_%-]", "")
                    end
                    local function handler4()
                        local result = {}
                        local function handler()
                            local result2 = lookupGlobal("listfiles") and lookupGlobal("isfolder") and lookupGlobal("isfolder")(configsFolder)
                            if result2 then
                                local result3 = lookupGlobal("listfiles")
                                local result4 = configsFolder
                                result2, result3, result4 = ipairs(result3(result4))
                                result2, result3, result4 = resolveIterator(result2, result3, result4)
                                local result5, result6, result7
                                for key, item in result2, result3, result4 do
                                    result6 = tostring(item)
                                    result5 = result6:gsub("\\", "/")
                                    result6 = result5:match("([^/]+)%.json$")
                                    result7 = result6
                                    if result6 then
                                        result7 = result6 ~= ""
                                    end
                                    if result7 then
                                        table.insert(result, result6)
                                    end
                                end
                            end
                        end
                        pcall(handler)
                        table.sort(result)
                        if #result == 0 then
                            table.insert(result, "None")
                        end
                        return result
                    end
                    local function handler6(value)
                        local result = handler4()
                        local result2 = value
                        if value then
                            result2 = table.find(result, value)
                        end
                        if result2 then
                            result8 = value
                        else
                            if not table.find(result, result8) then
                                result8 = result[1] ~= "None" and result[1] or ""
                            end
                        end
                        if result9 then
                            local function handler()
                                local result2
                                if result9.Refresh then
                                    result2 = result9
                                    result2:Refresh(result, result8 ~= "" and result8 or result[1])
                                else
                                    if result9.SetValues then
                                        result2 = result9
                                        result2:SetValues(result)
                                    end
                                end
                            end
                            pcall(handler)
                        end
                    end
                    local function handler7(value3)
                        local result = nil
                        local result3 = handler(value3)
                        local saveStoredData
                        if result3 ~= "" and result3 ~= "None" then
                            result2.__AerisSavedSwordModel = lookupGlobal("getgenv")().swordModel or ""
                            result2.__AerisSavedExplosionFX = lookupGlobal("getgenv")().explosionFX or ""
                            result2.__AerisSavedEmoteWheel = value2(lookupGlobal("getgenv")()._aerisCustomEmoteWheel)
                            result2.__AerisSavedFinisher = value.selected or ""
                            result = configsFolder .. "/" .. result3 .. ".json"
                            saveStoredData = function()
                                if lookupGlobal("isfolder") and lookupGlobal("makefolder") and not lookupGlobal("isfolder")(configsFolder) then
                                    lookupGlobal("makefolder")(configsFolder)
                                end
                                local result3 = lookupGlobal("writefile")
                                local result4 = result
                                local httpService2 = httpService
                                result3(result4, httpService2:JSONEncode(result2))
                            end
                            if pcall(saveStoredData) then
                                handler6(result3)
                                saveStoredData = windUI2
                                saveStoredData:Notify({Title = "Aeris Configs", Content = "Saved config: " .. result3, Duration = 2})
                                return true
                            end
                            saveStoredData = windUI2
                            saveStoredData:Notify({Title = "Aeris Configs", Content = "Failed to save config!", Duration = 3})
                        else
                            saveStoredData = windUI2
                            saveStoredData:Notify({Title = "Aeris Configs", Content = "Enter a valid config name first!", Duration = 3})
                        end
                        return false
                    end
                    local function handler8(value2)
                        local result = nil
                        local result3 = handler(value2)
                        local result4 = result3
                        local success = result3 == "" or result3 == "None"
                        local loadStoredData
                        if success then
                            loadStoredData = windUI2
                            loadStoredData:Notify({Title = "Aeris Configs", Content = "Select a valid config first!", Duration = 3})
                        else
                            result = configsFolder .. "/" .. result3 .. ".json"
                            success = not (lookupGlobal("isfile") and lookupGlobal("isfile")(result))
                            if success then
                                loadStoredData = windUI2
                                loadStoredData:Notify({Title = "Aeris Configs", Content = "Config file not found: " .. result3, Duration = 3})
                            else
                                loadStoredData = function()
                                    local httpService2 = httpService
                                    return httpService2:JSONDecode(lookupGlobal("readfile")(result))
                                end
                                success, loadStoredData = pcall(loadStoredData)
                                local loadStoredData2 = loadStoredData
                                success = not success or builtinType(loadStoredData) ~= "table"
                                if success then
                                    loadStoredData = windUI2
                                    loadStoredData:Notify({Title = "Aeris Configs", Content = "Config file is corrupted!", Duration = 3})
                                else
                                    success = loadStoredData.__AerisSavedSwordModel
                                    local aerisSwordName = success
                                    success = builtinType(success) ~= "string" or success == ""
                                    local aerisSwordName2
                                    if success then
                                        aerisSwordName2 = loadStoredData.AerisSwordName
                                        success = builtinType(aerisSwordName2) == "string"
                                    end
                                    if success then
                                        aerisSwordName = loadStoredData2.AerisSwordName
                                    end
                                    local aerisSavedExplosionFX = loadStoredData2.__AerisSavedExplosionFX
                                    local aerisSavedEmoteWheel = loadStoredData2.__AerisSavedEmoteWheel
                                    local result5 = loadStoredData2.__AerisSavedFinisher or loadStoredData2.AerisSelectedFinisher
                                    success, loadStoredData, aerisSwordName2 = pairs(loadStoredData2)
                                    success, loadStoredData, aerisSwordName2 = resolveIterator(success, loadStoredData, aerisSwordName2)
                                    local callback, result6, result7, callback2
                                    for key, item in success, loadStoredData, aerisSwordName2 do
                                        result6 = handler2[key]
                                        if result6 then
                                            result7 = result6.kind == "toggle"
                                            if result7 then
                                                result2[key] = item
                                                handler5(key, item)
                                            else
                                                result7 = result6.kind == "dropdown"
                                                if result7 then
                                                    result7 = handler3(item, result6.multi)
                                                    if result7 ~= nil then
                                                        result2[key] = result7
                                                        if key == "AerisSelectedFinisher" and builtinType(result7) == "string" and result7 ~= "" and result7 ~= "None" and value.refreshDropdown then
                                                            pcall(value.refreshDropdown, result7)
                                                        end
                                                        local result8 = false
                                                        result6._onSet = function()
                                                            result8 = true
                                                        end
                                                        local value7, value8 = result6, result7
                                                        callback2 = function()
                                                            local control = value7.control
                                                            if control then
                                                                local control2 = value7.control
                                                                local result
                                                                if control2.Select then
                                                                    control2 = value7.control
                                                                    control = control2.Select
                                                                    result = value8
                                                                else
                                                                    control2 = value7.control
                                                                    if control2.Set then
                                                                        control2 = value7.control
                                                                        control = control2.Set
                                                                        result = value8
                                                                    else
                                                                        control2 = value7.control
                                                                        if control2.SetValue then
                                                                            control2 = value7.control
                                                                            control = control2.SetValue
                                                                            result = value8
                                                                        else
                                                                            return
                                                                        end
                                                                    end
                                                                end
                                                                control(control2, result)
                                                            end
                                                        end
                                                        pcall(callback2)
                                                        result6._onSet = nil
                                                        if not result8 and result6.callback then
                                                            callback2 = result6.callback
                                                            pcall(callback2, result7)
                                                        end
                                                    end
                                                else
                                                    result2[key] = item
                                                    local value9, value10 = result6, item
                                                    callback = function()
                                                        local control = value9.control
                                                        if control then
                                                            local control2 = value9.control
                                                            local result
                                                            if control2.Set then
                                                                control2 = value9.control
                                                                control = control2.Set
                                                                result = value10
                                                            else
                                                                control2 = value9.control
                                                                if control2.SetValue then
                                                                    control2 = value9.control
                                                                    control = control2.SetValue
                                                                    result = value10
                                                                else
                                                                    control2 = value9.control
                                                                    if control2.Select then
                                                                        control2 = value9.control
                                                                        control = control2.Select
                                                                        result = value10
                                                                    else
                                                                        return
                                                                    end
                                                                end
                                                            end
                                                            control(control2, result)
                                                        end
                                                    end
                                                    pcall(callback)
                                                    if result6.callback then
                                                        callback = result6.callback
                                                        callback2 = result6.kind == "keybind"
                                                        pcall(callback, item, callback2)
                                                    end
                                                end
                                            end
                                        else
                                            result2[key] = item
                                        end
                                    end
                                    if builtinType(aerisSwordName) == "string" and aerisSwordName ~= "" then
                                        lookupGlobal("getgenv")().swordModel = aerisSwordName
                                        lookupGlobal("getgenv")().swordAnimations = aerisSwordName
                                        lookupGlobal("getgenv")().swordFX = aerisSwordName
                                        lookupGlobal("getgenv")().skinChanger = true
                                        lookupGlobal("getgenv")().skinChangerEnabled = true
                                        loadStoredData = lookupGlobal("getgenv")()
                                        if loadStoredData.setSkinChangerToggleUI then
                                            loadStoredData = lookupGlobal("getgenv")().setSkinChangerToggleUI
                                            pcall(loadStoredData, true)
                                        end
                                        if lookupGlobal("getgenv")().updateSword then
                                            task.spawn(lookupGlobal("getgenv")().updateSword)
                                        end
                                    end
                                    if builtinType(aerisSavedExplosionFX) == "string" and aerisSavedExplosionFX ~= "" then
                                        value3()
                                        value4(aerisSavedExplosionFX)
                                    end
                                    if builtinType(aerisSavedEmoteWheel) == "table" then
                                        lookupGlobal("getgenv")()._aerisCustomEmoteWheel = value5(aerisSavedEmoteWheel)
                                        task.defer(value6)
                                    end
                                    if builtinType(result5) == "string" and result5 ~= "" and result5 ~= "None" and value.refreshDropdown then
                                        loadStoredData = value.refreshDropdown
                                        pcall(loadStoredData, result5)
                                    end
                                    loadStoredData = lookupGlobal("getgenv")()
                                    if loadStoredData.AerisRefreshESPLoop then
                                        loadStoredData = lookupGlobal("getgenv")().AerisRefreshESPLoop
                                        pcall(loadStoredData)
                                    end
                                    loadStoredData = windUI2
                                    loadStoredData:Notify({Title = "Aeris Configs", Content = "Loaded config: " .. result4, Duration = 2})
                                    return true
                                end
                            end
                        end
                        return false
                    end
                    local function handler9(value)
                        local result = handler(value)
                        local result2 = result
                        local result3
                        if result ~= "" and result ~= "None" then
                            local result4 = configsFolder .. "/" .. result .. ".json"
                            if not lookupGlobal("isfile") or not lookupGlobal("isfile")(result4) or not lookupGlobal("delfile") then
                                result3 = windUI2
                                result3:Notify({Title = "Aeris Configs", Content = "Could not delete config!", Duration = 3})
                            else
                                result3 = lookupGlobal("delfile")
                                pcall(result3, result4)
                                if lookupGlobal("isfile")(autoloadPath) and lookupGlobal("readfile")(autoloadPath) == result then
                                    result3 = lookupGlobal("delfile")
                                    local autoloadPath2 = autoloadPath
                                    pcall(result3, autoloadPath2)
                                end
                                result8 = ""
                                handler6()
                                result3 = windUI2
                                result3:Notify({Title = "Aeris Configs", Content = "Deleted config: " .. result2, Duration = 2})
                                return true
                            end
                        else
                            result3 = windUI2
                            result3:Notify({Title = "Aeris Configs", Content = "Select a valid config to delete!", Duration = 3})
                        end
                        return false
                    end
                    local addInput = result3.AddInput
                    addInput(result3, "", {
                        Title = "New Config Name",
                        Placeholder = "Type config name (e.g. RageConfig)...",
                        Default = "",
                        Callback = function(value)
                            result7 = value
                        end,
                    })
                    local result10 = handler4()
                    result8 = result10[1] ~= "None" and result10[1] or ""
                    local addDropdown = result3.AddDropdown
                    result9 = addDropdown(result3, "", {
                        Title = "Saved Configs",
                        Values = result10,
                        Default = result10[1],
                        Multi = false,
                        Callback = function(value)
                            if value ~= "None" then
                                result8 = value
                            end
                        end,
                    })
                    local addButton = result3.AddButton
                    addButton(result3, "", {
                        Title = "Create / Save New Config",
                        Icon = "save",
                        Callback = function()
                            local result = result7 ~= "" and result7 or result8
                            handler7(result)
                        end,
                    })
                    local addButton2 = result3.AddButton
                    addButton2(result3, "", {
                        Title = "Load Selected Config",
                        Icon = "download",
                        Callback = function()
                            handler8(result8)
                        end,
                    })
                    local addButton3 = result3.AddButton
                    addButton3(result3, "", {
                        Title = "Overwrite / Update Selected Config",
                        Icon = "edit",
                        Callback = function()
                            local result = result8 ~= "" and result8 or result7
                            handler7(result)
                        end,
                    })
                    local addButton4 = result3.AddButton
                    addButton4(result3, "", {
                        Title = "Delete Selected Config",
                        Icon = "trash",
                        Callback = function()
                            handler9(result8)
                        end,
                    })
                    local addButton5 = result3.AddButton
                    addButton5(result3, "", {
                        Title = "Refresh Config List",
                        Icon = "refresh-cw",
                        Callback = function()
                            handler6()
                            local windUI = windUI2
                            local notify = windUI.Notify
                            notify(windUI, {Title = "Aeris Configs", Content = "Config list refreshed!", Duration = 2})
                        end,
                    })
                    local addToggle = result3.AddToggle
                    addToggle(result3, "", {
                        Title = "Auto-Load Selected Config on Inject",
                        Description = "Automatically loads the selected config when joining",
                        Default = lookupGlobal("isfile") and lookupGlobal("isfile")(autoloadPath) or false,
                        Callback = function(value)
                            local result, result2, result3
                            if value then
                                result = handler(result8 ~= "" and result8 or result7)
                                if result ~= "" and result ~= "None" and lookupGlobal("writefile") then
                                    result3 = lookupGlobal("writefile")
                                    local result4 = autoloadPath
                                    pcall(result3, result4, result)
                                    result4 = windUI2
                                    result4:Notify({Title = "Aeris Configs", Content = "Auto-Load set to: " .. result, Duration = 2})
                                end
                            else
                                if lookupGlobal("isfile") and lookupGlobal("isfile")(autoloadPath) and lookupGlobal("delfile") then
                                    result2 = lookupGlobal("delfile")
                                    result3 = autoloadPath
                                    pcall(result2, result3)
                                    result3 = windUI2
                                    result3:Notify({Title = "Aeris Configs", Content = "Auto-Load disabled", Duration = 2})
                                end
                            end
                        end,
                    })
                    local settings2 = child2.Settings
                    local result11 = settings2:AddSection("Keybinds", "keyboard")
                    local addKeybind = result11.AddKeybind
                    addKeybind(result11, "AerisAutoParryKeybind", {
                        Title = "Auto Parry Key",
                        Description = "Toggle Auto Parry",
                        Default = "LeftShift",
                        Callback = function()
                        end,
                        ChangedCallback = function(value)
                            local result = Enum.KeyCode[value]
                            if result then
                                value7.autoParryKeyCode = result
                                local windUI = windUI2
                                windUI:Notify({Title = "Auto Parry Key", Content = "Bound to: " .. value, Duration = 2})
                            end
                        end,
                    })
                    local addKeybind2 = result11.AddKeybind
                    addKeybind2(result11, "AerisAutoSpamKeybind", {
                        Title = "Auto Spam Key",
                        Description = "Toggle Auto Spam",
                        Default = "V",
                        Callback = function()
                        end,
                        ChangedCallback = function(value)
                            local result = Enum.KeyCode[value]
                            if result then
                                value7.autoSpamKeyCode = result
                                local windUI = windUI2
                                windUI:Notify({Title = "Auto Spam Key", Content = "Bound to: " .. value, Duration = 2})
                            end
                        end,
                    })
                    local addKeybind3 = result11.AddKeybind
                    addKeybind3(result11, "AerisManualSpamKeybind", {
                        Title = "Manual Spam Key",
                        Description = "Toggle Manual Spam",
                        Default = "E",
                        Callback = function()
                        end,
                        ChangedCallback = function(value)
                            local result = Enum.KeyCode[value]
                            if result then
                                value7.manualSpamKeyCode = result
                                local windUI = windUI2
                                windUI:Notify({Title = "Manual Spam Key", Content = "Bound to: " .. value, Duration = 2})
                            end
                        end,
                    })
                    local addKeybind4 = result11.AddKeybind
                    addKeybind4(result11, "AerisTriggerKeybind", {
                        Title = "Trigger Key",
                        Description = "Toggle Triggerbot",
                        Default = "R",
                        Callback = function()
                        end,
                        ChangedCallback = function(value)
                            local result = Enum.KeyCode[value]
                            if result then
                                value7.trigKeyCode = result
                                local windUI = windUI2
                                windUI:Notify({Title = "Trigger Key", Content = "Bound to: " .. value, Duration = 2})
                            end
                        end,
                    })
                    local addKeybind5 = result11.AddKeybind
                    addKeybind5(result11, "AerisAutoJumpKeybind", {
                        Title = "Auto Jump Key",
                        Description = "Toggle Auto Jump",
                        Default = "J",
                        Callback = function()
                        end,
                        ChangedCallback = function(value)
                            local result = Enum.KeyCode[value]
                            if result then
                                value7.autoJumpKeyCode = result
                                local windUI = windUI2
                                windUI:Notify({Title = "Auto Jump Key", Content = "Bound to: " .. value, Duration = 2})
                            end
                        end,
                    })
                    local addKeybind6 = result11.AddKeybind
                    addKeybind6(result11, "AerisMenuToggleKeybind", {
                        Title = "Menu Toggle Key",
                        Description = "Show / hide Aeris Hub menu",
                        Default = "RightShift",
                        Callback = function()
                        end,
                        ChangedCallback = function(value)
                            local result = Enum.KeyCode[value]
                            if result then
                                value7.menuToggleKeyCode = result
                                local windUI = windUI2
                                windUI:Notify({Title = "Menu Toggle Key", Content = "Bound to: " .. value, Duration = 2})
                            end
                        end,
                    })
                    local inputBegan = userInputService.InputBegan
                    inputBegan:Connect(function(value, value2)
                        local keyCode = value2
                        if not value2 then
                            keyCode = tick() - result < 0.25
                        end
                        if not keyCode then
                            keyCode = value.KeyCode
                            local unknown = Enum.KeyCode.Unknown
                            if keyCode ~= unknown then
                                if keyCode == value7.menuToggleKeyCode and lookupGlobal("getgenv")().AerisToggleMenu then
                                    lookupGlobal("getgenv")().AerisToggleMenu()
                                end
                                unknown = {}
                                unknown[Enum.KeyCode.One] = "Camera"
                                unknown[Enum.KeyCode.Two] = "Random"
                                unknown[Enum.KeyCode.Three] = "Accelerated"
                                unknown[Enum.KeyCode.Four] = "Backwards"
                                unknown[Enum.KeyCode.Five] = "Slow"
                                unknown[Enum.KeyCode.Six] = "High"
                                unknown[Enum.KeyCode.Seven] = "Normal"
                                unknown[Enum.KeyCode.Eight] = "Speed"
                                unknown[Enum.KeyCode.Nine] = "Down"
                                local result2
                                if lookupGlobal("getgenv")().AutoCurveHotkeyEnabled and unknown[keyCode] then
                                    result4 = unknown[keyCode]
                                    result5 = unknown[keyCode]
                                    handler5("AerisModeCurve", unknown[keyCode])
                                    result2 = lookupGlobal("getgenv")()
                                    if result2.AutoCurveHotkeyNotify then
                                        result2 = windUI2
                                        result2:Notify({Title = "Curve Mode", Content = unknown[keyCode], Duration = 1})
                                    end
                                end
                                if keyCode == value7.autoParryKeyCode then
                                    unknown = not result6.__properties.__autoparry_enabled
                                    handler5("AerisAutoParryToggle", unknown)
                                end
                                if keyCode == value7.autoSpamKeyCode then
                                    unknown = not result6.__properties.__auto_spam_enabled
                                    handler5("AerisAutoSpamToggle", unknown)
                                end
                                if keyCode == value7.manualSpamKeyCode then
                                    unknown = not result6.__properties.__manual_spam_enabled
                                    handler5("AerisManualSpamToggle", unknown)
                                end
                                if keyCode == value7.trigKeyCode then
                                    unknown = not result6.__properties.__triggerbot_enabled
                                    handler5("AerisTriggerbotToggle", unknown)
                                end
                                if keyCode == value7.autoJumpKeyCode then
                                    unknown = not result84
                                    handler5("AerisAutoJump", unknown)
                                end
                            end
                        end
                    end)
                    task.spawn(function()
                        task.wait(1)
                        local function handler2()
                            local result = lookupGlobal("isfile") and lookupGlobal("isfile")(autoloadPath)
                            if result then
                                result = handler(lookupGlobal("readfile")(autoloadPath))
                                if result ~= "" and lookupGlobal("isfile")(configsFolder .. "/" .. result .. ".json") then
                                    handler8(result)
                                end
                            end
                        end
                        pcall(handler2)
                    end)
                end
            end)(result27, handler26, result29, result48, handler27, result54, result31)()
            if result6.__properties.__is_mobile then
                task.spawn(((function(value)
                    return function()
                        task.wait(2)
                        value()
                    end
                end)(characterAdded)))
            end
            windUI2:Notify({Title = "Aeris Hub", Content = "Loaded successfully! Block once manually first.", Duration = 8})
            lookupGlobal("print")("Aeris Hub Loaded!")
        end
    end
end)
