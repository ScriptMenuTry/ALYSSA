-- ============================================================================
--  YinUI  |  built-in UI library for Yin Hub (replaces the external Fluent lib)
-- ============================================================================
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer

local Lib = { Options = {}, Windows = {}, Localized = {}, Version = "1.0" }
Lib.IconAsset = "rbxassetid://88323059557178"
Lib.T = function(key) return key end

local AccentBinds = {}
local GlassBinds = {}

local Accents = {
    Rose = Color3.fromRGB(226, 61, 74),
}
Lib.AccentNames = { "Rose" }

local Theme = {
    Accent = Accents.Rose,
    Glass = 0.2,
    Text = Color3.fromRGB(248, 240, 241),
    Sub = Color3.fromRGB(197, 170, 173),
    Field = Color3.fromRGB(46, 26, 30),
    Off = Color3.fromRGB(78, 52, 56),
    White = Color3.fromRGB(255, 255, 255),
}
Lib.Theme = Theme

-- ---------------------------------------------------------------- helpers --
local FAMILY = "rbxasset://fonts/families/GothamSSm.json"
local HasFontFace = pcall(function()
    return Font.new(FAMILY, Enum.FontWeight.Medium)
end)

local function Fnt(obj, weight)
    if HasFontFace then
        local ok = pcall(function()
            obj.FontFace = Font.new(FAMILY, Enum.FontWeight[weight or "Medium"])
        end)
        if ok then
            return
        end
    end
    if weight == "Bold" or weight == "SemiBold" then
        obj.Font = Enum.Font.GothamBold
    elseif weight == "Regular" then
        obj.Font = Enum.Font.Gotham
    else
        obj.Font = Enum.Font.GothamMedium
    end
end

local function New(class, props, parent)
    local o = Instance.new(class)
    if o:IsA("GuiObject") then
        o.BorderSizePixel = 0
    end
    if props then
        for k, v in pairs(props) do
            o[k] = v
        end
    end
    if parent then
        o.Parent = parent
    end
    return o
end

