local HUB_URL = "https://cdn.luaprotect.dev/u/8836f5/Oq3FwUglCf1j399L"

local DomiLoader = {}

local GUI_NAME = "DomiHubLoader"
local HUB_GUI_NAME = "DomiHubFarm"
local CARD_WIDTH = 304
local CARD_HEIGHT = 98
local CARD_ERROR_HEIGHT = 134

local function defaultColors()
    local rgb = Color3.fromRGB
    return {
        SurfaceTop = rgb(26, 30, 48),
        SurfaceBottom = rgb(16, 19, 31),
        TopSheen = rgb(110, 118, 240),
        Panel = rgb(21, 25, 40),
        Control = rgb(12, 15, 26),
        BorderTop = rgb(124, 132, 238),
        BorderMid = rgb(52, 59, 88),
        Border = rgb(40, 46, 70),
        LogoBlue = rgb(99, 102, 241),
        LogoLilac = rgb(190, 201, 255),
        ShimmerGlow = rgb(236, 240, 255),
        Accent = rgb(198, 208, 255),
        TitleText = rgb(247, 248, 253),
        Quiet = rgb(164, 173, 199),
        Success = rgb(136, 198, 162),
        Error = rgb(224, 128, 120),
        Stop = rgb(54, 32, 44),
        StopBorder = rgb(124, 72, 88),
        StopText = rgb(246, 196, 208),
    }
end

local function canWrite(tbl)
    return type(tbl) == "table"
        and not (type(table.isfrozen) == "function" and table.isfrozen(tbl))
end

local function getGenv()
    return type(getgenv) == "function" and getgenv() or nil
end

local function writeGlobalLoader(value)
    local genv = getGenv()
    if canWrite(genv) then genv.__DOMI_LOADER__ = value end
    if canWrite(_G) then _G.__DOMI_LOADER__ = value end
    if canWrite(shared) then shared.__DOMI_LOADER__ = value end
end

local function readGlobalLoader()
    local genv = getGenv()
    if type(genv) == "table" and type(genv.__DOMI_LOADER__) == "table" then
        return genv.__DOMI_LOADER__
    end
    if type(_G) == "table" and type(_G.__DOMI_LOADER__) == "table" then
        return _G.__DOMI_LOADER__
    end
    if type(shared) == "table" and type(shared.__DOMI_LOADER__) == "table" then
        return shared.__DOMI_LOADER__
    end
    return nil
end

local function resolveMountParent(explicitParent)
    if explicitParent ~= nil then
        return explicitParent
    end
    if type(gethui) == "function" then
        local ok, hui = pcall(gethui)
        if ok and hui ~= nil then
            return hui
        end
    end
    local okCore, coreGui = pcall(function()
        return game:GetService("CoreGui")
    end)
    if okCore and coreGui ~= nil then
        return coreGui
    end
    local players = game:GetService("Players")
    local player = players and players.LocalPlayer
    return player and player:WaitForChild("PlayerGui") or nil
end

local function create(className, name, props, parent)
    local inst = Instance.new(className)
    inst.Name = name
    for k, v in pairs(props) do
        inst[k] = v
    end
    inst.Parent = parent
    return inst
end

local function tryGradient(parent, name, colorSeq, rotation, transparencySeq)
    local ok, gradient = pcall(function()
        local g = Instance.new("UIGradient")
        g.Name = name
        if colorSeq ~= nil then
            g.Color = colorSeq
        end
        if transparencySeq ~= nil then
            g.Transparency = transparencySeq
        end
        g.Rotation = rotation or 0
        g.Parent = parent
        return g
    end)
    return ok and gradient or nil
end

local function tryShadow(parent, name, color, blur, offsetY, transparency, zIndex)
    local ok, shadow = pcall(function()
        return create("UIShadow", name, {
            BlurRadius = UDim.new(0, blur),
            Color = color,
            Offset = UDim2.fromOffset(0, offsetY),
            ShowBehindParent = true,
            Spread = UDim2.fromOffset(0, 0),
            Transparency = transparency,
            ZIndex = zIndex,
        }, parent)
    end)
    return ok and shadow or nil
end

