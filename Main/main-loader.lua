local HUB_URL = "https://cdn.luaprotect.dev/u/abe42b/feOKsZf_l-jrzOIr"
local UI_URL = "https://cdn.luaprotect.dev/u/abe42b/cUGo8D1ZhvVhAZfZ"

local DomiLoader = {}

local GUI_NAME = "DomiHubLoader"
local HUB_GUI_NAME = "DomiHubFarm"
local CARD_W, CARD_H, CARD_ERR_H = 304, 112, 160

local WAIT_HINTS = {
    { 0, "Please wait, this may take a moment..." },
    { 6, "Still loading, hang tight..." },
    { 14, "Almost there, thanks for waiting..." },
}

local rgb = Color3.fromRGB
local WHITE = rgb(255, 255, 255)
local BLACK = rgb(0, 0, 0)
local COLORS = {
    SurfaceTop = rgb(26, 30, 48),
    SurfaceBottom = rgb(16, 19, 31),
    TopSheen = rgb(110, 118, 240),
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
    Hint = rgb(116, 126, 156),
    Success = rgb(136, 198, 162),
    Error = rgb(224, 128, 120),
    Stop = rgb(54, 32, 44),
    StopBorder = rgb(124, 72, 88),
    StopText = rgb(246, 196, 208),
}

local DEFAULT_LOCALES_URL = "https://raw.githubusercontent.com/slothslothsloth-glitch/Domi-Hub/main"
local DEFAULT_LANGUAGES = {
    { code = "en", name = "English" },
    { code = "zh-CN", name = "简体中文" },
}

local function getEnv()
    return type(getgenv) == "function" and getgenv() or _G
end

local function safeIsFile(path)
    if type(isfile) ~= "function" then return false end
    local ok, exists = pcall(isfile, path)
    return ok and exists == true
end

local function safeReadFile(path)
    if type(readfile) ~= "function" then return nil end
    local ok, content = pcall(readfile, path)
    return ok and type(content) == "string" and content or nil
end

local function safeEnsureFolder(path)
    if type(makefolder) ~= "function" then return end
    local exists = false
    if type(isfolder) == "function" then
        local ok, res = pcall(isfolder, path)
        exists = ok and res == true
    end
    if not exists then
        pcall(makefolder, path)
    end
end

local function safeWriteFile(path, content)
    if type(writefile) ~= "function" then return end
    safeEnsureFolder("DomiHub")
    safeEnsureFolder("DomiHub/locales")
    pcall(writefile, path, content)
end

local function safeWriteCacheFile(path, content)
    if type(writefile) ~= "function" or type(content) ~= "string" or content == "" then return end
    safeEnsureFolder("DomiHub")
    pcall(writefile, path, content)
end

local function urlCachePath(url)
    local h = 5381
    for i = 1, #url do
        h = (h * 33 + string.byte(url, i)) % 4294967296
    end
    return string.format("DomiHub/domi-ui-%08x.cache.lua", h)
end

local function utf8Truncate(text, maxChars)
    if type(utf8) == "table" and type(utf8.len) == "function" and type(utf8.offset) == "function" then
        local len = utf8.len(text)
        if len and len > maxChars then
            local cutoff = utf8.offset(text, maxChars + 1)
            if cutoff then
                return text:sub(1, cutoff - 1) .. "..."
            end
        elseif len then
            return text
        end
    end
    return #text > maxChars and (text:sub(1, math.max(1, maxChars - 3)) .. "...") or text
end

local function normalizePreloadLang(raw)
    if type(raw) ~= "string" then return nil end
    local trimmed = raw:match("^%s*(.-)%s*$")
    if trimmed == "" then return nil end
    local lower = string.lower(trimmed)
    if lower == "zh" or lower == "cn" or lower == "zh-cn" or lower == "zh_cn" or lower == "chinese" or lower == "中文" or lower == "简体中文" then
        return "zh-CN"
    elseif lower == "en" or lower == "en-us" or lower == "english" then
        return "en"
    end
    return trimmed
end