local function Tw(obj, t, props, style)
    local ok, tween = pcall(function()
        return TweenService:Create(
            obj,
            TweenInfo.new(t or 0.18, style or Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            props
        )
    end)
    if ok and tween then
        tween:Play()
        return tween
    end
end

local function Round(o, r)
    return New("UICorner", { CornerRadius = UDim.new(0, r) }, o)
end

local function Stroke(o, tr, color, thickness)
    return New("UIStroke", {
        Color = color or Theme.White,
        Transparency = tr or 0.9,
        Thickness = thickness or 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, o)
end

local function Pad(o, t, r, b, l)
    return New("UIPadding", {
        PaddingTop = UDim.new(0, t),
        PaddingRight = UDim.new(0, r),
        PaddingBottom = UDim.new(0, b),
        PaddingLeft = UDim.new(0, l),
    }, o)
end

local function List(o, pad)
    return New("UIListLayout", {
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, pad or 0),
    }, o)
end

local function Label(parent, text, size, weight, color, props)
    local l = New("TextLabel", {
        BackgroundTransparency = 1,
        Text = text or "",
        TextSize = size or 13,
        TextColor3 = color or Theme.Text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        RichText = false,
    })
    if props then
        for k, v in pairs(props) do
            l[k] = v
        end
    end
    Fnt(l, weight)
    l.Parent = parent
    return l
end

local function Fire(fn, ...)
    if type(fn) ~= "function" then
        return
    end
    local ok, err = pcall(fn, ...)
    if not ok then
        warn("[YinUI] callback error: " .. tostring(err))
    end
end

local function BindAccent(fn)
    AccentBinds[#AccentBinds + 1] = fn
    pcall(fn, Theme.Accent)
end

local function BindGlass(obj, offset)
    GlassBinds[#GlassBinds + 1] = { obj = obj, offset = offset }
    obj.BackgroundTransparency = math.clamp(Theme.Glass + offset, 0, 1)
end

function Lib:SetAccent(name)
    local color = Accents[name]
    if not color then
        return
    end
    Theme.Accent = color
    for _, fn in ipairs(AccentBinds) do
        pcall(fn, color)
    end
end

function Lib:SetScale(v)
    self.Scale = math.clamp(tonumber(v) or 1, 0.5, 1.3)
    for _, w in ipairs(self.Windows) do
        if w.SetScale then
            w:SetScale(self.Scale)
        end
    end
end

function Lib:SetGlass(value)
    Theme.Glass = math.clamp(tonumber(value) or Theme.Glass, 0, 0.6)
    for _, item in ipairs(GlassBinds) do
        if item.obj and item.obj.Parent then
            Tw(item.obj, 0.12, { BackgroundTransparency = math.clamp(Theme.Glass + item.offset, 0, 1) })
        end
    end
end

-- Registers an element/section so its title is re-translated when language changes
function Lib:Localize(obj, titleKey, descKey)
    self.Localized[#self.Localized + 1] = { obj = obj, title = titleKey, desc = descKey }
end

function Lib:RefreshLocale()
    for _, item in ipairs(self.Localized) do
        pcall(function()
            if item.obj.SetTitle and item.title then
                item.obj:SetTitle(self.T(item.title))
            end
            if item.obj.SetDesc and item.desc then
                item.obj:SetDesc(self.T(item.desc))
            end
        end)
    end
end

-- ------------------------------------------------------------------ icons --
local function MakeIcon(name, parent, size)
    size = size or 18
    local s = size / 18
    local holder = New("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(size, size) }, parent)
    local parts = {}
    local function box(x, y, w, h, rot, filled, radius)
        local f = New("Frame", {
            BackgroundColor3 = Theme.Sub,
            BackgroundTransparency = filled and 0 or 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset((x + w / 2) * s, (y + h / 2) * s),
            Size = UDim2.fromOffset(w * s, h * s),
            Rotation = rot or 0,
        }, holder)
        Round(f, (radius or 0) * s)
        local st
        if not filled then
            st = New("UIStroke", {
                Color = Theme.Sub,
                Thickness = 1.5,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            }, f)
        end
        parts[#parts + 1] = { f = f, st = st }
    end
    if name == "anchor" then
        box(2, 2, 14, 14, 0, false, 99)
        box(6.5, 6.5, 5, 5, 0, true, 99)
    elseif name == "swords" then
        box(8, 1, 2, 16, 45, true, 1)
        box(8, 1, 2, 16, -45, true, 1)
    elseif name == "activity" then
        box(2, 9, 3.5, 7, 0, true, 1.5)
        box(7.25, 2, 3.5, 14, 0, true, 1.5)
        box(13, 6, 3.5, 10, 0, true, 1.5)
    elseif name == "package" then
        box(2, 3, 14, 13, 0, false, 3.5)
        box(2, 7.5, 14, 1.5, 0, true, 0)
    elseif name == "sparkles" then
        box(4, 4, 10, 10, 45, false, 2)
        box(8, 8, 2, 2, 0, true, 99)
    elseif name == "link" then
        box(0.5, 2.5, 11, 7, 0, false, 3.5)
        box(6.5, 8.5, 11, 7, 0, false, 3.5)
    elseif name == "settings" then
        box(2, 3, 14, 1.6, 0, true, 1)
        box(2, 8.2, 14, 1.6, 0, true, 1)
        box(2, 13.4, 14, 1.6, 0, true, 1)
        box(3, 1.5, 4.6, 4.6, 0, true, 99)
        box(10.5, 6.7, 4.6, 4.6, 0, true, 99)
        box(5.5, 11.9, 4.6, 4.6, 0, true, 99)
    elseif name == "megaphone" then
        box(1.5, 2.5, 15, 10, 0, false, 3.5)
        box(4.5, 11, 3.5, 3.5, 45, true, 0)
    elseif name == "globe" then
        box(2, 2, 14, 14, 0, false, 99)
        box(6, 2, 6, 14, 0, false, 99)
        box(2, 8.25, 14, 1.5, 0, true, 0)
    else
        box(6, 6, 6, 6, 0, true, 99)
    end
    local icon = { Holder = holder }
    function icon:SetColor(c, t)
        for _, p in ipairs(parts) do
            if p.st then
                Tw(p.st, t or 0.15, { Color = c })
            else
                Tw(p.f, t or 0.15, { BackgroundColor3 = c })
            end
        end
    end
    return icon
end

-- -------------------------------------------------------------- hover util --
local function HoverFx(target, obj, normal, hover)
    target.MouseEnter:Connect(function()
        Tw(obj, 0.15, hover)
    end)
    target.MouseLeave:Connect(function()
        Tw(obj, 0.2, normal)
    end)
end

local function MakeDraggable(handle, root, window)
    handle.Active = true
    local dragging, dragInput, dragStart, startPos = false, nil, nil, nil
    handle.InputBegan:Connect(function(input)
        if window.Maximized then
            return
        end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragInput = input
            dragStart = input.Position
            startPos = root.Position
            local endConn
            endConn = input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    if dragInput == input then
                        dragging = false
                        dragInput = nil
                    end
                    endConn:Disconnect()
                end
            end)
        end
    end)
    window.Conns[#window.Conns + 1] = UserInputService.InputChanged:Connect(function(input)
        if not dragging or input ~= dragInput then
            return
        end
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            local d = input.Position - dragStart
            local cam = workspace.CurrentCamera
            local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
            local nx = startPos.X.Offset + d.X
            local ny = startPos.Y.Offset + d.Y
            local w = root.AbsoluteSize.X
            -- clamp bounds must account for the position's scale component
            -- (root is centered with scale 0.5, not anchored at scale 0),
            -- otherwise the window can end up dragged with its header
            -- (the only drag handle) stuck off-screen and ungrabbable.
            local baseX = startPos.X.Scale * vp.X
            local baseY = startPos.Y.Scale * vp.Y
            nx = math.clamp(nx, 80 - w - baseX, vp.X - 80 - baseX)
            ny = math.clamp(ny, -baseY, vp.Y - 48 - baseY)
            root.Position = UDim2.new(startPos.X.Scale, nx, startPos.Y.Scale, ny)
        end
    end)
end

-- =============================================================== WINDOW ====
local Elements = {}

function Lib:CreateWindow(cfg)
    cfg = cfg or {}
    local Window = {
        Tabs = {},
        Minimized = false,
        Maximized = false,
        Title = cfg.Title or "Yin Hub",
        MinimizeKey = cfg.MinimizeKey or Enum.KeyCode.G,
        CurrentTab = nil,
        Conns = {},
        ScaleValue = Lib.Scale or 1,
    }
    self.ActiveWindow = Window
    self.Windows[#self.Windows + 1] = Window

    -- clean previous instances
    pcall(function()
        local spots = {}
        if gethui then
            local ok, h = pcall(gethui)
            if ok and h then
                spots[#spots + 1] = h
            end
        end
        pcall(function()
            spots[#spots + 1] = game:GetService("CoreGui")
        end)
        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        if pg then
            spots[#spots + 1] = pg
        end
        for _, spot in ipairs(spots) do
            local old = spot:FindFirstChild("YinHub_UI")
            if old then
                old:Destroy()
            end
        end
    end)

    local gui = New("ScreenGui", {
        Name = "YinHub_UI",
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        DisplayOrder = 100,
        IgnoreGuiInset = true,
    })
    pcall(function()
        if syn and syn.protect_gui then
            syn.protect_gui(gui)
        end
    end)
    local parented = pcall(function()
        gui.Parent = (gethui and gethui()) or game:GetService("CoreGui")
    end)
    if not parented or not gui.Parent then
        gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    end
    Window.Gui = gui
    gui.Destroying:Connect(function()
        for _, c in ipairs(Window.Conns) do
            pcall(function()
                c:Disconnect()
            end)
        end
    end)

    -- root (glass panel) ---------------------------------------------------
    local size = cfg.Size or UDim2.fromOffset(820, 540)
    local root = New("Frame", {
        Name = "Root",
        BackgroundColor3 = Theme.White,
        Size = size,
        Position = UDim2.new(0.5, -math.floor(size.X.Offset / 2), 0.5, -math.floor(size.Y.Offset / 2)),
        ClipsDescendants = true,
    }, gui)
    BindGlass(root, 0)
    Round(root, 18)
    New("UIGradient", {
        Rotation = 125,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(0.45, Color3.fromRGB(240, 205, 208)),
            ColorSequenceKeypoint.new(0.75, Color3.fromRGB(214, 90, 98)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(176, 36, 46)),
        }),
    }, root)
    -- soft diagonal "wave" bands behind the content, echoing the reference art
    local waveLayer = New("Frame", {
        Name = "Waves",
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Size = UDim2.fromScale(1, 1),
        ZIndex = 0,
    }, root)
    -- long, thin diagonal ribbons with a crisp highlighted edge, layered and
    -- overlapping at different angles/depths to read as flowing waves rather
    -- than soft blobs (matching the reference art's folded-ribbon look)
    local waveSpecs = {
        { w = 2.6, h = 0.34, x = -0.35, y = -0.3, rot = -22, tr = 0.58, edge = 0.72 },
        { w = 2.8, h = 0.28, x = 0.1, y = -0.05, rot = 16, tr = 0.5, edge = 0.6 },
        { w = 2.4, h = 0.3, x = -0.1, y = 0.22, rot = -14, tr = 0.62, edge = 0.72 },
        { w = 2.7, h = 0.26, x = 0.3, y = 0.42, rot = 20, tr = 0.55, edge = 0.65 },
        { w = 2.5, h = 0.32, x = 0.0, y = 0.68, rot = -18, tr = 0.6, edge = 0.72 },
        { w = 2.6, h = 0.24, x = 0.25, y = 0.92, rot = 24, tr = 0.64, edge = 0.76 },
    }
    for i, s in ipairs(waveSpecs) do
        local wave = New("Frame", {
            BackgroundColor3 = Theme.White,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(s.x, s.y),
            Size = UDim2.fromScale(s.w, s.h),
            Rotation = s.rot,
            ZIndex = i,
        }, waveLayer)
        Round(wave, 9999)
        New("UIGradient", {
            Rotation = 100,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                ColorSequenceKeypoint.new(0.5, Color3.fromRGB(240, 165, 170)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(196, 42, 52)),
            }),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, s.tr),
                NumberSequenceKeypoint.new(0.5, math.max(s.tr - 0.16, 0)),
                NumberSequenceKeypoint.new(1, s.tr),
            }),
        }, wave)
        -- thin crisp highlight along the ribbon's edge, like the reference art
        local edge = New("UIStroke", {
            Color = Theme.White,
            Thickness = 1.4,
            Transparency = s.edge,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }, wave)
        New("UIGradient", {
            Rotation = 100,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.5, 0.45),
                NumberSequenceKeypoint.new(1, 0),
            }),
        }, edge)
    end
    local rootStroke = Stroke(root, 0.8)
    New("UIGradient", {
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(1, 0.7),
        }),
    }, rootStroke)
    local scale = New("UIScale", { Scale = 0.94 * Window.ScaleValue }, root)
    Tw(scale, 0.3, { Scale = Window.ScaleValue }, Enum.EasingStyle.Quint)
    function Window:SetScale(v)
        self.ScaleValue = math.clamp(tonumber(v) or 1, 0.5, 1.3)
        Tw(scale, 0.18, { Scale = self.ScaleValue }, Enum.EasingStyle.Quint)
    end
    Window.Root = root

    -- sidebar ----------------------------------------------------------------
    local sidebar = New("Frame", {
        Name = "Sidebar",
        BackgroundColor3 = Color3.fromRGB(24, 12, 14),
        BackgroundTransparency = 0.4,
        Size = UDim2.new(0, 208, 1, 0),
    }, root)
    New("Frame", {
        BackgroundColor3 = Theme.White,
        BackgroundTransparency = 0.93,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 0, 0, 0),
        Size = UDim2.new(0, 1, 1, 0),
    }, sidebar)

    local sideHead = New("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 96),
    }, sidebar)

    -- traffic-light buttons
    local dots = {
        { Color3.fromRGB(255, 95, 87), "close" },
        { Color3.fromRGB(254, 188, 46), "min" },
        { Color3.fromRGB(40, 200, 64), "max" },
    }
    local dotButtons = {}
    for i, d in ipairs(dots) do
        local b = New("TextButton", {
            Text = "",
            AutoButtonColor = false,
            BackgroundColor3 = d[1],
            Size = UDim2.fromOffset(11, 11),
            Position = UDim2.fromOffset(14 + (i - 1) * 17, 16),
        }, sideHead)
        Round(b, 6)
        b.MouseEnter:Connect(function()
            Tw(b, 0.12, { Size = UDim2.fromOffset(13, 13), Position = UDim2.fromOffset(13 + (i - 1) * 17, 15) })
        end)
        b.MouseLeave:Connect(function()
            Tw(b, 0.15, { Size = UDim2.fromOffset(11, 11), Position = UDim2.fromOffset(14 + (i - 1) * 17, 16) })
        end)
        dotButtons[d[2]] = b
    end

    -- logo + title block
    local logo = New("ImageLabel", {
        BackgroundColor3 = Theme.Field,
        BackgroundTransparency = 0.2,
        Image = cfg.Icon or Lib.IconAsset,
        ScaleType = Enum.ScaleType.Fit,
        Position = UDim2.fromOffset(16, 42),
        Size = UDim2.fromOffset(36, 36),
    }, sideHead)
    Round(logo, 10)
    Stroke(logo, 0.85)
    local titleBlock = New("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(62, 42),
        Size = UDim2.new(1, -108, 0, 36),
    }, sideHead)
    Label(titleBlock, Window.Title, 16, "Bold", Theme.Text, {
        Size = UDim2.new(1, 0, 0, 20),
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    Label(titleBlock, cfg.SubTitle or "", 11, "Medium", Theme.Sub, {
        Position = UDim2.fromOffset(0, 20),
        Size = UDim2.new(1, 0, 0, 14),
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    local globeBtn = New("TextButton", {
        Text = "",
        AutoButtonColor = false,
        BackgroundColor3 = Theme.White,
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -12, 0, 48),
        Size = UDim2.fromOffset(26, 26),
    }, sideHead)
    Round(globeBtn, 8)
    local globeIcon = MakeIcon("globe", globeBtn, 16)
    globeIcon.Holder.Position = UDim2.fromOffset(5, 5)
    globeBtn.MouseEnter:Connect(function()
        Tw(globeBtn, 0.15, { BackgroundTransparency = 0.88 })
        globeIcon:SetColor(Theme.Text)
    end)
    globeBtn.MouseLeave:Connect(function()
        Tw(globeBtn, 0.2, { BackgroundTransparency = 1 })
        globeIcon:SetColor(Theme.Sub)
    end)
    globeBtn.MouseButton1Click:Connect(function()
        Fire(Window.GlobeCallback)
    end)
    function Window:SetGlobeCallback(fn)
        self.GlobeCallback = fn
    end

    -- nav list
    local navList = New("ScrollingFrame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(10, 100),
        Size = UDim2.new(1, -20, 1, -172),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 0,
        ScrollingDirection = Enum.ScrollingDirection.Y,
    }, sidebar)
    List(navList, 4)

    -- user card
    local userCard = New("Frame", {
        BackgroundColor3 = Theme.White,
        BackgroundTransparency = 0.95,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 10, 1, -10),
        Size = UDim2.new(1, -20, 0, 52),
    }, sidebar)
    Round(userCard, 13)
    Stroke(userCard, 0.92)
    local avatar = New("ImageLabel", {
        BackgroundColor3 = Theme.Field,
        Position = UDim2.fromOffset(8, 10),
        Size = UDim2.fromOffset(32, 32),
        Image = "",
    }, userCard)
    Round(avatar, 16)
    task.spawn(function()
        pcall(function()
            local img = Players:GetUserThumbnailAsync(
                LocalPlayer.UserId,
                Enum.ThumbnailType.HeadShot,
                Enum.ThumbnailSize.Size48x48
            )
            avatar.Image = img
        end)
    end)
    local userText = New("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(48, 0),
        Size = UDim2.new(1, -54, 1, 0),
    }, userCard)
    Label(userText, LocalPlayer.DisplayName, 12.5, "SemiBold", Theme.Text, {
        Position = UDim2.fromOffset(0, 9),
        Size = UDim2.new(1, 0, 0, 16),
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    Label(userText, "@" .. LocalPlayer.Name, 11, "Medium", Theme.Sub, {
        Position = UDim2.fromOffset(0, 26),
        Size = UDim2.new(1, 0, 0, 14),
        TextTruncate = Enum.TextTruncate.AtEnd,
    })

    -- content area -----------------------------------------------------------
    local content = New("Frame", {
        Name = "Content",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(208, 0),
        Size = UDim2.new(1, -208, 1, 0),
        ClipsDescendants = true,
    }, root)
    local header = New("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 58),
    }, content)
    local headerTitle = Label(header, "", 17, "Bold", Theme.Text, {
        Position = UDim2.fromOffset(24, 0),
        Size = UDim2.new(1, -48, 1, 0),
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    New("Frame", {
        BackgroundColor3 = Theme.White,
        BackgroundTransparency = 0.93,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 0, 1, 0),
        Size = UDim2.new(1, 0, 0, 1),
    }, header)
    local pages = New("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 58),
        Size = UDim2.new(1, 0, 1, -58),
        ClipsDescendants = true,
    }, content)

    MakeDraggable(header, root, Window)
    MakeDraggable(sideHead, root, Window)

    -- toasts -----------------------------------------------------------------
    local toasts = New("Frame", {
        Name = "Toasts",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -18, 1, -18),
        Size = UDim2.fromOffset(280, 400),
        ZIndex = 60,
    }, gui)
    New("UIListLayout", {
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 8),
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
    }, toasts)
    Window.Toasts = toasts

    -- layout (responsive) --------------------------------------------------------
    local lastCompact, lastTwo = nil, nil
    local function UpdateLayout()
        local w = root.AbsoluteSize.X / math.max(scale.Scale, 0.1)
        if w <= 0 then
            return
        end
        local compact = w < 640
        local sbw = compact and 66 or 208
        sidebar.Size = UDim2.new(0, sbw, 1, 0)
        content.Position = UDim2.fromOffset(sbw, 0)
        content.Size = UDim2.new(1, -sbw, 1, 0)
        titleBlock.Visible = not compact
        globeBtn.Visible = not compact
        userText.Visible = not compact
        logo.Position = compact and UDim2.fromOffset(15, 42) or UDim2.fromOffset(16, 42)
        avatar.Position = compact and UDim2.fromOffset(6, 10) or UDim2.fromOffset(8, 10)
        for _, tab in ipairs(Window.Tabs) do
            tab.Label.Visible = not compact
        end
        local two = (w - sbw) >= 600
        if compact ~= lastCompact or two ~= lastTwo then
            lastCompact, lastTwo = compact, two
            for _, tab in ipairs(Window.Tabs) do
                tab:SetColumns(two)
            end
        end
        Window.TwoColumns = two
    end
    root:GetPropertyChangedSignal("AbsoluteSize"):Connect(UpdateLayout)
    Window.UpdateLayout = UpdateLayout

    -- keep the window fully on-screen (e.g. after a phone rotates, the
    -- keyboard opens/closes, or the window was dragged near an edge)
    local function ClampToScreen()
        if Window.Maximized then
            return
        end
        local cam = workspace.CurrentCamera
        local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
        local pos = root.Position
        local w = root.AbsoluteSize.X
        local baseX = pos.X.Scale * vp.X
        local baseY = pos.Y.Scale * vp.Y
        local nx = math.clamp(pos.X.Offset, 80 - w - baseX, vp.X - 80 - baseX)
        local ny = math.clamp(pos.Y.Offset, -baseY, vp.Y - 48 - baseY)
        if nx ~= pos.X.Offset or ny ~= pos.Y.Offset then
            root.Position = UDim2.new(pos.X.Scale, nx, pos.Y.Scale, ny)
        end
    end
    local cam0 = workspace.CurrentCamera
    if cam0 then
        Window.Conns[#Window.Conns + 1] = cam0:GetPropertyChangedSignal("ViewportSize"):Connect(ClampToScreen)
    end
    Window.ClampToScreen = ClampToScreen
    task.defer(ClampToScreen)

    -- tabs -------------------------------------------------------------------------
    function Window:SelectTab(index)
        local target = self.Tabs[index]
        if not target then
            return
        end
        self.CurrentTab = index
        for i, tab in ipairs(self.Tabs) do
            tab:SetActive(i == index)
        end
        headerTitle.Text = target.Title
        target.Page.Position = UDim2.new(0, 0, 0, 10)
        target.Page.Visible = true
        Tw(target.Page, 0.22, { Position = UDim2.new(0, 0, 0, 0) }, Enum.EasingStyle.Quint)
        task.defer(function()
            task.wait(0.06)
            target:Rebalance()
        end)
    end

    function Window:AddTab(tcfg)
        tcfg = tcfg or {}
        local Tab = {
            Window = Window,
            Title = tcfg.Title or "Tab",
            Index = #Window.Tabs + 1,
            Cards = {},
            Active = false,
            TwoCol = false,
        }
        local btn = New("TextButton", {
            Name = "Nav",
            Text = "",
            AutoButtonColor = false,
            BackgroundColor3 = Theme.White,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 40),
            LayoutOrder = Tab.Index,
            Visible = not tcfg.Hidden,
        }, navList)
        Round(btn, 11)
        local indicator = New("Frame", {
            BackgroundColor3 = Theme.Accent,
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 0, 0.5, -9),
            Size = UDim2.fromOffset(3, 18),
        }, btn)
        Round(indicator, 2)
        local icon = MakeIcon(tcfg.Icon, btn, 18)
        icon.Holder.Position = UDim2.new(0, 14, 0.5, -9)
        local lbl = Label(btn, Tab.Title, 13, "Medium", Theme.Sub, {
            Position = UDim2.fromOffset(44, 0),
            Size = UDim2.new(1, -52, 1, 0),
            TextTruncate = Enum.TextTruncate.AtEnd,
        })
        Tab.Frame = btn
        Tab.Label = lbl

        function Tab:SetActive(on)
            self.Active = on
            if on then
                Tw(btn, 0.18, { BackgroundColor3 = Theme.Accent, BackgroundTransparency = 0.86 })
                Tw(indicator, 0.18, { BackgroundTransparency = 0 })
                lbl.TextColor3 = Theme.Text
                icon:SetColor(Theme.Accent)
            else
                Tw(btn, 0.18, { BackgroundColor3 = Theme.White, BackgroundTransparency = 1 })
                Tw(indicator, 0.18, { BackgroundTransparency = 1 })
                lbl.TextColor3 = Theme.Sub
                icon:SetColor(Theme.Sub)
                self.Page.Visible = false
            end
        end
        function Tab:SetTitle(text)
            self.Title = text
            lbl.Text = text
            if Window.CurrentTab == self.Index then
                headerTitle.Text = text
            end
        end
        btn.MouseEnter:Connect(function()
            if not Tab.Active then
                Tw(btn, 0.15, { BackgroundColor3 = Theme.White, BackgroundTransparency = 0.94 })
                lbl.TextColor3 = Theme.Text
            end
        end)
        btn.MouseLeave:Connect(function()
            if not Tab.Active then
                Tw(btn, 0.2, { BackgroundColor3 = Theme.White, BackgroundTransparency = 1 })
                lbl.TextColor3 = Theme.Sub
            end
        end)
        btn.MouseButton1Click:Connect(function()
            Window:SelectTab(Tab.Index)
        end)
        BindAccent(function()
            if Tab.Active then
                btn.BackgroundColor3 = Theme.Accent
                indicator.BackgroundColor3 = Theme.Accent
                icon:SetColor(Theme.Accent)
            end
        end)

        -- page with two columns
        local page = New("ScrollingFrame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            CanvasSize = UDim2.new(),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = Theme.Sub,
            ScrollBarImageTransparency = 0.5,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            Visible = false,
        }, pages)
        local wrap = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        }, page)
        Pad(wrap, 18, 20, 22, 20)
        local colHolder = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        }, wrap)
        Tab.Left = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        }, colHolder)
        List(Tab.Left, 12)
        Tab.Right = New("Frame", {
            BackgroundTransparency = 1,
            Position = UDim2.new(0.5, 6, 0, 0),
            Size = UDim2.new(0.5, -6, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Visible = false,
        }, colHolder)
        List(Tab.Right, 12)
        Tab.Page = page

        function Tab:SetColumns(two)
            self.TwoCol = two
            if two then
                self.Left.Size = UDim2.new(0.5, -6, 0, 0)
                self.Right.Visible = true
            else
                self.Left.Size = UDim2.new(1, 0, 0, 0)
                self.Right.Visible = false
            end
            self:Rebalance()
        end

        function Tab:Rebalance()
            local heights = { 0, 0 }
            for i, card in ipairs(self.Cards) do
                local frame = card.Frame
                local h = frame.AbsoluteSize.Y
                if h <= 1 then
                    h = 70 + #card.Body:GetChildren() * 40
                end
                local col = 1
                if self.TwoCol and heights[2] < heights[1] then
                    col = 2
                end
                heights[col] = heights[col] + h + 12
                frame.LayoutOrder = i
                frame.Parent = (col == 1) and self.Left or self.Right
            end
        end

        function Tab:AddSection(title, implicit)
            if not implicit then
                self.Implicit = nil
            end
            local idx = #self.Cards + 1
            local parent = (self.TwoCol and idx % 2 == 0) and self.Right or self.Left
            local card = New("Frame", {
                BackgroundColor3 = Color3.fromRGB(34, 18, 21),
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = idx,
            }, parent)
            BindGlass(card, 0.22)
            Round(card, 14)
            Stroke(card, 0.92)
            Pad(card, 12, 12, 12, 12)
            List(card, 4)
            local Section = {
                Window = Window,
                Tab = self,
                Frame = card,
            }
            local titleLabel
            if title ~= nil then
                titleLabel = Label(card, title, 12, "SemiBold", Theme.Sub, {
                    Size = UDim2.new(1, 0, 0, 22),
                    LayoutOrder = 0,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                })
            end
            local body = New("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = 1,
            }, card)
            List(body, 4)
            Section.Body = body
            Section.Container = body
            Section.TitleLabel = titleLabel
            function Section:SetTitle(text)
                if titleLabel then
                    titleLabel.Text = text
                end
            end
            function Section:_Body()
                return body
            end
            for name, fn in pairs(Elements) do
                Section[name] = fn
            end
            self.Cards[idx] = { Frame = card, Body = body }
            return Section
        end

        function Tab:_Body()
            if not self.Implicit then
                self.Implicit = self:AddSection(nil, true)
            end
            return self.Implicit.Body
        end
        for name, fn in pairs(Elements) do
            Tab[name] = fn
        end

        Window.Tabs[Tab.Index] = Tab
        Tab:SetActive(false)
        UpdateLayout()
        if Window.TwoColumns then
            Tab:SetColumns(true)
        end
        return Tab
    end

    -- visibility / window controls ---------------------------------------------------
    function Window:ToggleVisible()
        local show = not root.Visible
        root.Visible = show
        self.Minimized = not show
        if self.Popup then
            self.Popup.Destroy()
        end
    end
    function Window:Minimize(state)
        root.Visible = not state
        self.Minimized = state and true or false
    end
    function Window:ToggleMaximize()
        local cam = workspace.CurrentCamera
        local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
        if not self.Maximized then
            self._restore = { root.Size, root.Position }
            self.Maximized = true
            local w, h = math.floor(vp.X * 0.96), math.floor(vp.Y * 0.94)
            Tw(root, 0.28, {
                Size = UDim2.fromOffset(w, h),
                Position = UDim2.fromOffset(math.floor((vp.X - w) / 2), math.floor((vp.Y - h) / 2)),
            }, Enum.EasingStyle.Quint)
        else
            self.Maximized = false
            if self._restore then
                Tw(root, 0.28, { Size = self._restore[1], Position = self._restore[2] }, Enum.EasingStyle.Quint)
            end
        end
    end
    function Window:Destroy()
        pcall(function()
            gui:Destroy()
        end)
        for i, w in ipairs(Lib.Windows) do
            if w == Window then
                table.remove(Lib.Windows, i)
                break
            end
        end
    end
    dotButtons.close.MouseButton1Click:Connect(function()
        Window:Minimize(true)
        Lib:Notify({
            Title = Window.Title,
            Content = Lib.T("yin.hint.reopen") .. " " .. Window.MinimizeKey.Name,
            Duration = 3,
        })
    end)
    dotButtons.min.MouseButton1Click:Connect(function()
        Window:Minimize(true)
    end)
    dotButtons.max.MouseButton1Click:Connect(function()
        Window:ToggleMaximize()
    end)
    Window.Conns[#Window.Conns + 1] = UserInputService.InputBegan:Connect(function(input, processed)
        if processed or not gui.Parent then
            return
        end
        if input.KeyCode == Window.MinimizeKey then
            Window:ToggleVisible()
        end
    end)

    UpdateLayout()
    return Window
