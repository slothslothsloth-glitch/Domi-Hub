local HUB_URL = "https://cdn.luaprotect.dev/u/abe42b/feOKsZf_l-jrzOIr"
local UI_URL = "https://cdn.luaprotect.dev/u/abe42b/cUGo8D1ZhvVhAZfZ"

local DomiLoader = {}

local GUI_NAME = "DomiHubLoader"
local HUB_GUI_NAME = "DomiHubFarm"
local TASK_GUI_NAME = "DomiHubFarmTaskPill"
local CARD_W, CARD_H, CARD_ERR_H = 324, 68, 108
local PILL_Y = 10
local LOGO_PATH = "DomiHubPlanetLogo.png"
local LOGO_DATA = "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"
local BASE64_CHARS = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

local WAIT_HINTS = {
    { 0, "Please wait, this may take a moment..." },
    { 6, "Still loading, hang tight..." },
    { 14, "Almost there, thanks for waiting..." },
}

local rgb = Color3.fromRGB
local WHITE = rgb(255, 255, 255)
local BLACK = rgb(0, 0, 0)
local COLORS = {
    SurfaceTop = rgb(24, 28, 46),
    SurfaceBottom = rgb(15, 18, 30),
    TopSheen = rgb(116, 122, 244),
    Control = rgb(14, 17, 30),
    BorderTop = rgb(156, 140, 255),
    BorderMid = rgb(99, 102, 241),
    Border = rgb(126, 114, 246),
    LogoViolet = rgb(156, 94, 255),
    LogoBlue = rgb(99, 102, 241),
    LogoLilac = rgb(190, 201, 255),
    ShimmerGlow = rgb(236, 240, 255),
    Accent = rgb(186, 196, 255),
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

local function safeDeleteFile(path)
    if type(delfile) ~= "function" or type(path) ~= "string" or path == "" then return end
    if safeIsFile(path) then
        pcall(delfile, path)
    end
end

local function isEphemeralLoaderUrl(url)
    if type(url) ~= "string" or url == "" then return false end
    return string.lower(url):find("luaprotect%.dev") ~= nil
end

local function isEphemeralLoaderSource(content)
    if type(content) ~= "string" or content == "" then return false end
    return content:find("_LP_CONFIG", 1, true) ~= nil
        or content:find("_LP_RUNNER_CONFIG", 1, true) ~= nil
        or content:find("luaprotect.dev", 1, true) ~= nil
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

local function decodeBase64(encoded)
    local decoded = {}
    for index = 1, #encoded, 4 do
        local first = string.find(BASE64_CHARS, encoded:sub(index, index), 1, true) - 1
        local second = string.find(BASE64_CHARS, encoded:sub(index + 1, index + 1), 1, true) - 1
        local thirdChar = encoded:sub(index + 2, index + 2)
        local fourthChar = encoded:sub(index + 3, index + 3)
        local third = thirdChar == "=" and 0 or string.find(BASE64_CHARS, thirdChar, 1, true) - 1
        local fourth = fourthChar == "=" and 0 or string.find(BASE64_CHARS, fourthChar, 1, true) - 1
        decoded[#decoded + 1] = string.char(first * 4 + math.floor(second / 16))
        if thirdChar ~= "=" then
            decoded[#decoded + 1] = string.char(second % 16 * 16 + math.floor(third / 4))
        end
        if fourthChar ~= "=" then
            decoded[#decoded + 1] = string.char(third % 4 * 64 + fourth)
        end
    end
    return table.concat(decoded)
end

local cachedLogoAsset = nil
local function resolveLogoAsset()
    if cachedLogoAsset ~= nil then
        return cachedLogoAsset or nil
    end
    if type(getcustomasset) ~= "function" then
        cachedLogoAsset = false
        return nil
    end
    if not safeIsFile(LOGO_PATH) then
        if type(writefile) ~= "function" or LOGO_DATA == "" then
            cachedLogoAsset = false
            return nil
        end
        local okWrite = pcall(writefile, LOGO_PATH, decodeBase64(LOGO_DATA))
        if not okWrite then
            cachedLogoAsset = false
            return nil
        end
    end
    local okAsset, asset = pcall(getcustomasset, LOGO_PATH)
    if okAsset and type(asset) == "string" and asset ~= "" then
        cachedLogoAsset = asset
        return asset
    end
    cachedLogoAsset = false
    return nil
end

local function resolveTaskTarget(target)
    if type(target) == "table" then
        if target.TaskPill then
            return target.TaskGui, target.TaskPill, target.TaskDot, target.TaskLabel
        end
        if target.Size and target.Position then
            local pGui = target.Parent
            return pGui, target, target:FindFirstChild("TaskDot"), target:FindFirstChild("Task")
        end
    end
    for _, container in ipairs(getGuiContainers()) do
        local tGui = container:FindFirstChild(TASK_GUI_NAME)
        local tPill = tGui and tGui:FindFirstChild("TaskPill")
        if tPill then
            return tGui, tPill, tPill:FindFirstChild("TaskDot"), tPill:FindFirstChild("Task")
        end
    end
    return nil, nil, nil, nil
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

    local pillWidth = CARD_W
    local okWs, ws = pcall(game.GetService, game, "Workspace")
    local cam = okWs and ws and ws.CurrentCamera
    if cam and cam.ViewportSize and cam.ViewportSize.X > 120 then
        pillWidth = math.min(CARD_W, math.max(240, math.floor(cam.ViewportSize.X - 24)))
    end

    local card = make("Frame", "LoaderCard", {
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, PILL_Y),
        Size = UDim2.fromOffset(pillWidth, CARD_H),
        BackgroundColor3 = WHITE,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }, gui)
    local cardCorner = round(card, UDim.new(0, CARD_H / 2))
    local ambientShadow = addShadow(card, "LoaderAmbientShadow", COLORS.LogoBlue, 24, 2, -2)
    local contactShadow = addShadow(card, "LoaderContactShadow", BLACK, 10, 3, -1)
    make("UIGradient", "SurfaceGradient", {
        Color = ColorSequence.new(COLORS.SurfaceTop, COLORS.SurfaceBottom),
        Rotation = 90,
    }, card)

    local cardStroke = make("UIStroke", "Border", {
        Color = WHITE,
        Thickness = 1.6,
        Transparency = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, card)
    local strokeGradient = make("UIGradient", "BorderGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, COLORS.BorderTop),
            ColorSequenceKeypoint.new(0.45, COLORS.BorderMid),
            ColorSequenceKeypoint.new(1, COLORS.Border),
        }),
        Rotation = 15,
    }, cardStroke)

    local topSheen = make("Frame", "TopSheen", {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = COLORS.TopSheen,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 1,
    }, card)
    local sheenCorner = round(topSheen, UDim.new(0, CARD_H / 2))
    make("UIGradient", "SheenFade", {
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.90),
            NumberSequenceKeypoint.new(0.45, 0.98),
            NumberSequenceKeypoint.new(1, 1),
        }),
    }, topSheen)

    local cardScale = make("UIScale", "CardScale", { Scale = 0.92 }, card)

    local logoAsset = resolveLogoAsset()
    local logoImage, logoFallback, logoFallbackStroke
    local logoHolder = make("Frame", "LogoHolder", {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 14, 0.5, 0),
        Size = UDim2.fromOffset(36, 36),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 2,
    }, card)
    if logoAsset then
        logoImage = make("ImageLabel", "LogoIcon", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = logoAsset,
            ImageTransparency = 1,
            ScaleType = Enum.ScaleType.Fit,
            ZIndex = 2,
        }, logoHolder)
    else
        logoFallback = make("Frame", "LogoFallback", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(22, 22),
            Rotation = 45,
            BackgroundColor3 = COLORS.LogoBlue,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 2,
        }, logoHolder)
        round(logoFallback, UDim.new(0, 5))
        logoFallbackStroke = make("UIStroke", "LogoStroke", {
            Color = COLORS.LogoLilac,
            Thickness = 1.6,
            Transparency = 1,
        }, logoFallback)
    end

    local titleText = options.Title or "DOMI HUB"
    local header = make("Frame", "Header", {
        Position = UDim2.fromOffset(58, 10),
        Size = UDim2.new(1, -124, 0, 17),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 2,
    }, card)

    local titleLabel = make("TextLabel", "Title", {
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(1, -16, 1, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        Text = titleText,
        TextColor3 = COLORS.TitleText,
        TextSize = 13,
        TextTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, header)

    local dotOffsetX = math.min(130, math.max(54, #titleText * 9 + 6))
    local pulseRing = make("Frame", "PulseRing", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(dotOffsetX, 9),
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
        Position = UDim2.fromOffset(dotOffsetX, 9),
        Size = UDim2.fromOffset(6, 6),
        BackgroundColor3 = COLORS.LogoLilac,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }, header)
    round(statusDot, UDim.new(1, 0))
    local dotGlow = addShadow(statusDot, "DotGlow", COLORS.LogoBlue, 8, 0, -1)

    local metaRow = make("Frame", "MetaRow", {
        Position = UDim2.fromOffset(58, 28),
        Size = UDim2.new(1, -124, 0, 14),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 2,
    }, card)

    local statusLabel = make("TextLabel", "StatusText", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        Text = t(options.InitialStatus or "Initializing..."),
        TextColor3 = COLORS.Quiet,
        TextSize = 11,
        TextTransparency = 1,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, metaRow)

    local percentLabel = make("TextLabel", "PercentText", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -20, 0, 26),
        Size = UDim2.fromOffset(54, 22),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        Text = "0%",
        TextColor3 = COLORS.Accent,
        TextSize = 16,
        TextTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Right,
        ZIndex = 2,
    }, card)

    local track = make("Frame", "ProgressTrack", {
        Position = UDim2.fromOffset(58, 48),
        Size = UDim2.new(1, -78, 0, 6),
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
            ColorSequenceKeypoint.new(0, COLORS.LogoViolet),
            ColorSequenceKeypoint.new(0.32, COLORS.LogoBlue),
            ColorSequenceKeypoint.new(0.50, COLORS.LogoLilac),
            ColorSequenceKeypoint.new(0.58, COLORS.ShimmerGlow),
            ColorSequenceKeypoint.new(0.68, COLORS.LogoLilac),
            ColorSequenceKeypoint.new(1, COLORS.LogoBlue),
        }),
    }, fill)

    local hintLabel = make("TextLabel", "HintText", {
        Position = UDim2.fromOffset(58, 56),
        Size = UDim2.new(1, -78, 0, 10),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        Text = t(WAIT_HINTS[1][2]),
        TextColor3 = COLORS.Hint,
        TextSize = 8,
        TextTransparency = 1,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 2,
    }, card)

    local errDivider = make("Frame", "ErrorDivider", {
        Position = UDim2.fromOffset(14, 70),
        Size = UDim2.new(1, -28, 0, 1),
        BackgroundColor3 = COLORS.Error,
        BackgroundTransparency = 0.82,
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 2,
    }, card)

    local dismissButton = make("TextButton", "DismissButton", {
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -14, 1, -10),
        Size = UDim2.fromOffset(76, 24),
        BackgroundColor3 = rgb(52, 26, 36),
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = Enum.Font.GothamMedium,
        Text = t("Dismiss"),
        TextColor3 = rgb(252, 228, 232),
        TextSize = 11,
        Visible = false,
        ZIndex = 2,
    }, card)
    round(dismissButton, UDim.new(1, 0))
    local dismissStroke = make("UIStroke", "DismissBorder", {
        Color = rgb(176, 88, 100),
        Thickness = 1,
        Transparency = 0.28,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, dismissButton)
    if dismissButton.MouseEnter and dismissButton.MouseLeave then
        dismissButton.MouseEnter:Connect(function()
            tween(dismissButton, 0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {
                BackgroundColor3 = rgb(72, 34, 46),
            })
            tween(dismissStroke, 0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {
                Transparency = 0.1,
            })
        end)
        dismissButton.MouseLeave:Connect(function()
            tween(dismissButton, 0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {
                BackgroundColor3 = rgb(52, 26, 36),
            })
            tween(dismissStroke, 0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {
                Transparency = 0.28,
            })
        end)
    end

    local shellFadeTargets = {
        { card, "BackgroundTransparency", 0.03 },
        { topSheen, "BackgroundTransparency", 0 },
        { cardStroke, "Transparency", 0.12 },
    }
    if ambientShadow then
        shellFadeTargets[#shellFadeTargets + 1] = { ambientShadow, "Transparency", 0.82 }
    end
    if contactShadow then
        shellFadeTargets[#shellFadeTargets + 1] = { contactShadow, "Transparency", 0.66 }
    end

    local contentFadeTargets = {
        { statusDot, "BackgroundTransparency", 0 },
        { titleLabel, "TextTransparency", 0 },
        { percentLabel, "TextTransparency", 0 },
        { statusLabel, "TextTransparency", 0 },
        { track, "BackgroundTransparency", 0 },
        { trackStroke, "Transparency", 0.55 },
        { fill, "BackgroundTransparency", 0 },
    }
    if logoImage then
        contentFadeTargets[#contentFadeTargets + 1] = { logoImage, "ImageTransparency", 0 }
    end
    if logoFallback then
        contentFadeTargets[#contentFadeTargets + 1] = { logoFallback, "BackgroundTransparency", 0.15 }
    end
    if logoFallbackStroke then
        contentFadeTargets[#contentFadeTargets + 1] = { logoFallbackStroke, "Transparency", 0.1 }
    end
    if dotGlow then
        contentFadeTargets[#contentFadeTargets + 1] = { dotGlow, "Transparency", 0.45 }
    end
    if fillGlow then
        contentFadeTargets[#contentFadeTargets + 1] = { fillGlow, "Transparency", 0.52 }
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

    local function fadeList(targets, duration, style, dir, visible)
        for _, entry in ipairs(targets) do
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
    fadeList(shellFadeTargets, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, true)
    fadeList(contentFadeTargets, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, true)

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

    function handle:Finish(statusText, onComplete, taskTarget)
        if self.Destroyed or self.Finished then return false end
        if self.Failed then
            if self.TimedOut then
                self.Finished = true
                self.Failed = false
                self.TimedOut = false
                if onComplete then onComplete(false) end
                self:Destroy()
                return true
            end
            return false
        end
        self.Finished = true
        self.Progress = 100
        local targetGui, targetPill, targetDot, targetLabel = resolveTaskTarget(taskTarget)
        local handlesTaskReveal = targetGui ~= nil and targetPill ~= nil
        if onComplete then onComplete(handlesTaskReveal) end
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
            statusDot.BackgroundColor3 = COLORS.Success
            if dotGlow then dotGlow.Color = COLORS.Success end
            if fillGlow then fillGlow.Color = COLORS.Success end
            pulseRingStroke.Transparency = 1
            fillGradient.Offset = Vector2.new(0, 0)

            task.wait(0.10)
            if self.Destroyed then return end

            if not targetPill then
                targetGui, targetPill, targetDot, targetLabel = resolveTaskTarget(taskTarget)
            end
            local morphW = (targetPill and targetPill.Size and targetPill.Size.X.Offset > 0) and targetPill.Size.X.Offset or 91
            local morphH = (targetPill and targetPill.Size and targetPill.Size.Y.Offset > 0) and targetPill.Size.Y.Offset or 30
            local morphPos = (targetPill and targetPill.Position) or UDim2.new(0.5, 0, 0, PILL_Y)
            local morphRadius = UDim.new(0, morphH / 2)

            fadeList(contentFadeTargets, 0.11, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, false)
            tween(card, 0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, {
                Size = UDim2.fromOffset(morphW, morphH),
                Position = morphPos,
            })
            tween(cardCorner, 0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, {
                CornerRadius = morphRadius,
            })
            tween(sheenCorner, 0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, {
                CornerRadius = morphRadius,
            })

            task.wait(0.24)
            if self.Destroyed then return end

            if targetGui and targetGui.Parent then
                if targetDot then targetDot.BackgroundTransparency = 1 end
                if targetLabel then targetLabel.TextTransparency = 1 end
                targetGui.Enabled = true
                if targetDot then
                    tween(targetDot, 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, { BackgroundTransparency = 0 })
                end
                if targetLabel then
                    tween(targetLabel, 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, { TextTransparency = 0 })
                end
            end

            fadeList(shellFadeTargets, 0.13, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, false)
            task.wait(0.14)
            if targetDot and targetDot.Parent then targetDot.BackgroundTransparency = 0 end
            if targetLabel and targetLabel.Parent then targetLabel.TextTransparency = 0 end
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
        cardStroke.Transparency = 0.38
        topSheen.BackgroundColor3 = COLORS.Error
        track.Visible = false
        hintLabel.Visible = false
        errDivider.Visible = true

        logoHolder.AnchorPoint = Vector2.new(0, 0)
        tween(logoHolder, 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {
            Position = UDim2.fromOffset(14, 14),
            Size = UDim2.fromOffset(32, 32),
        })
        header.Position = UDim2.fromOffset(54, 13)
        header.Size = UDim2.new(1, -112, 0, 18)

        percentLabel.AnchorPoint = Vector2.new(1, 0)
        percentLabel.Position = UDim2.new(1, -14, 0, 12)
        percentLabel.Size = UDim2.fromOffset(42, 18)
        percentLabel.BackgroundColor3 = rgb(58, 26, 36)
        percentLabel.BackgroundTransparency = 0.15
        percentLabel.Text = "ERR"
        percentLabel.TextColor3 = rgb(244, 142, 134)
        percentLabel.TextSize = 10
        percentLabel.TextXAlignment = Enum.TextXAlignment.Center
        round(percentLabel, UDim.new(1, 0))
        make("UIStroke", "ErrBadgeBorder", {
            Color = COLORS.Error,
            Thickness = 1,
            Transparency = 0.45,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }, percentLabel)

        local rawMessage = tostring(message or "Failed to load DomiHub")
        if warn then warn("[DomiLoader] " .. rawMessage) end
        local clean = t(rawMessage):gsub("[\r\n]+", " ")
        statusLabel.Parent = card
        statusLabel.Position = UDim2.fromOffset(54, 34)
        statusLabel.Size = UDim2.new(1, -68, 0, 32)
        statusLabel.TextColor3 = rgb(216, 198, 206)
        statusLabel.TextSize = 11
        statusLabel.TextTransparency = 0
        statusLabel.TextWrapped = true
        statusLabel.TextTruncate = Enum.TextTruncate.AtEnd
        statusLabel.TextYAlignment = Enum.TextYAlignment.Top
        statusLabel.Text = utf8Truncate(clean, 140)

        dismissButton.Text = t("Dismiss")
        dismissButton.Visible = true
        tween(card, 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {
            Size = UDim2.fromOffset(pillWidth, CARD_ERR_H),
        })
        tween(cardCorner, 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {
            CornerRadius = UDim.new(0, 18),
        })
        tween(sheenCorner, 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {
            CornerRadius = UDim.new(0, 18),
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
    if options.Force ~= true then
        local activeLoader = env.__DOMI_LOADER__
        if type(activeLoader) == "table" and not activeLoader.Destroyed and not activeLoader.Finished and not activeLoader.Failed then
            return activeLoader, true
        end
        for _, container in ipairs(getGuiContainers()) do
            local existingGui = container:FindFirstChild(HUB_GUI_NAME)
            local existingPanel = existingGui and existingGui:FindFirstChild("Panel")
            if existingPanel then
                existingGui.Enabled = true
                if not existingPanel.Visible then
                    existingPanel.Visible = true
                    local outline = existingGui:FindFirstChild("PanelOutline")
                    if outline then outline.Visible = true end
                    local bubble = existingGui:FindFirstChild("Bubble")
                    if bubble then bubble.Visible = false end
                end
                return nil, true
            end
        end
    end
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
            local okFetch, source
            for attempt = 1, 3 do
                if cancelled() then break end
                okFetch, source = pcall(game.HttpGet, game, url)
                if okFetch and type(source) == "string" and source ~= "" then
                    break
                end
                if attempt < 3 and not cancelled() and type(task) == "table" and type(task.wait) == "function" then
                    task.wait(0.6 * attempt)
                end
            end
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
    local canCacheUi = hasUi and not isEphemeralLoaderUrl(resolvedUiUrl)
    if hasUi and not canCacheUi then
        safeDeleteFile(uiCachePath)
    end
    local hasCachedFile = canCacheUi and safeIsFile(uiCachePath) or false

    local uiFetchState, hubFetchState
    if hasUi then
        env.__DOMI_UI_LIB__ = nil
        if not hasCachedFile then
            loader:SetProgress(12, "Downloading DomiUI...", false)
            uiFetchState = spawnFetch(resolvedUiUrl)
            hubFetchState = spawnFetch(resolvedUrl)
        else
            loader:SetProgress(28, "Loading DomiUI...", false)
            hubFetchState = spawnFetch(resolvedUrl)
        end
    else
        loader:SetProgress(15, "Downloading DomiHub...", false)
        hubFetchState = spawnFetch(resolvedUrl)
    end

    local uiCachedChunk, uiCachedSource
    if hasCachedFile then
        local cached = safeReadFile(uiCachePath)
        if cached and isEphemeralLoaderSource(cached) then
            safeDeleteFile(uiCachePath)
            cached = nil
        end
        if cached and #cached > 32 then
            local fn = loadstring(cached)
            if type(fn) == "function" then
                uiCachedChunk = fn
                uiCachedSource = cached
            end
        end
        if not uiCachedChunk then
            loader:SetProgress(12, "Downloading DomiUI...", false)
            uiFetchState = spawnFetch(resolvedUiUrl)
        end
    end

    if hasUi then
        local function runUiChunk(chunk)
            local okRun, uiLib = pcall(chunk)
            if cancelled() then return nil, false end
            if not okRun then return nil, false, uiLib end
            if not isValidUiLib(uiLib) then
                local deadline = os.clock() + 15
                uiLib = env.__DOMI_UI_LIB__
                while not cancelled() and not isValidUiLib(uiLib) and os.clock() < deadline do
                    task.wait(0.05)
                    uiLib = env.__DOMI_UI_LIB__
                end
            end
            if cancelled() then return nil, false end
            if not isValidUiLib(uiLib) then
                return nil, false, "DomiUI did not export a valid module table"
            end
            return uiLib, true
        end

        local uiLib, okUi, uiErr
        if uiCachedChunk then
            uiLib, okUi, uiErr = runUiChunk(uiCachedChunk)
            if cancelled() then return loader, false end
            if not okUi then
                uiCachedChunk, uiCachedSource = nil, nil
                env.__DOMI_UI_LIB__ = nil
                loader:SetProgress(12, "Downloading DomiUI...", false)
                uiFetchState = spawnFetch(resolvedUiUrl)
            end
        end

        if not okUi then
            while not uiFetchState.Done and not cancelled() do
                task.wait(0.02)
            end
            if cancelled() then return loader, false end
            if not uiFetchState.Ok then
                loader:Fail("DomiUI download failed: " .. tostring(uiFetchState.Source))
                return loader, false
            end
            local uiChunk, okCompile = compileSource(uiFetchState.Source, "DomiUI", 28, "Loading DomiUI...")
            if not okCompile or cancelled() then return loader, false end
            uiLib, okUi, uiErr = runUiChunk(uiChunk)
            if cancelled() then return loader, false end
            if not okUi then
                loader:Fail("DomiUI failed: " .. tostring(uiErr))
                return loader, false
            end
        end

        env.__DOMI_UI_LIB__ = uiLib

        if canCacheUi and uiFetchState and uiFetchState.Ok and not isEphemeralLoaderSource(uiFetchState.Source) then
            safeWriteCacheFile(uiCachePath, uiFetchState.Source)
        elseif canCacheUi and uiCachedSource and type(task) == "table" and type(task.delay) == "function" then
            local refreshUrl, refreshPath, prevSrc = resolvedUiUrl, uiCachePath, uiCachedSource
            task.delay(3, function()
                local okFresh, fresh = pcall(game.HttpGet, game, refreshUrl)
                if okFresh and type(fresh) == "string" and #fresh > 32 and fresh ~= prevSrc and not isEphemeralLoaderSource(fresh) then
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