local function readCachedLocale(env, baseUrl)
    local http = game:GetService("HttpService")
    local resolvedBase = env.__DOMI_LOCALES_URL__ or baseUrl or DEFAULT_LOCALES_URL
    local lang = "en"
    local existingDoc = nil
    if safeIsFile("DomiHub/Interface.json") then
        local raw = safeReadFile("DomiHub/Interface.json")
        if raw then
            local ok, doc = pcall(http.JSONDecode, http, raw)
            if ok and type(doc) == "table" and type(doc.Interface) == "table" then
                existingDoc = doc
                if type(doc.Interface.Language) == "string" then
                    lang = doc.Interface.Language
                end
            end
        end
    end
    local forced = normalizePreloadLang(env.Language or env.DomiLanguage or (_G and (_G.Language or _G.DomiLanguage)))
    if forced then
        lang = forced
        local doc = existingDoc or { SchemaVersion = 1, Interface = {} }
        doc.SchemaVersion = doc.SchemaVersion or 1
        doc.Interface = type(doc.Interface) == "table" and doc.Interface or {}
        if doc.Interface.Language ~= forced then
            doc.Interface.Language = forced
            local okEnc, encoded = pcall(http.JSONEncode, http, doc)
            if okEnc and type(encoded) == "string" then
                safeWriteFile("DomiHub/Interface.json", encoded)
            end
        end
    end
    local strings = {}
    if lang ~= "en" then
        local cachePath = "DomiHub/locales/" .. lang .. ".json"
        if safeIsFile(cachePath) then
            local raw = safeReadFile(cachePath)
            if raw then
                local ok, cached = pcall(http.JSONDecode, http, raw)
                if ok and type(cached) == "table" then strings = cached end
            end
        end
    end
    local languages = DEFAULT_LANGUAGES
    local manifestCache = "DomiHub/locales/manifest.json"
    if safeIsFile(manifestCache) then
        local raw = safeReadFile(manifestCache)
        if raw then
            local ok, cachedMan = pcall(http.JSONDecode, http, raw)
            if ok and type(cachedMan) == "table" and type(cachedMan.languages) == "table" and #cachedMan.languages > 0 then
                languages = cachedMan.languages
            end
        end
    end
    local hasCachedLocale = (lang == "en") or (next(strings) ~= nil)
    local locale = { Code = lang, Strings = strings, Languages = languages, BaseUrl = resolvedBase }
    env.__DOMI_LOCALE__ = locale
    local function translate(text)
        return locale.Strings[text] or text
    end
    return translate, locale, hasCachedLocale
end

local function refreshLocaleAsync(env, locale, onUpdated, deferSecs)
    if type(game.HttpGet) ~= "function" or type(task) ~= "table" then
        return
    end
    local http = game:GetService("HttpService")
    local resolvedBase = locale.BaseUrl
    local lang = locale.Code
    local function run()
        if lang ~= "en" then
            local okFetch, body = pcall(game.HttpGet, game, resolvedBase .. "/" .. lang .. ".json")
            if okFetch and type(body) == "string" and body ~= "" then
                local okDec, decoded = pcall(http.JSONDecode, http, body)
                if okDec and type(decoded) == "table" then
                    locale.Strings = decoded
                    safeWriteFile("DomiHub/locales/" .. lang .. ".json", body)
                    if onUpdated then onUpdated() end
                end
            end
        end
        local okMan, manBody = pcall(game.HttpGet, game, resolvedBase .. "/manifest.json")
        if okMan and type(manBody) == "string" and manBody ~= "" then
            local okDec, man = pcall(http.JSONDecode, http, manBody)
            if okDec and type(man) == "table" and type(man.languages) == "table" and #man.languages > 0 then
                locale.Languages = man.languages
                safeWriteFile("DomiHub/locales/manifest.json", manBody)
            end
        end
    end
    if deferSecs and deferSecs > 0 and type(task.delay) == "function" then
        task.delay(deferSecs, run)
    elseif type(task.spawn) == "function" then
        task.spawn(run)
    end
end

local function isValidUiLib(v)
    return type(v) == "table" and type(v.CreateWindow) == "function"
end