end

-- ============================================================== ELEMENTS ====
local function MakeRow(body, cfg, inlineW, reserve)
    local row = New("Frame", {
        BackgroundColor3 = Theme.White,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }, body)
    Round(row, 9)
    New("UISizeConstraint", { MinSize = Vector2.new(0, 40) }, row)
    Pad(row, 8, 10, 8, 10)
    local txt = New("Frame", {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = 1,
    })
    local stack
    if inlineW then
        txt.Size = UDim2.new(1, -(inlineW + 12), 0, 0)
        txt.AnchorPoint = Vector2.new(0, 0.5)
        txt.Position = UDim2.new(0, 0, 0.5, 0)
        txt.Parent = row
    else
        stack = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        }, row)
        List(stack, 7)
        txt.Size = UDim2.new(1, -(reserve or 0), 0, 0)
        txt.Parent = stack
    end
    List(txt, 2)
    local title = Label(txt, cfg.Title or "", 13, "Medium", Theme.Text, {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        TextWrapped = true,
        TextYAlignment = Enum.TextYAlignment.Top,
        LayoutOrder = 1,
    })
    local descText = cfg.Description or cfg.Content or ""
    local desc = Label(txt, descText, 11, "Regular", Theme.Sub, {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        TextWrapped = true,
        TextYAlignment = Enum.TextYAlignment.Top,
        LayoutOrder = 2,
        Visible = descText ~= "",
    })
    return row, title, desc, stack