function DomiLoader.Create(options)
    options = options or {}
    local colors = defaultColors()
    local tweenService = game:GetService("TweenService")
    local runService = game:GetService("RunService")

    local previous = readGlobalLoader()
    if previous and type(previous.Destroy) == "function" then
        pcall(previous.Destroy, previous)
    end
    local mountParent = resolveMountParent(options.Parent)
    if mountParent and type(mountParent.FindFirstChild) == "function" then
        local existing = mountParent:FindFirstChild(GUI_NAME)
        if existing then
            pcall(existing.Destroy, existing)
        end
    end

    local gui = create("ScreenGui", GUI_NAME, {
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        DisplayOrder = 999999,
    }, mountParent)

    local card = create("Frame", "LoaderCard", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(CARD_WIDTH, CARD_HEIGHT),
        BackgroundColor3 = colors.Panel,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }, gui)
    create("UICorner", "Corner", { CornerRadius = UDim.new(0, 12) }, card)
    tryShadow(card, "LoaderAmbientShadow", Color3.fromRGB(0, 0, 0), 26, 9, 0.82, -2)
    tryShadow(card, "LoaderContactShadow", Color3.fromRGB(0, 0, 0), 8, 2, 0.66, -1)

    local okSurface, surfaceSeq = pcall(function()
        return ColorSequence.new(colors.SurfaceTop, colors.SurfaceBottom)
    end)
    if okSurface and surfaceSeq then
        card.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        tryGradient(card, "SurfaceGradient", surfaceSeq, 90)
    end

    local cardStroke = create("UIStroke", "Border", {
        Color = Color3.fromRGB(255, 255, 255),
        Thickness = 1.15,
        Transparency = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, card)
    local okBorderSeq, borderSeq = pcall(function()
        return ColorSequence.new({
            ColorSequenceKeypoint.new(0, colors.BorderTop),
            ColorSequenceKeypoint.new(0.32, colors.BorderMid),
            ColorSequenceKeypoint.new(1, colors.Border),
        })
    end)
    local strokeGradient = okBorderSeq and borderSeq and tryGradient(cardStroke, "BorderGradient", borderSeq, 90) or nil
    if not strokeGradient then
        cardStroke.Color = colors.Border
    end

    local topSheen = create("Frame", "TopSheen", {
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = colors.TopSheen,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 1,
    }, card)
    create("UICorner", "SheenCorner", { CornerRadius = UDim.new(0, 12) }, topSheen)
    local okSheenSeq, sheenSeq = pcall(function()
        return NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.91),
            NumberSequenceKeypoint.new(0.45, 0.98),
            NumberSequenceKeypoint.new(1, 1),
        })
    end)
    if okSheenSeq and sheenSeq then
        tryGradient(topSheen, "SheenFade", nil, 90, sheenSeq)
    end

    local cardScale = create("UIScale", "CardScale", { Scale = 0.92 }, card)

    local header = create("Frame", "Header", {
        Position = UDim2.fromOffset(20, 16),
        Size = UDim2.new(1, -40, 0, 22),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 2,
    }, card)

    local pulseRing = create("Frame", "PulseRing", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(5, 11),
        Size = UDim2.fromOffset(10, 10),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }, header)
    create("UICorner", "RingCorner", { CornerRadius = UDim.new(1, 0) }, pulseRing)
    local pulseRingStroke = create("UIStroke", "RingStroke", {
        Color = colors.LogoLilac,
        Thickness = 1,
        Transparency = 1,
    }, pulseRing)

    local statusDot = create("Frame", "StatusDot", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(5, 11),
        Size = UDim2.fromOffset(6, 6),
        BackgroundColor3 = colors.LogoLilac,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }, header)
    create("UICorner", "DotCorner", { CornerRadius = UDim.new(1, 0) }, statusDot)
    local dotGlow = tryShadow(statusDot, "DotGlow", colors.LogoBlue, 8, 0, 0.45, -1)

    local titleLabel = create("TextLabel", "Title", {
        Position = UDim2.fromOffset(18, 0),
        Size = UDim2.new(1, -18, 1, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        Text = options.Title or "DOMI HUB",
        TextColor3 = colors.TitleText,
        TextSize = 14,
        TextTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
    }, header)

    local metaRow = create("Frame", "MetaRow", {
        Position = UDim2.fromOffset(20, 49),
        Size = UDim2.new(1, -40, 0, 16),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 2,
    }, card)

    local statusLabel = create("TextLabel", "StatusText", {
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(1, -46, 1, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        Text = options.InitialStatus or "Initializing...",
        TextColor3 = colors.Quiet,
        TextSize = 12,
        TextTransparency = 1,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
    }, metaRow)

    local percentLabel = create("TextLabel", "PercentText", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.fromOffset(42, 16),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamSemibold,
        Text = "0%",
        TextColor3 = colors.Accent,
        TextSize = 11,
        TextTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextYAlignment = Enum.TextYAlignment.Center,
    }, metaRow)

    local track = create("Frame", "ProgressTrack", {
        Position = UDim2.fromOffset(20, 73),
        Size = UDim2.new(1, -40, 0, 5),
        BackgroundColor3 = colors.Control,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 2,
    }, card)
    create("UICorner", "TrackCorner", { CornerRadius = UDim.new(1, 0) }, track)
    local trackStroke = create("UIStroke", "TrackBorder", {
        Color = colors.Border,
        Thickness = 1,
        Transparency = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, track)

    local fill = create("Frame", "ProgressFill", {
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.fromScale(0, 1),
        BackgroundColor3 = colors.LogoBlue,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }, track)
    create("UICorner", "FillCorner", { CornerRadius = UDim.new(1, 0) }, fill)
    local fillGlow = tryShadow(fill, "FillGlow", colors.LogoBlue, 10, 0, 0.52, -1)

    local okFillSeq, fillSeq = pcall(function()
        return ColorSequence.new({
            ColorSequenceKeypoint.new(0, colors.LogoBlue),
            ColorSequenceKeypoint.new(0.45, colors.LogoLilac),
            ColorSequenceKeypoint.new(0.55, colors.ShimmerGlow),
            ColorSequenceKeypoint.new(0.65, colors.LogoLilac),
            ColorSequenceKeypoint.new(1, colors.LogoBlue),
        })
    end)
    local fillGradient = nil
    if okFillSeq and fillSeq then
        fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        fillGradient = tryGradient(fill, "FillGradient", fillSeq, 0)
    end

    local dismissButton = create("TextButton", "DismissButton", {
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -20, 1, -14),
        Size = UDim2.fromOffset(78, 24),
        BackgroundColor3 = colors.Stop,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = Enum.Font.GothamMedium,
        Text = "Dismiss",
        TextColor3 = colors.StopText,
        TextSize = 11,
        Visible = false,
        ZIndex = 2,
    }, card)
    create("UICorner", "DismissCorner", { CornerRadius = UDim.new(0, 6) }, dismissButton)
    create("UIStroke", "DismissBorder", {
        Color = colors.StopBorder,
        Thickness = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, dismissButton)

    local handle = {
        Gui = gui,
        Card = card,
        StatusLabel = statusLabel,
        PercentLabel = percentLabel,
        ProgressFill = fill,
        DismissButton = dismissButton,
        Progress = 0,
        Finished = false,
        Failed = false,
        Destroyed = false,
        HubReported = false,
        _animConn = nil,
    }

    local displayProgress = 0

    local function tween(inst, duration, style, dir, goals)
        local t = tweenService:Create(inst, TweenInfo.new(duration, style, dir), goals)
        t:Play()
        return t
    end

    local openDur = 0.26
    tween(cardScale, openDur, Enum.EasingStyle.Back, Enum.EasingDirection.Out, { Scale = 1 })
    tween(card, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, { BackgroundTransparency = 0.03 })
    tween(topSheen, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, { BackgroundTransparency = 0 })
    tween(cardStroke, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, { Transparency = 0.14 })
    tween(statusDot, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, { BackgroundTransparency = 0 })
    tween(titleLabel, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, { TextTransparency = 0 })
    tween(percentLabel, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, { TextTransparency = 0 })
    tween(statusLabel, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, { TextTransparency = 0 })
    tween(track, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, { BackgroundTransparency = 0 })
    tween(trackStroke, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, { Transparency = 0.55 })
    tween(fill, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, { BackgroundTransparency = 0 })

    local startClock = os.clock()
    local lastClock = startClock
    local stepSignal = runService and (runService.RenderStepped or runService.Heartbeat)
    if stepSignal and type(stepSignal.Connect) == "function" then
        handle._animConn = stepSignal:Connect(function()
            if handle.Destroyed or handle.Finished or handle.Failed then
                return
            end
            local now = os.clock()
            local dt = math.clamp(now - lastClock, 0.001, 0.1)
            lastClock = now
            local elapsed = now - startClock

            local cycle = (elapsed * 0.68) % 1
            local ringSize = math.floor(7 + cycle * 11)
            pulseRing.Size = UDim2.fromOffset(ringSize, ringSize)
            pulseRingStroke.Transparency = 0.48 + 0.52 * cycle

            if fillGradient then
                local sweep = ((elapsed * 0.85) % 2) - 1
                fillGradient.Offset = Vector2.new(sweep, 0)
            end

            if displayProgress < handle.Progress then
                local step = math.max(1, (handle.Progress - displayProgress) * math.min(1, dt * 14))
                displayProgress = math.min(handle.Progress, displayProgress + step)
                percentLabel.Text = tostring(math.floor(displayProgress + 0.5)) .. "%"
            end
        end)
    end

    local function stopAnim()
        if handle._animConn then
            pcall(handle._animConn.Disconnect, handle._animConn)
            handle._animConn = nil
        end
    end

    function handle:Destroy()
        if self.Destroyed then
            return
        end
        self.Destroyed = true
        stopAnim()
        if readGlobalLoader() == self then
            writeGlobalLoader(nil)
        end
        if self.Gui then
            pcall(self.Gui.Destroy, self.Gui)
        end
    end

    function handle:SetProgress(percent, statusText, fromHub)
        if self.Destroyed or self.Finished or self.Failed then
            return
        end
        if fromHub ~= false then
            self.HubReported = true
        end
        local numeric = math.clamp(math.floor((tonumber(percent) or self.Progress) + 0.5), 0, 100)
        if numeric > self.Progress then
            self.Progress = numeric
            if not self._animConn then
                displayProgress = numeric
                percentLabel.Text = tostring(numeric) .. "%"
            end
            tween(fill, 0.26, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {
                Size = UDim2.fromScale(numeric / 100, 1),
            })
        end
        if type(statusText) == "string" and statusText ~= "" and statusText ~= statusLabel.Text then
            statusLabel.Text = statusText
            statusLabel.TextTransparency = 0.45
            tween(statusLabel, 0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, { TextTransparency = 0 })
        end
    end

    function handle:Finish(statusText)
        if self.Destroyed or self.Finished or self.Failed then
            return
        end
        self.Finished = true
        self.Progress = 100
        displayProgress = 100
        stopAnim()
        percentLabel.Text = "100%"
        percentLabel.TextColor3 = colors.Success
        statusLabel.Text = type(statusText) == "string" and statusText ~= "" and statusText or "Ready"
        statusLabel.TextTransparency = 0
        statusDot.BackgroundColor3 = colors.Success
        if dotGlow then dotGlow.Color = colors.Success end
        if fillGlow then fillGlow.Color = colors.Success end
        pulseRingStroke.Transparency = 1
        if fillGradient then
            fillGradient.Offset = Vector2.new(0, 0)
        end
        tween(fill, 0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {
            Size = UDim2.fromScale(1, 1),
        })

        task.spawn(function()
            task.wait(0.28)
            if self.Destroyed then
                return
            end
            local closeDur = 0.22
            tween(cardScale, closeDur, Enum.EasingStyle.Quad, Enum.EasingDirection.In, { Scale = 0.95 })
            tween(card, closeDur, Enum.EasingStyle.Quad, Enum.EasingDirection.In, { BackgroundTransparency = 1 })
            tween(topSheen, closeDur, Enum.EasingStyle.Quad, Enum.EasingDirection.In, { BackgroundTransparency = 1 })
            tween(cardStroke, closeDur, Enum.EasingStyle.Quad, Enum.EasingDirection.In, { Transparency = 1 })
            tween(statusDot, closeDur, Enum.EasingStyle.Quad, Enum.EasingDirection.In, { BackgroundTransparency = 1 })
            tween(titleLabel, closeDur, Enum.EasingStyle.Quad, Enum.EasingDirection.In, { TextTransparency = 1 })
            tween(percentLabel, closeDur, Enum.EasingStyle.Quad, Enum.EasingDirection.In, { TextTransparency = 1 })
            tween(statusLabel, closeDur, Enum.EasingStyle.Quad, Enum.EasingDirection.In, { TextTransparency = 1 })
            tween(track, closeDur, Enum.EasingStyle.Quad, Enum.EasingDirection.In, { BackgroundTransparency = 1 })
            tween(trackStroke, closeDur, Enum.EasingStyle.Quad, Enum.EasingDirection.In, { Transparency = 1 })
            tween(fill, closeDur, Enum.EasingStyle.Quad, Enum.EasingDirection.In, { BackgroundTransparency = 1 })
            task.wait(closeDur + 0.04)
            self:Destroy()
        end)
    end

    function handle:Fail(message)
        if self.Destroyed or self.Finished or self.Failed then
            return
        end
        self.Failed = true
        stopAnim()
        if readGlobalLoader() == self then
            writeGlobalLoader(nil)
        end
        statusDot.BackgroundColor3 = colors.Error
        if dotGlow then dotGlow.Color = colors.Error end
        if fillGlow then fillGlow.Color = colors.Error end
        pulseRingStroke.Transparency = 1
        if strokeGradient then
            pcall(strokeGradient.Destroy, strokeGradient)
            strokeGradient = nil
        end
        if fillGradient then
            pcall(fillGradient.Destroy, fillGradient)
            fillGradient = nil
        end
        cardStroke.Color = colors.Error
        topSheen.BackgroundColor3 = colors.Error
        fill.BackgroundColor3 = colors.Error
        percentLabel.Text = "ERR"
        percentLabel.TextColor3 = colors.Error
        statusLabel.TextColor3 = colors.StopText
        statusLabel.TextTransparency = 0
        local clean = tostring(message or "Failed to load DomiHub"):gsub("[\r\n]+", " ")
        if #clean > 72 then
            clean = clean:sub(1, 69) .. "..."
        end
        statusLabel.Text = clean
        dismissButton.Visible = true
        tween(card, 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {
            Size = UDim2.fromOffset(CARD_WIDTH, CARD_ERROR_HEIGHT),
        })
    end

    dismissButton.Activated:Connect(function()
        handle:Destroy()
    end)

    writeGlobalLoader(handle)
    return handle
end

function DomiLoader.Run(hubUrl, options)
    options = options or {}
    local genv = getGenv()
    local resolvedUrl = (type(genv) == "table" and type(genv.__DOMI_HUB_URL__) == "string" and genv.__DOMI_HUB_URL__)
        or hubUrl
    local loader = DomiLoader.Create(options)
    if type(resolvedUrl) ~= "string" or resolvedUrl == "" then
        loader:Fail("Hub URL is not configured")
        return loader, false
    end

    loader:SetProgress(15, "Downloading DomiHub...", false)
    local okFetch, source = pcall(function()
        return game:HttpGet(resolvedUrl)
    end)
    if not okFetch or type(source) ~= "string" or source == "" then
        loader:Fail("Download failed: " .. tostring(source))
        return loader, false
    end

    loader:SetProgress(30, "Preparing runtime...", false)
    local chunk, compileErr = loadstring(source)
    if type(chunk) ~= "function" then
        loader:Fail("Compile failed: " .. tostring(compileErr))
        return loader, false
    end

    local okRun, runErr = pcall(chunk)
    if not okRun then
        loader:Fail(tostring(runErr))
        return loader, false
    end

    if not loader.Finished and not loader.Failed and not loader.Destroyed then
        if loader.HubReported then
            task.spawn(function()
                local deadline = os.clock() + 45
                while not loader.Finished and not loader.Failed and not loader.Destroyed and os.clock() < deadline do
                    task.wait(0.1)
                end
                if not loader.Finished and not loader.Failed and not loader.Destroyed then
                    loader:Finish("Ready")
                end
            end)
        else
            local players = game:GetService("Players")
            local localPlayer = players and players.LocalPlayer
            local playerGui = localPlayer and localPlayer:FindFirstChild("PlayerGui")
            if playerGui and playerGui:FindFirstChild(HUB_GUI_NAME) then
                loader:Finish("Ready")
            else
                task.spawn(function()
                    local deadline = os.clock() + 15
                    while not loader.Finished and not loader.Failed and not loader.Destroyed and os.clock() < deadline do
                        if loader.HubReported then
                            return
                        end
                        playerGui = playerGui or (localPlayer and localPlayer:FindFirstChild("PlayerGui"))
                        if playerGui and playerGui:FindFirstChild(HUB_GUI_NAME) then
                            loader:Finish("Ready")
                            return
                        end
                        task.wait(0.08)
                    end
                    if not loader.Finished and not loader.Failed and not loader.Destroyed then
                        loader:Finish("Ready")
                    end
                end)
            end
        end
    end

    return loader, true
end

return DomiLoader.Run(HUB_URL)