local function getGuiContainers()
    local list, seen = {}, {}
    local function add(obj)
        if obj and not seen[obj] then
            seen[obj] = true
            list[#list + 1] = obj
        end
    end
    if type(gethui) == "function" then
        local ok, hui = pcall(gethui)
        if ok then add(hui) end
    end
    local okCore, coreGui = pcall(game.GetService, game, "CoreGui")
    if okCore then add(coreGui) end
    local player = game:GetService("Players").LocalPlayer
    if player then
        add(player:FindFirstChild("PlayerGui"))
    end
    return list
end

local function make(className, name, props, parent)
    local inst = Instance.new(className)
    inst.Name = name
    for k, v in pairs(props) do
        inst[k] = v
    end
    inst.Parent = parent
    return inst
end

local function round(parent, radius)
    return make("UICorner", "Corner", { CornerRadius = radius }, parent)
end

local function addShadow(parent, name, color, blur, offsetY, zIndex)
    local ok, shadow = pcall(make, "UIShadow", name, {
        BlurRadius = UDim.new(0, blur),
        Color = color,
        Offset = UDim2.fromOffset(0, offsetY),
        ShowBehindParent = true,
        Spread = UDim2.fromOffset(0, 0),
        Transparency = 1,
        ZIndex = zIndex,
    }, parent)
    return ok and shadow or nil
end

function DomiLoader.Create(options)
    options = options or {}
    local env = getEnv()
    local t, locale, hasCachedLocale = readCachedLocale(env, options.LocalesUrl)
    local currentRawStatus = options.InitialStatus or "Initializing..."
    local tweenService = game:GetService("TweenService")
    local runService = game:GetService("RunService")

    local previous = env.__DOMI_LOADER__
    if previous then
        previous:Destroy()
    end

    local mountParent = options.Parent or getGuiContainers()[1]
    if not mountParent then
        local player = game:GetService("Players").LocalPlayer
        mountParent = player and player:WaitForChild("PlayerGui")
    end
    if mountParent then
        local stale = mountParent:FindFirstChild(GUI_NAME)
        if stale then stale:Destroy() end
    end

    local gui = make("ScreenGui", GUI_NAME, {
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        DisplayOrder = 999999,
    }, mountParent)

    local card = make("Frame", "LoaderCard", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(CARD_W, CARD_H),
        BackgroundColor3 = WHITE,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }, gui)
    round(card, UDim.new(0, 12))
    local ambientShadow = addShadow(card, "LoaderAmbientShadow", BLACK, 26, 9, -2)
    local contactShadow = addShadow(card, "LoaderContactShadow", BLACK, 8, 2, -1)
    make("UIGradient", "SurfaceGradient", {
        Color = ColorSequence.new(COLORS.SurfaceTop, COLORS.SurfaceBottom),
        Rotation = 90,
    }, card)

    local cardStroke = make("UIStroke", "Border", {
        Color = WHITE,
        Thickness = 1.15,
        Transparency = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, card)
    local strokeGradient = make("UIGradient", "BorderGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, COLORS.BorderTop),
            ColorSequenceKeypoint.new(0.32, COLORS.BorderMid),
            ColorSequenceKeypoint.new(1, COLORS.Border),
        }),
        Rotation = 90,
    }, cardStroke)

    local topSheen = make("Frame", "TopSheen", {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = COLORS.TopSheen,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 1,
    }, card)
    round(topSheen, UDim.new(0, 12))
    make("UIGradient", "SheenFade", {
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.91),
            NumberSequenceKeypoint.new(0.45, 0.98),
            NumberSequenceKeypoint.new(1, 1),
        }),
    }, topSheen)

    local cardScale = make("UIScale", "CardScale", { Scale = 0.92 }, card)

    local header = make("Frame", "Header", {
        Position = UDim2.fromOffset(20, 16),
        Size = UDim2.new(1, -40, 0, 22),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 2,
    }, card)

    local pulseRing = make("Frame", "PulseRing", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(5, 11),
        Size = UDim2.fromOffset(10, 10),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }, header)
    round(pulseRing, UDim.new(1, 0))
    local pulseRingStroke = make("UIStroke", "RingStroke", {
        Color = COLORS.LogoLilac,
        Thickness = 1,
        Transparency = 1,
    }, pulseRing)

    local statusDot = make("Frame", "StatusDot", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(5, 11),
        Size = UDim2.fromOffset(6, 6),
        BackgroundColor3 = COLORS.LogoLilac,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }, header)
    round(statusDot, UDim.new(1, 0))
    local dotGlow = addShadow(statusDot, "DotGlow", COLORS.LogoBlue, 8, 0, -1)

    local titleLabel = make("TextLabel", "Title", {
        Position = UDim2.fromOffset(18, 0),
        Size = UDim2.new(1, -18, 1, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        Text = options.Title or "DOMI HUB",
        TextColor3 = COLORS.TitleText,
        TextSize = 14,
        TextTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, header)

    local metaRow = make("Frame", "MetaRow", {
        Position = UDim2.fromOffset(20, 49),
        Size = UDim2.new(1, -40, 0, 16),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 2,
    }, card)

    local statusLabel = make("TextLabel", "StatusText", {
        Size = UDim2.new(1, -46, 1, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        Text = t(options.InitialStatus or "Initializing..."),
        TextColor3 = COLORS.Quiet,
        TextSize = 12,
        TextTransparency = 1,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, metaRow)

    local percentLabel = make("TextLabel", "PercentText", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.fromOffset(42, 16),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamSemibold,
        Text = "0%",
        TextColor3 = COLORS.Accent,
        TextSize = 11,
        TextTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Right,
    }, metaRow)

    local track = make("Frame", "ProgressTrack", {
        Position = UDim2.fromOffset(20, 73),
        Size = UDim2.new(1, -40, 0, 5),
        BackgroundColor3 = COLORS.Control,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 2,
    }, card)
    round(track, UDim.new(1, 0))
    local trackStroke = make("UIStroke", "TrackBorder", {
        Color = COLORS.Border,
        Thickness = 1,
        Transparency = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, track)

    local fill = make("Frame", "ProgressFill", {
        Size = UDim2.fromScale(0, 1),
        BackgroundColor3 = WHITE,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }, track)
    round(fill, UDim.new(1, 0))
    local fillGlow = addShadow(fill, "FillGlow", COLORS.LogoBlue, 10, 0, -1)
    local fillGradient = make("UIGradient", "FillGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, COLORS.LogoBlue),
            ColorSequenceKeypoint.new(0.45, COLORS.LogoLilac),
            ColorSequenceKeypoint.new(0.55, COLORS.ShimmerGlow),
            ColorSequenceKeypoint.new(0.65, COLORS.LogoLilac),
            ColorSequenceKeypoint.new(1, COLORS.LogoBlue),
        }),
    }, fill)

    local hintLabel = make("TextLabel", "HintText", {
        Position = UDim2.fromOffset(20, 87),
        Size = UDim2.new(1, -40, 0, 14),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        Text = t(WAIT_HINTS[1][2]),
        TextColor3 = COLORS.Hint,
        TextSize = 10,
        TextTransparency = 1,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 2,
    }, card)

    local dismissButton = make("TextButton", "DismissButton", {
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -20, 1, -14),
        Size = UDim2.fromOffset(78, 24),
        BackgroundColor3 = COLORS.Stop,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = Enum.Font.GothamMedium,
        Text = t("Dismiss"),
        TextColor3 = COLORS.StopText,
        TextSize = 11,
        Visible = false,
        ZIndex = 2,
    }, card)
    round(dismissButton, UDim.new(0, 6))
    make("UIStroke", "DismissBorder", {
        Color = COLORS.StopBorder,
        Thickness = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, dismissButton)

    local fadeTargets = {
        { card, "BackgroundTransparency", 0.03 },
        { topSheen, "BackgroundTransparency", 0 },
        { cardStroke, "Transparency", 0.14 },
        { statusDot, "BackgroundTransparency", 0 },
        { titleLabel, "TextTransparency", 0 },
        { percentLabel, "TextTransparency", 0 },
        { statusLabel, "TextTransparency", 0 },
        { hintLabel, "TextTransparency", 0 },
        { track, "BackgroundTransparency", 0 },
        { trackStroke, "Transparency", 0.55 },
        { fill, "BackgroundTransparency", 0 },
    }
    for _, shadow in ipairs({
        { ambientShadow, 0.82 },
        { contactShadow, 0.66 },
        { dotGlow, 0.45 },
        { fillGlow, 0.52 },
    }) do
        if shadow[1] then
            fadeTargets[#fadeTargets + 1] = { shadow[1], "Transparency", shadow[2] }
        end
    end

    local handle = {
        Gui = gui,
        Card = card,
        StatusLabel = statusLabel,
        PercentLabel = percentLabel,
        HintLabel = hintLabel,
        ProgressFill = fill,
        DismissButton = dismissButton,
        Progress = 0,
        Finished = false,
        Failed = false,
        TimedOut = false,
        Destroyed = false,
        HubReported = false,
    }

    local CREEP_CAP = 89
    local displayProgress = 0
    local visualProgress = 0
    local animConn

    local function tween(inst, duration, style, dir, goals)
        local anim = tweenService:Create(inst, TweenInfo.new(duration, style, dir), goals)
        anim:Play()
        return anim
    end

    local function setVisualProgress(target, duration)
        if target <= visualProgress then return end
        visualProgress = target
        tween(fill, duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {
            Size = UDim2.fromScale(target / 100, 1),
        })
    end

    local function fadeAll(duration, style, dir, visible)
        for _, entry in ipairs(fadeTargets) do
            tween(entry[1], duration, style, dir, {
                [entry[2]] = visible and entry[3] or 1,
            })
        end
    end

    local function stopAnim()
        if animConn then
            animConn:Disconnect()
            animConn = nil
        end
        if handle._TimeoutThread and type(task) == "table" and type(task.cancel) == "function" then
            pcall(task.cancel, handle._TimeoutThread)
            handle._TimeoutThread = nil
        end
    end

    tween(cardScale, 0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out, { Scale = 1 })
    fadeAll(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, true)

    local startClock = os.clock()
    local lastClock = startClock
    local nextCreepAt = startClock + 0.35 + math.random() * 0.45
    animConn = (runService.RenderStepped or runService.Heartbeat):Connect(function()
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
        fillGradient.Offset = Vector2.new(((elapsed * 0.85) % 2) - 1, 0)

        local nextHint = t(WAIT_HINTS[1][2])
        for i = #WAIT_HINTS, 1, -1 do
            if elapsed >= WAIT_HINTS[i][1] then
                nextHint = t(WAIT_HINTS[i][2])
                break
            end
        end
        if nextHint ~= hintLabel.Text then
            hintLabel.Text = nextHint
            hintLabel.TextTransparency = 0.55
            tween(hintLabel, 0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, { TextTransparency = 0 })
        end

        if visualProgress < CREEP_CAP and now >= nextCreepAt then
            local remaining = CREEP_CAP - visualProgress
            local maxStep = math.min(remaining, remaining > 25 and 5 or (remaining > 10 and 3 or 1))
            setVisualProgress(visualProgress + math.random(1, maxStep), 0.32)
            nextCreepAt = now + 0.25 + math.random() * 0.65
        end

        if displayProgress < visualProgress then
            local step = math.max(1, (visualProgress - displayProgress) * math.min(1, dt * 24))
            displayProgress = math.min(visualProgress, displayProgress + step)
            percentLabel.Text = math.floor(displayProgress + 0.5) .. "%"
        end
    end)

    function handle:Destroy()
        if self.Destroyed then return end
        self.Destroyed = true
        stopAnim()
        if env.__DOMI_LOADER__ == self then
            env.__DOMI_LOADER__ = nil
        end
        gui:Destroy()
    end

    function handle:SetProgress(percent, statusText, fromHub)
        if self.Destroyed or self.Finished or self.Failed then return end
        if fromHub ~= false then
            self.HubReported = true
        end
        local numeric = math.clamp(math.floor((percent or self.Progress) + 0.5), 0, 100)
        if numeric > self.Progress then
            self.Progress = numeric
            setVisualProgress(numeric, 0.26)
            nextCreepAt = os.clock() + 0.55 + math.random() * 0.55
        end
        if statusText and statusText ~= "" then
            currentRawStatus = statusText
            local translated = t(statusText)
            if translated ~= statusLabel.Text then
                statusLabel.Text = translated
                statusLabel.TextTransparency = 0.45
                tween(statusLabel, 0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, { TextTransparency = 0 })
            end
        end
        if self._OnProgress then self._OnProgress() end
    end

    function handle:Finish(statusText, onComplete)
        if self.Destroyed or self.Finished then return false end
        if self.Failed then
            if self.TimedOut then
                self.Finished = true
                self.Failed = false
                self.TimedOut = false
                if onComplete then onComplete() end
                self:Destroy()
                return true
            end
            return false
        end
        self.Finished = true
        self.Progress = 100
        if onComplete then onComplete() end
        local startVal = displayProgress
        local rampDur = startVal < 98 and math.clamp((100 - startVal) / 360, 0.09, 0.16) or 0.08
        tween(fill, rampDur, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {
            Size = UDim2.fromScale(1, 1),
        })

        task.spawn(function()
            local steps = math.max(1, math.floor(rampDur / 0.016))
            for i = 1, steps do
                if self.Destroyed then return end
                local alpha = i / steps
                displayProgress = startVal + (100 - startVal) * (1 - (1 - alpha) ^ 2)
                percentLabel.Text = math.floor(displayProgress + 0.5) .. "%"
                task.wait(rampDur / steps)
            end
            if self.Destroyed then return end

            displayProgress = 100
            stopAnim()
            percentLabel.Text = "100%"
            percentLabel.TextColor3 = COLORS.Success
            statusLabel.Text = t((statusText and statusText ~= "") and statusText or "Ready")
            statusLabel.TextTransparency = 0
            tween(hintLabel, 0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, { TextTransparency = 1 })
            statusDot.BackgroundColor3 = COLORS.Success
            if dotGlow then dotGlow.Color = COLORS.Success end
            if fillGlow then fillGlow.Color = COLORS.Success end
            pulseRingStroke.Transparency = 1
            fillGradient.Offset = Vector2.new(0, 0)

            task.wait(0.12)
            if self.Destroyed then return end
            tween(cardScale, 0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In, { Scale = 0.95 })
            fadeAll(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In, false)
            task.wait(0.16)
            self:Destroy()
        end)
        return true
    end

    function handle:Fail(message, isTimeout)
        if self.Destroyed or self.Finished or self.Failed then return end
        self.Failed = true
        self.TimedOut = isTimeout == true
        stopAnim()
        if not self.TimedOut and env.__DOMI_LOADER__ == self then
            env.__DOMI_LOADER__ = nil
        end
        statusDot.BackgroundColor3 = COLORS.Error
        if dotGlow then dotGlow.Color = COLORS.Error end
        if fillGlow then fillGlow.Color = COLORS.Error end
        pulseRingStroke.Transparency = 1
        strokeGradient:Destroy()
        fillGradient:Destroy()
        cardStroke.Color = COLORS.Error
        topSheen.BackgroundColor3 = COLORS.Error
        fill.BackgroundColor3 = COLORS.Error
        percentLabel.Text = "ERR"
        percentLabel.TextColor3 = COLORS.Error
        statusLabel.TextColor3 = COLORS.StopText
        statusLabel.TextTransparency = 0
        hintLabel.Visible = false
        local rawMessage = tostring(message or "Failed to load DomiHub")
        if warn then warn("[DomiLoader] " .. rawMessage) end
        local clean = t(rawMessage):gsub("[\r\n]+", " ")
        statusLabel.Parent = card
        statusLabel.Position = UDim2.fromOffset(20, 46)
        statusLabel.Size = UDim2.new(1, -40, 0, 56)
        statusLabel.TextWrapped = true
        statusLabel.TextYAlignment = Enum.TextYAlignment.Top
        statusLabel.Text = utf8Truncate(clean, 160)
        track.Position = UDim2.fromOffset(20, 108)
        dismissButton.Text = t("Dismiss")
        dismissButton.Visible = true
        tween(card, 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {
            Size = UDim2.fromOffset(CARD_W, CARD_ERR_H),
        })
    end

    dismissButton.Activated:Connect(function()
        handle:Destroy()
    end)

    env.__DOMI_LOADER__ = handle
    refreshLocaleAsync(env, locale, function()
        if handle.Destroyed or handle.Finished or handle.Failed then return end
        statusLabel.Text = t(currentRawStatus)
        dismissButton.Text = t("Dismiss")
    end, hasCachedLocale and 3 or 0)
    return handle
end

function DomiLoader.Run(hubUrl, options)
    options = options or {}
    local env = getEnv()
    local resolvedUrl = env.__DOMI_HUB_URL__ or hubUrl
    local resolvedUiUrl = env.__DOMI_UI_URL__ or options.UiUrl
    local loader = DomiLoader.Create(options)
    local timeoutSeconds = options.TimeoutSeconds or 90
    local timeoutDeadline = os.clock() + timeoutSeconds
    local function armTimeout()
        timeoutDeadline = os.clock() + timeoutSeconds
        if loader._TimeoutThread and type(task) == "table" and type(task.cancel) == "function" then
            pcall(task.cancel, loader._TimeoutThread)
            loader._TimeoutThread = nil
        end
        if type(task) == "table" and type(task.delay) == "function" then
            loader._TimeoutThread = task.delay(timeoutSeconds, function()
                if not loader.Finished and not loader.Failed and not loader.Destroyed then
                    loader:Fail("Timed out waiting for DomiHub", true)
                end
            end)
        end
    end
    loader._OnProgress = armTimeout
    armTimeout()

    local function cancelled()
        return (loader.Destroyed or loader.Failed) and not loader.Finished
    end

    if type(resolvedUrl) ~= "string" or resolvedUrl == "" then
        loader:Fail("Hub URL is not configured")
        return loader, false
    end

    local function spawnFetch(url)
        local state = { Done = false }
        local function doFetch()
            local okFetch, source = pcall(game.HttpGet, game, url)
            state.Ok = okFetch and type(source) == "string" and source ~= ""
            state.Source = source
            state.Done = true
        end
        if type(task) == "table" and type(task.spawn) == "function" then
            task.spawn(doFetch)
        else
            doFetch()
        end
        return state
    end

    local function compileSource(source, label, loadPct, loadMsg)
        loader:SetProgress(loadPct, loadMsg, false)
        local chunk, err = loadstring(source)
        if type(chunk) ~= "function" then
            loader:Fail(label .. " compile failed: " .. tostring(err))
            return nil, false
        end
        return chunk, true
    end

    local hasUi = type(resolvedUiUrl) == "string" and resolvedUiUrl ~= ""
    local uiCachePath = hasUi and urlCachePath(resolvedUiUrl) or nil
    local uiCachedChunk, uiCachedSource
    if hasUi and safeIsFile(uiCachePath) then
        local cached = safeReadFile(uiCachePath)
        if cached and #cached > 32 then
            local fn = loadstring(cached)
            if type(fn) == "function" then
                uiCachedChunk = fn
                uiCachedSource = cached
            end
        end
    end

    local uiFetchState
    if hasUi then
        env.__DOMI_UI_LIB__ = nil
        if not uiCachedChunk then
            loader:SetProgress(12, "Downloading DomiUI...", false)
            uiFetchState = spawnFetch(resolvedUiUrl)
        else
            loader:SetProgress(28, "Loading DomiUI...", false)
        end
    else
        loader:SetProgress(15, "Downloading DomiHub...", false)
    end

    local hubFetchState = spawnFetch(resolvedUrl)

    if hasUi then
        local uiChunk = uiCachedChunk
        if not uiChunk then
            while not uiFetchState.Done and not cancelled() do
                task.wait(0.02)
            end
            if cancelled() then return loader, false end
            if not uiFetchState.Ok then
                loader:Fail("DomiUI download failed: " .. tostring(uiFetchState.Source))
                return loader, false
            end
            local okCompile
            uiChunk, okCompile = compileSource(uiFetchState.Source, "DomiUI", 28, "Loading DomiUI...")
            if not okCompile or cancelled() then return loader, false end
        end

        local okRun, uiLib = pcall(uiChunk)
        if cancelled() then return loader, false end
        if not okRun then
            loader:Fail("DomiUI failed: " .. tostring(uiLib))
            return loader, false
        end
        if not isValidUiLib(uiLib) then
            local deadline = os.clock() + 15
            uiLib = env.__DOMI_UI_LIB__
            while not cancelled() and not isValidUiLib(uiLib) and os.clock() < deadline do
                task.wait(0.05)
                uiLib = env.__DOMI_UI_LIB__
            end
        end
        if cancelled() then return loader, false end
        if not isValidUiLib(uiLib) then
            loader:Fail("DomiUI did not export a valid module table")
            return loader, false
        end
        env.__DOMI_UI_LIB__ = uiLib

        if uiFetchState and uiFetchState.Ok then
            safeWriteCacheFile(uiCachePath, uiFetchState.Source)
        elseif uiCachedSource and type(task) == "table" and type(task.delay) == "function" then
            local refreshUrl, refreshPath, prevSrc = resolvedUiUrl, uiCachePath, uiCachedSource
            task.delay(3, function()
                local okFresh, fresh = pcall(game.HttpGet, game, refreshUrl)
                if okFresh and type(fresh) == "string" and #fresh > 32 and fresh ~= prevSrc then
                    local fn = loadstring(fresh)
                    if type(fn) == "function" then
                        safeWriteCacheFile(refreshPath, fresh)
                    end
                end
            end)
        end
    end

    if not hubFetchState.Done then
        loader:SetProgress(hasUi and 48 or 15, "Downloading DomiHub...", false)
        while not hubFetchState.Done and not cancelled() do
            task.wait(0.02)
        end
    end
    if cancelled() then return loader, false end
    if not hubFetchState.Ok then
        loader:Fail("DomiHub download failed: " .. tostring(hubFetchState.Source))
        return loader, false
    end
    local hubChunk, okHub = compileSource(
        hubFetchState.Source,
        "DomiHub",
        hasUi and 64 or 30,
        "Starting DomiHub..."
    )
    if not okHub or cancelled() then return loader, false end

    local existingGuis = {}
    for _, container in ipairs(getGuiContainers()) do
        local current = container:FindFirstChild(HUB_GUI_NAME)
        if current then existingGuis[current] = true end
    end

    local okRun, runErr = pcall(hubChunk)
    if not okRun then
        if not cancelled() then loader:Fail(tostring(runErr)) end
        return loader, false
    end

    local function hasFreshHubGui()
        for _, container in ipairs(getGuiContainers()) do
            local current = container:FindFirstChild(HUB_GUI_NAME)
            if current and not existingGuis[current] then
                return true
            end
        end
        return false
    end

    if loader.TimedOut and not loader.Destroyed then
        if hasFreshHubGui() then
            loader:Finish("Ready")
            return loader, true
        end
        task.spawn(function()
            local lateUntil = os.clock() + 60
            while loader.TimedOut and not loader.Finished and not loader.Destroyed and os.clock() < lateUntil do
                if hasFreshHubGui() then
                    loader:Finish("Ready")
                    return
                end
                task.wait(0.25)
            end
        end)
        return loader, true
    end
    if cancelled() then return loader, false end

    if not loader.Finished and not loader.Failed and not loader.Destroyed then
        if not loader.HubReported and hasFreshHubGui() then
            loader:Finish("Ready")
        else
            task.spawn(function()
                while not loader.Finished and not loader.Failed and not loader.Destroyed and os.clock() < timeoutDeadline do
                    if not loader.HubReported and hasFreshHubGui() then
                        loader:Finish("Ready")
                        return
                    end
                    task.wait(0.08)
                end
                if not loader.Finished and not loader.Failed and not loader.Destroyed then
                    loader:Fail("Timed out waiting for DomiHub", true)
                end
                local lateUntil = os.clock() + 60
                while loader.TimedOut and not loader.Finished and not loader.Destroyed and os.clock() < lateUntil do
                    if hasFreshHubGui() then
                        loader:Finish("Ready")
                        return
                    end
                    task.wait(0.25)
                end
            end)
        end
    end

    return loader, true
end

return DomiLoader.Run(HUB_URL, { UiUrl = UI_URL })