end

local function Common(el, row, title, desc)
    function el:SetTitle(text)
        title.Text = tostring(text or "")
    end
    function el:SetDesc(text)
        text = tostring(text or "")
        desc.Text = text
        desc.Visible = text ~= ""
    end
    function el:OnChanged(fn)
        self.Changed = fn
        Fire(fn, self.Value)
    end
    function el:Destroy()
        if self.Index and Lib.Options[self.Index] == self then
            Lib.Options[self.Index] = nil
        end
        pcall(function()
            row:Destroy()
        end)
    end
    el.Frame = row
end

local function Register(idx, el)
    if idx then
        Lib.Options[idx] = el
        el.Index = idx
    end
end

local function Track(window, conn)
    window.Conns[#window.Conns + 1] = conn
    return conn
end

local function IsPointer(input)
    return input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch
end

-- ---------------------------------------------------------------- toggle ----
function Elements.AddToggle(self, idx, cfg)
    cfg = cfg or {}
    local row, title, desc = MakeRow(self:_Body(), cfg, 48)
    local hit = New("TextButton", {
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, -10, 0, -8),
        Size = UDim2.new(1, 20, 1, 16),
    }, row)
    local track = New("Frame", {
        BackgroundColor3 = Theme.Off,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.fromOffset(40, 22),
    }, row)
    Round(track, 11)
    Stroke(track, 0.9)
    local knob = New("Frame", {
        BackgroundColor3 = Theme.White,
        Position = UDim2.fromOffset(3, 3),
        Size = UDim2.fromOffset(16, 16),
    }, track)
    Round(knob, 8)

    local T = { Type = "Toggle", Value = false, Callback = cfg.Callback }
    local function visuals(instant)
        local pos = T.Value and UDim2.fromOffset(21, 3) or UDim2.fromOffset(3, 3)
        local col = T.Value and Theme.Accent or Theme.Off
        local kcol = T.Value and Color3.fromRGB(18, 18, 22) or Theme.White
        if instant then
            knob.Position = pos
            knob.BackgroundColor3 = kcol
            track.BackgroundColor3 = col
        else
            Tw(knob, 0.2, { Position = pos, BackgroundColor3 = kcol }, Enum.EasingStyle.Quint)
            Tw(track, 0.2, { BackgroundColor3 = col })
        end
    end
    BindAccent(function()
        if T.Value then
            track.BackgroundColor3 = Theme.Accent
        end
    end)
    function T:SetValue(v)
        v = not not v
        self.Value = v
        visuals(false)
        Fire(self.Callback, v)
        Fire(self.Changed, v)
    end
    function T:Lock() end
    function T:Unlock() end
    hit.MouseEnter:Connect(function()
        Tw(row, 0.15, { BackgroundTransparency = 0.94 })
    end)
    hit.MouseLeave:Connect(function()
        Tw(row, 0.2, { BackgroundTransparency = 1 })
    end)
    hit.MouseButton1Down:Connect(function()
        Tw(knob, 0.1, { Size = UDim2.fromOffset(19, 16) })
    end)
    hit.MouseButton1Up:Connect(function()
        Tw(knob, 0.12, { Size = UDim2.fromOffset(16, 16) })
    end)
    hit.MouseButton1Click:Connect(function()
        T:SetValue(not T.Value)
    end)
    Common(T, row, title, desc)
    T.Value = not not cfg.Default
    visuals(true)
    Fire(T.Callback, T.Value)
    Register(idx, T)
    return T
end

-- -------------------------------------------------------------- dropdown ----
local function ClosePopup(window)
    local p = window.Popup
    if p then
        window.Popup = nil
        p.Destroy()
    end
end

local function OpenPopup(window, anchor, D)
    ClosePopup(window)
    local catcher = New("TextButton", {
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        ZIndex = 100,
    }, window.Gui)
    local count = #D.Values
    local itemH = 30
    local listH = math.max(1, math.min(count, 7)) * itemH + 8
    local w = math.max(anchor.AbsoluteSize.X, 150)
    local pos = anchor.AbsolutePosition
    local cam = workspace.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
    local x = math.clamp(pos.X, 8, math.max(8, vp.X - w - 8))
    local y = pos.Y + anchor.AbsoluteSize.Y + 6
    if y + listH > vp.Y - 8 then
        y = math.max(8, pos.Y - listH - 6)
    end
    local pop = New("Frame", {
        BackgroundColor3 = Color3.fromRGB(26, 14, 16),
        BackgroundTransparency = 0.03,
        Position = UDim2.fromOffset(x, y - 6),
        Size = UDim2.fromOffset(w, listH),
        ClipsDescendants = true,
    }, catcher)
    Round(pop, 11)
    Stroke(pop, 0.85)
    Tw(pop, 0.15, { Position = UDim2.fromOffset(x, y) }, Enum.EasingStyle.Quint)
    local scroll = New("ScrollingFrame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = Theme.Sub,
        ScrollingDirection = Enum.ScrollingDirection.Y,
    }, pop)
    Pad(scroll, 4, 4, 4, 4)
    List(scroll, 0)
    local refreshers = {}
    for i, value in ipairs(D.Values) do
        local b = New("TextButton", {
            Text = "",
            AutoButtonColor = false,
            BackgroundColor3 = Theme.White,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, itemH),
            LayoutOrder = i,
        }, scroll)
        Round(b, 8)
        local l = Label(b, tostring(value), 12, "Medium", Theme.Text, {
            Position = UDim2.fromOffset(10, 0),
            Size = UDim2.new(1, -36, 1, 0),
            TextTruncate = Enum.TextTruncate.AtEnd,
        })
        local mark = New("Frame", {
            BackgroundColor3 = Theme.Accent,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -8, 0.5, 0),
            Size = D.Multi and UDim2.fromOffset(14, 14) or UDim2.fromOffset(6, 6),
        }, b)
        Round(mark, D.Multi and 4 or 3)
        local mstroke = Stroke(mark, 1)
        local function refresh()
            local sel
            if D.Multi then
                sel = D.Value[value] == true
            else
                sel = D.Value == value
            end
            l.TextColor3 = sel and Theme.Accent or Theme.Text
            mark.BackgroundTransparency = sel and 0 or 1
            mstroke.Transparency = (D.Multi and not sel) and 0.7 or 1
        end
        refresh()
        refreshers[#refreshers + 1] = refresh
        b.MouseEnter:Connect(function()
            Tw(b, 0.12, { BackgroundTransparency = 0.93 })
        end)
        b.MouseLeave:Connect(function()
            Tw(b, 0.18, { BackgroundTransparency = 1 })
        end)
        b.MouseButton1Click:Connect(function()
            if D.Multi then
                local nv = {}
                for k, v in pairs(D.Value) do
                    nv[k] = v
                end
                if nv[value] then
                    nv[value] = nil
                else
                    nv[value] = true
                end
                D:SetValue(nv)
                for _, r in ipairs(refreshers) do
                    r()
                end
            else
                D:SetValue(value)
                ClosePopup(window)
            end
        end)
    end
    catcher.MouseButton1Click:Connect(function()
        ClosePopup(window)
    end)
    window.Popup = {
        Destroy = function()
            pcall(function()
                catcher:Destroy()
            end)
        end,
    }
end

function Elements.AddDropdown(self, idx, cfg)
    cfg = cfg or {}
    local window = self.Window
    local row, title, desc, stack = MakeRow(self:_Body(), cfg, nil, 0)
    local pill = New("TextButton", {
        Text = "",
        AutoButtonColor = false,
        BackgroundColor3 = Theme.Field,
        BackgroundTransparency = 0.15,
        Size = UDim2.new(1, 0, 0, 32),
        LayoutOrder = 2,
    }, stack)
    Round(pill, 9)
    Stroke(pill, 0.9)
    local valLabel = Label(pill, "--", 12, "Medium", Theme.Text, {
        Position = UDim2.fromOffset(12, 0),
        Size = UDim2.new(1, -36, 1, 0),
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    for _, rot in ipairs({ 45, -45 }) do
        New("Frame", {
            BackgroundColor3 = Theme.Sub,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(1, rot == 45 and -18 or -14, 0.5, 0),
            Size = UDim2.fromOffset(7, 1),
            Rotation = rot,
        }, pill)
    end
    pill.MouseEnter:Connect(function()
        Tw(pill, 0.15, { BackgroundTransparency = 0 })
    end)
    pill.MouseLeave:Connect(function()
        Tw(pill, 0.2, { BackgroundTransparency = 0.15 })
    end)

    local D = {
        Type = "Dropdown",
        Values = cfg.Values or {},
        Multi = cfg.Multi == true,
        Callback = cfg.Callback,
    }
    D.Value = D.Multi and {} or nil
    local function Display()
        local text
        if D.Multi then
            local sel = {}
            for _, v in ipairs(D.Values) do
                if D.Value[v] then
                    sel[#sel + 1] = tostring(v)
                end
            end
            text = (#sel > 0) and table.concat(sel, ", ") or "--"
        else
            text = (D.Value ~= nil) and tostring(D.Value) or "--"
        end
        valLabel.Text = text
        valLabel.TextColor3 = (text == "--") and Theme.Sub or Theme.Text
    end
    function D:SetValue(v)
        if self.Multi then
            local nv = {}
            if type(v) == "table" then
                if v[1] ~= nil then
                    for _, name in ipairs(v) do
                        if table.find(self.Values, name) then
                            nv[name] = true
                        end
                    end
                else
                    for name, on in pairs(v) do
                        if on and table.find(self.Values, name) then
                            nv[name] = true
                        end
                    end
                end
            end
            self.Value = nv
        else
            if v == nil then
                self.Value = nil
            elseif table.find(self.Values, v) then
                self.Value = v
            end
        end
        Display()
        Fire(self.Callback, self.Value)
        Fire(self.Changed, self.Value)
    end
    function D:SetValues(values)
        if values then
            self.Values = values
        end
        Display()
    end
    pill.MouseButton1Click:Connect(function()
        OpenPopup(window, pill, D)
    end)

    -- defaults (no callback at creation, same as before)
    local def = cfg.Default
    if type(def) == "string" then
        if table.find(D.Values, def) then
            if D.Multi then
                D.Value[def] = true
            else
                D.Value = def
            end
        end
    elseif type(def) == "table" then
        for _, name in ipairs(def) do
            if table.find(D.Values, name) then
                if D.Multi then
                    D.Value[name] = true
                else
                    D.Value = name
                    break
                end
            end
        end
    elseif type(def) == "number" and D.Values[def] ~= nil then
        if D.Multi then
            D.Value[D.Values[def]] = true
        else
            D.Value = D.Values[def]
        end
    end
    Display()
    Common(D, row, title, desc)
    Register(idx, D)
    return D
end

-- ----------------------------------------------------------------- input ----
function Elements.AddInput(self, idx, cfg)
    cfg = cfg or {}
    local numeric = cfg.Numeric == true
    local row, title, desc, stack
    local boxFrame
    if numeric then
        row, title, desc = MakeRow(self:_Body(), cfg, 96)
        boxFrame = New("Frame", {
            BackgroundColor3 = Theme.Field,
            BackgroundTransparency = 0.15,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, 0, 0.5, 0),
            Size = UDim2.fromOffset(84, 30),
        }, row)
    else
        row, title, desc, stack = MakeRow(self:_Body(), cfg, nil, 0)
        boxFrame = New("Frame", {
            BackgroundColor3 = Theme.Field,
            BackgroundTransparency = 0.15,
            Size = UDim2.new(1, 0, 0, 32),
            LayoutOrder = 2,
        }, stack)
    end
    Round(boxFrame, 9)
    local bstroke = Stroke(boxFrame, 0.9)
    local box = New("TextBox", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(10, 0),
        Size = UDim2.new(1, -20, 1, 0),
        Text = "",
        PlaceholderText = cfg.Placeholder or "",
        PlaceholderColor3 = Color3.fromRGB(100, 102, 118),
        TextColor3 = Theme.Text,
        TextSize = 12,
        TextXAlignment = numeric and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ClipsDescendants = true,
    }, boxFrame)
    Fnt(box, "Medium")
    box.Focused:Connect(function()
        Tw(bstroke, 0.15, { Color = Theme.Accent, Transparency = 0.2 })
    end)
    box.FocusLost:Connect(function()
        Tw(bstroke, 0.2, { Color = Theme.White, Transparency = 0.9 })
    end)

    local I = {
        Type = "Input",
        Value = tostring(cfg.Default or ""),
        Numeric = numeric,
        Finished = cfg.Finished == true,
        Callback = cfg.Callback,
    }
    local silent = false
    local function clean(text)
        if numeric then
            text = text:gsub("[^%d%.%-]", "")
        end
        return text
    end
    function I:SetValue(text)
        text = clean(tostring(text == nil and "" or text))
        self.Value = text
        silent = true
        box.Text = text
        silent = false
        Fire(self.Callback, text)
        Fire(self.Changed, text)
    end
    box.Text = I.Value
    box:GetPropertyChangedSignal("Text"):Connect(function()
        if silent then
            return
        end
        local cleaned = clean(box.Text)
        if cleaned ~= box.Text then
            silent = true
            box.Text = cleaned
            silent = false
        end
        if not I.Finished then
            I.Value = cleaned
            Fire(I.Callback, cleaned)
            Fire(I.Changed, cleaned)
        end
    end)
    box.FocusLost:Connect(function()
        if I.Finished then
            I:SetValue(box.Text)
        end
    end)
    Common(I, row, title, desc)
    Register(idx, I)
    return I
end

-- ---------------------------------------------------------------- slider ----
function Elements.AddSlider(self, idx, cfg)
    cfg = cfg or {}
    local window = self.Window
    local row, title, desc, stack = MakeRow(self:_Body(), cfg, nil, 56)
    local S = {
        Type = "Slider",
        Min = cfg.Min or 0,
        Max = cfg.Max or 100,
        Rounding = cfg.Rounding or 0,
        Callback = cfg.Callback,
        Value = cfg.Default or cfg.Min or 0,
    }
    local valLabel = Label(row, "", 12, "SemiBold", Theme.Sub, {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 0, 0, 0),
        Size = UDim2.fromOffset(54, 16),
        TextXAlignment = Enum.TextXAlignment.Right,
    })
    local holder = New("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 18),
        LayoutOrder = 2,
    }, stack)
    local bar = New("Frame", {
        BackgroundColor3 = Theme.Field,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.new(1, 0, 0, 6),
    }, holder)
    Round(bar, 3)
    local fill = New("Frame", {
        BackgroundColor3 = Theme.Accent,
        Size = UDim2.fromScale(0, 1),
    }, bar)
    Round(fill, 3)
    local knob = New("Frame", {
        BackgroundColor3 = Theme.White,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0, 0.5),
        Size = UDim2.fromOffset(14, 14),
    }, bar)
    Round(knob, 7)
    local kstroke = Stroke(knob, 0.2, Theme.Accent, 2)
    BindAccent(function(c)
        fill.BackgroundColor3 = c
        kstroke.Color = c
    end)
    local hit = New("TextButton", {
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 8),
        Position = UDim2.fromOffset(0, -4),
    }, holder)

    function S:SetValue(v)
        v = tonumber(v) or self.Min
        v = math.clamp(v, self.Min, self.Max)
        local m = 10 ^ self.Rounding
        v = math.floor(v * m + 0.5) / m
        self.Value = v
        local a = (self.Max > self.Min) and ((v - self.Min) / (self.Max - self.Min)) or 0
        fill.Size = UDim2.fromScale(a, 1)
        knob.Position = UDim2.fromScale(a, 0.5)
        valLabel.Text = tostring(v)
        Fire(self.Callback, v)
        Fire(self.Changed, v)
    end
    local dragging, dragInput = false, nil
    local function fromX(x)
        local w = bar.AbsoluteSize.X
        if w <= 0 then
            return
        end
        local a = math.clamp((x - bar.AbsolutePosition.X) / w, 0, 1)
        S:SetValue(S.Min + (S.Max - S.Min) * a)
    end
    hit.InputBegan:Connect(function(input)
        if IsPointer(input) then
            dragging = true
            dragInput = input
            Tw(knob, 0.1, { Size = UDim2.fromOffset(17, 17) })
            fromX(input.Position.X)
        end
    end)
    Track(window, UserInputService.InputChanged:Connect(function(input)
        if dragging and input == dragInput and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            fromX(input.Position.X)
        end
    end))
    Track(window, UserInputService.InputEnded:Connect(function(input)
        if dragging and input == dragInput and IsPointer(input) then
            dragging = false
            dragInput = nil
            Tw(knob, 0.12, { Size = UDim2.fromOffset(14, 14) })
        end
    end))
    Common(S, row, title, desc)
    S:SetValue(S.Value)
    Register(idx, S)
    return S
end

-- ---------------------------------------------------------------- button ----
function Elements.AddButton(self, cfg)
    cfg = cfg or {}
    local btn = New("TextButton", {
        Text = "",
        AutoButtonColor = false,
        BackgroundColor3 = Theme.Accent,
        BackgroundTransparency = 0.85,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }, self:_Body())
    New("UISizeConstraint", { MinSize = Vector2.new(0, 36) }, btn)
    Round(btn, 10)
    local st = Stroke(btn, 0.72, Theme.Accent)
    Pad(btn, 8, 12, 8, 12)
    local txt = New("Frame", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }, btn)
    List(txt, 2)
    local title = Label(txt, cfg.Title or "", 13, "SemiBold", Theme.Text, {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Center,
        LayoutOrder = 1,
    })
    local descText = cfg.Description or ""
    local desc = Label(txt, descText, 11, "Regular", Theme.Sub, {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Center,
        LayoutOrder = 2,
        Visible = descText ~= "",
    })
    BindAccent(function(c)
        btn.BackgroundColor3 = c
        st.Color = c
    end)
    btn.MouseEnter:Connect(function()
        Tw(btn, 0.15, { BackgroundTransparency = 0.74 })
        Tw(st, 0.15, { Transparency = 0.45 })
    end)
    btn.MouseLeave:Connect(function()
        Tw(btn, 0.2, { BackgroundTransparency = 0.85 })
        Tw(st, 0.2, { Transparency = 0.72 })
    end)
    btn.MouseButton1Down:Connect(function()
        Tw(btn, 0.08, { BackgroundTransparency = 0.6 })
    end)
    btn.MouseButton1Up:Connect(function()
        Tw(btn, 0.15, { BackgroundTransparency = 0.74 })
    end)
    local B = { Type = "Button" }
    btn.MouseButton1Click:Connect(function()
        Fire(cfg.Callback)
    end)
    Common(B, btn, title, desc)
    return B
end

-- ------------------------------------------------------------- paragraph ----
function Elements.AddParagraph(self, cfg)
    cfg = cfg or {}
    local row, title, desc = MakeRow(self:_Body(), cfg, nil, 0)
    row.BackgroundColor3 = Theme.Field
    row.BackgroundTransparency = 0.55
    desc.TextSize = 12
    desc.TextColor3 = Theme.Sub
    Stroke(row, 0.94)
    local P = { Type = "Paragraph" }
    Common(P, row, title, desc)
    return P
end

-- ================================================================= NOTIFY ===
function Lib:Notify(cfg)
    cfg = cfg or {}
    local win = self.ActiveWindow
    if not win or not win.Toasts or not win.Toasts.Parent then
        return
    end
    local holder = win.Toasts
    local existing = {}
    for _, c in ipairs(holder:GetChildren()) do
        if c:IsA("Frame") then
            existing[#existing + 1] = c
        end
    end
    if #existing >= 5 then
        existing[1]:Destroy()
    end
    self._toastId = (self._toastId or 0) + 1
    local slot = New("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(280, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = self._toastId,
    }, holder)
    local toast = New("Frame", {
        BackgroundColor3 = Color3.fromRGB(26, 14, 16),
        BackgroundTransparency = 0.05,
        Position = UDim2.fromOffset(310, 0),
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        ClipsDescendants = true,
    }, slot)
    Round(toast, 12)
    Stroke(toast, 0.86)
    local bar = New("Frame", {
        BackgroundColor3 = Theme.Accent,
        Size = UDim2.new(0, 3, 1, 0),
    }, toast)
    local inner = New("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }, toast)
    Pad(inner, 10, 12, 11, 16)
    List(inner, 3)
    Label(inner, tostring(cfg.Title or ""), 13, "Bold", Theme.Text, {
        Size = UDim2.new(1, 0, 0, 16),
        TextTruncate = Enum.TextTruncate.AtEnd,
        LayoutOrder = 1,
    })
    local content = tostring(cfg.Content or "")
    if content ~= "" then
        Label(inner, content, 12, "Regular", Theme.Sub, {
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            TextWrapped = true,
            TextYAlignment = Enum.TextYAlignment.Top,
            LayoutOrder = 2,
        })
    end
    Tw(toast, 0.35, { Position = UDim2.fromOffset(0, 0) }, Enum.EasingStyle.Quint)
    task.delay(tonumber(cfg.Duration) or 3, function()
        if toast.Parent then
            Tw(toast, 0.3, { Position = UDim2.fromOffset(310, 0) }, Enum.EasingStyle.Quint)
            task.wait(0.32)
        end
        pcall(function()
            slot:Destroy()
        end)
    end)
end

function Lib:Destroy()
    for _, w in ipairs(table.clone(self.Windows)) do
        w:Destroy()
    end
end

-- ============================================================== MANAGERS ====
local function FilesOk()
    return type(writefile) == "function" and type(readfile) == "function"
end

local function MakeFolders(path)
    if type(makefolder) ~= "function" then
        return
    end
    local acc = ""
    for part in string.gmatch(path, "[^/]+") do
        acc = (acc == "") and part or (acc .. "/" .. part)
        pcall(function()
            if not (isfolder and isfolder(acc)) then
                makefolder(acc)
            end
        end)
    end
end

local SaveManager = { Folder = "YinHub", Ignore = {}, Library = Lib }
function SaveManager:SetLibrary(l)
    self.Library = l
end
function SaveManager:SetFolder(f)
    self.Folder = f
    MakeFolders(f .. "/settings")
end
function SaveManager:SetIgnoreIndexes(list)
    for _, key in ipairs(list or {}) do
        self.Ignore[key] = true
    end
end
function SaveManager:IgnoreThemeSettings()
    self:SetIgnoreIndexes({ "yin.ui.accent", "yin.ui.glass", "yin.ui.scale", "yin.ui.menukey" })
end
function SaveManager:_Path(name)
    return self.Folder .. "/settings/" .. name .. ".json"
end
function SaveManager:Save(name)
    if type(name) ~= "string" or name:gsub("%s", "") == "" then
        return false, "name"
    end
    if not FilesOk() then
        return false, "files"
    end
    local data = { objects = {} }
    for idx, opt in pairs(Lib.Options) do
        if not self.Ignore[idx] then
            local t = opt.Type
            if t == "Toggle" then
                data.objects[#data.objects + 1] = { type = t, idx = idx, value = opt.Value }
            elseif t == "Slider" then
                data.objects[#data.objects + 1] = { type = t, idx = idx, value = tostring(opt.Value) }
            elseif t == "Dropdown" then
                data.objects[#data.objects + 1] = { type = t, idx = idx, value = opt.Value, multi = opt.Multi }
            elseif t == "Input" then
                data.objects[#data.objects + 1] = { type = t, idx = idx, text = opt.Value }
            end
        end
    end
    local ok, enc = pcall(function()
        return HttpService:JSONEncode(data)
    end)
    if not ok then
        return false, "encode"
    end
    MakeFolders(self.Folder .. "/settings")
    local wrote = pcall(writefile, self:_Path(name), enc)
    return wrote, wrote and nil or "write"
end
function SaveManager:Load(name)
    if type(name) ~= "string" or name == "" or not FilesOk() then
        return false
    end
    local ok, raw = pcall(readfile, self:_Path(name))
    if not ok then
        return false
    end
    local ok2, data = pcall(function()
        return HttpService:JSONDecode(raw)
    end)
    if not ok2 or type(data) ~= "table" or type(data.objects) ~= "table" then
        return false
    end
    for _, o in ipairs(data.objects) do
        local opt = Lib.Options[o.idx]
        if opt and not self.Ignore[o.idx] and opt.Type == o.type then
            pcall(function()
                if o.type == "Toggle" then
                    opt:SetValue(o.value)
                elseif o.type == "Slider" then
                    opt:SetValue(tonumber(o.value) or opt.Value)
                elseif o.type == "Dropdown" then
                    opt:SetValue(o.value)
                elseif o.type == "Input" then
                    opt:SetValue(o.text)
                end
            end)
        end
    end
    return true
end
function SaveManager:RefreshConfigList()
    local out = {}
    if type(listfiles) == "function" then
        local ok, files = pcall(listfiles, self.Folder .. "/settings")
        if ok and type(files) == "table" then
            for _, f in ipairs(files) do
                local n = tostring(f):match("([^/\\]+)%.json$")
                if n then
                    out[#out + 1] = n
                end
            end
        end
    end
    table.sort(out)
    return out
end
function SaveManager:GetAutoload()
    if not FilesOk() then
        return nil
    end
    local ok, raw = pcall(readfile, self.Folder .. "/settings/autoload.txt")
    if ok and type(raw) == "string" and raw ~= "" then
        return raw
    end
    return nil
end
function SaveManager:LoadAutoloadConfig()
    local name = self:GetAutoload()
    if name then
        if self:Load(name) then
            Lib:Notify({
                Title = Lib.T("yin.cfg.section"),
                Content = Lib.T("yin.cfg.autoloaded") .. ": " .. name,
                Duration = 3,
            })
        end
    end
end
function SaveManager:BuildConfigSection(tab)
    local T = function(key)
        return Lib.T(key)
    end
    local section = tab:AddSection(T("yin.cfg.section"))
    Lib:Localize(section, "yin.cfg.section")
    local nameInput = section:AddInput("yin.cfg.name", {
        Title = T("yin.cfg.name"),
        Default = "",
        Placeholder = "default",
        Finished = true,
    })
    local listDrop = section:AddDropdown("yin.cfg.list", {
        Title = T("yin.cfg.list"),
        Values = self:RefreshConfigList(),
        Multi = false,
    })
    local autoPara = section:AddParagraph({ Title = T("yin.cfg.autoload"), Content = "" })
    Lib:Localize(autoPara, "yin.cfg.autoload")
    local function UpdateAuto()
        autoPara:SetDesc(self:GetAutoload() or T("yin.cfg.none"))
    end
    local function Notice(key, extra)
        Lib:Notify({
            Title = T("yin.cfg.section"),
            Content = T(key) .. (extra and (": " .. extra) or ""),
            Duration = 3,
        })
    end
    local function Refresh(select)
        local list = self:RefreshConfigList()
        listDrop:SetValues(list)
        if select and table.find(list, select) then
            listDrop:SetValue(select)
        end
    end
    local function AddBtn(key, fn)
        local b = section:AddButton({ Title = T(key), Callback = fn })
        Lib:Localize(b, key)
        return b
    end
    AddBtn("yin.cfg.create", function()
        local name = nameInput.Value
        if type(name) ~= "string" or name:gsub("%s", "") == "" then
            return Notice("yin.cfg.needname")
        end
        local ok = self:Save(name)
        if ok then
            Refresh(name)
            Notice("yin.cfg.saved", name)
        else
            Notice("yin.cfg.err")
        end
    end)
    AddBtn("yin.cfg.load", function()
        local name = listDrop.Value
        if not name then
            return Notice("yin.cfg.needlist")
        end
        if self:Load(name) then
            Notice("yin.cfg.loaded", name)
        else
            Notice("yin.cfg.err")
        end
    end)
    AddBtn("yin.cfg.overwrite", function()
        local name = listDrop.Value
        if not name then
            return Notice("yin.cfg.needlist")
        end
        if self:Save(name) then
            Notice("yin.cfg.saved", name)
        else
            Notice("yin.cfg.err")
        end
    end)
    AddBtn("yin.cfg.refresh", function()
        Refresh()
    end)
    AddBtn("yin.cfg.setauto", function()
        local name = listDrop.Value
        if not name then
            return Notice("yin.cfg.needlist")
        end
        local ok = FilesOk() and pcall(writefile, self.Folder .. "/settings/autoload.txt", name)
        if ok then
            UpdateAuto()
            Notice("yin.cfg.autoset", name)
        else
            Notice("yin.cfg.err")
        end
    end)
    UpdateAuto()
    self.IgnoreCfgControls = true
    self:SetIgnoreIndexes({ "yin.cfg.name", "yin.cfg.list" })
end

local InterfaceManager = {
    Settings = { Accent = "Rose", Glass = 20, Scale = 100, MenuKeybind = "G" },
    Folder = "YinHub",
}
function InterfaceManager:SetLibrary(l) end
function InterfaceManager:Apply()
    Lib:SetAccent(self.Settings.Accent)
    Lib:SetGlass((tonumber(self.Settings.Glass) or 20) / 100)
    Lib:SetScale((tonumber(self.Settings.Scale) or 100) / 100)
    local ok, kc = pcall(function()
        return Enum.KeyCode[tostring(self.Settings.MenuKeybind)]
    end)
    if ok and kc and Lib.ActiveWindow then
        Lib.ActiveWindow.MinimizeKey = kc
    end
end
function InterfaceManager:SetFolder(f)
    self.Folder = f
    MakeFolders(f)
    if FilesOk() then
        local ok, raw = pcall(readfile, f .. "/ui.json")
        if ok and type(raw) == "string" then
            local ok2, data = pcall(function()
                return HttpService:JSONDecode(raw)
            end)
            if ok2 and type(data) == "table" then
                for k, v in pairs(data) do
                    if self.Settings[k] ~= nil then
                        self.Settings[k] = v
                    end
                end
            end
        end
    end
    self:Apply()
end
function InterfaceManager:Save()
    if not FilesOk() then
        return
    end
    pcall(function()
        writefile(self.Folder .. "/ui.json", HttpService:JSONEncode(self.Settings))
    end)
end
function InterfaceManager:BuildInterfaceSection(tab)
    local T = function(key)
        return Lib.T(key)
    end
    local section = tab:AddSection(T("yin.ui.section"))
    Lib:Localize(section, "yin.ui.section")
    section:AddSlider("yin.ui.glass", {
        Title = T("yin.ui.glass"),
        Min = 0,
        Max = 50,
        Rounding = 0,
        Default = tonumber(self.Settings.Glass) or 20,
        Callback = function(value)
            if value ~= self.Settings.Glass then
                self.Settings.Glass = value
                Lib:SetGlass(value / 100)
                self:Save()
            end
        end,
    })
    section:AddSlider("yin.ui.scale", {
        Title = T("yin.ui.scale"),
        Min = 50,
        Max = 130,
        Rounding = 0,
        Default = tonumber(self.Settings.Scale) or 100,
        Callback = function(value)
            if value ~= self.Settings.Scale then
                self.Settings.Scale = value
                Lib:SetScale(value / 100)
                self:Save()
            end
        end,
    })
    section:AddDropdown("yin.ui.menukey", {
        Title = T("yin.ui.menukey"),
        Values = { "G", "H", "J", "K", "RightShift", "RightControl", "Insert", "Home" },
        Default = tostring(self.Settings.MenuKeybind),
        Multi = false,
        Callback = function(value)
            if value and value ~= self.Settings.MenuKeybind then
                self.Settings.MenuKeybind = value
                self:Apply()
                self:Save()
            end
        end,
    })
end

return Lib, SaveManager, InterfaceManager
