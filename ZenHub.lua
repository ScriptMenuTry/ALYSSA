--[[
    ZEN HUB  -  Modern glass UI
    Layout follows the hand-drawn sketch:

      [Icon] ZEN HUB            ( Main | Discord | Settings )            o o o
      +-------------------------------------------------------+-----------+
      | [Avatar]  Name / @user        FPS  PING  PLAYERS      |  TABS     |
      +-------------------------------------------------------+  list     |
      |  [card] [card] [card] [card] [card] ->  (h-scroll)    |  (v-scroll|
      +-------------------------------------------------------+  + bar)   |

    Background: blurred thumbnail + dark overlay.
    Toggle: RightControl or the floating bubble.
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer

------------------------------------------------------------------
-- CONFIG (edit these)
------------------------------------------------------------------
local Config = {
    Name = "ZEN HUB",
    Sub = "Premium Script Hub",
    Version = "v1.0",
    Icon = "rbxassetid://89984148258070",
    Thumbnail = "rbxassetid://93438673947488",
    Discord = "discord.gg/yourinvite", -- put your invite here
    ToggleKey = Enum.KeyCode.RightControl,
    Size = Vector2.new(760, 460),
    Accent = Color3.fromRGB(245, 245, 245),
    Accent2 = Color3.fromRGB(150, 150, 156),
}

-- small horizontal feature cards (Main page)
local Features = {
    { Name = "Auto Farm", Desc = "Farms the nearest target for you", Icon = "swords", Callback = function(on) end },
    { Name = "Fast Attack", Desc = "Raises your attack speed", Icon = "zap", Callback = function(on) end },
    { Name = "ESP", Desc = "See players and items through walls", Icon = "eye", Callback = function(on) end },
    { Name = "Aimbot", Desc = "Smooth target lock assistance", Icon = "crosshair", Callback = function(on) end },
    { Name = "Server Hop", Desc = "Jump to a fresh server", Icon = "server", Callback = function(on) end },
    { Name = "Auto Save", Desc = "Keeps your config backed up", Icon = "save", Callback = function(on) end },
}

-- vertical tab list (right panel)
local Tabs = {
    { Name = "Farm", Desc = "Level, boss, fruit, mastery", Icon = "swords", Callback = function() end },
    { Name = "Stats", Desc = "Auto stat points", Icon = "sliders-horizontal", Callback = function() end },
    { Name = "Event", Desc = "Seasonal farm", Icon = "zap", Callback = function() end },
    { Name = "Sea", Desc = "Sea event hunt", Icon = "globe", Callback = function() end },
    { Name = "Melee", Desc = "Every fighting style", Icon = "swords", Callback = function() end },
    { Name = "Haki", Desc = "Aura, Instinct, colours", Icon = "eye", Callback = function() end },
    { Name = "Items", Desc = "Swords, guns, accessories", Icon = "tag", Callback = function() end },
    { Name = "Race", Desc = "Race V2 to V4, Cyborg, Ghoul", Icon = "user", Callback = function() end },
    { Name = "Raid", Desc = "Raids and awakening", Icon = "zap", Callback = function() end },
    { Name = "Travel", Desc = "Seas, islands, servers", Icon = "globe", Callback = function() end },
    { Name = "Boss", Desc = "Summon and kill every boss", Icon = "crown", Callback = function() end },
    { Name = "Player", Desc = "Race skills, haki, movement", Icon = "user", Callback = function() end },
    { Name = "Fishing", Desc = "Fish, bait, angler quests", Icon = "globe", Callback = function() end },
    { Name = "Fruit", Desc = "Dealer, raid, dungeon", Icon = "tag", Callback = function() end },
    { Name = "Config", Desc = "Save, load, share", Icon = "save", Callback = function() end },
    { Name = "Settings", Desc = "Hub options", Icon = "settings", Callback = function() end },
}

local Icons = {
    ["swords"] = "rbxassetid://121269994906309",
    ["zap"] = "rbxassetid://92903770725027",
    ["eye"] = "rbxassetid://127610307163102",
    ["server"] = "rbxassetid://76014017390530",
    ["save"] = "rbxassetid://85647365869803",
    ["settings"] = "rbxassetid://137160583372151",
    ["message-circle"] = "rbxassetid://140396679292419",
    ["sliders-horizontal"] = "rbxassetid://106956847098135",
    ["crosshair"] = "rbxassetid://96540695322546",
    ["crown"] = "rbxassetid://115037727318634",
    ["globe"] = "rbxassetid://71756905856178",
    ["tag"] = "rbxassetid://92979743806353",
    ["chevron-right"] = "rbxassetid://122935920580153",
    ["user"] = "rbxassetid://111882894665866",
}

------------------------------------------------------------------
-- STYLE
------------------------------------------------------------------
local White = Color3.new(1, 1, 1)
local Muted = Color3.fromRGB(160, 160, 166)
local Dim = Color3.fromRGB(110, 110, 116)
local Green = Color3.fromRGB(235, 235, 235)
local Ink = Color3.fromRGB(8, 8, 8)
local Accent = Config.Accent

local Family = "rbxasset://fonts/families/GothamSSm.json"
local Fonts = {
    Heavy = Font.new(Family, Enum.FontWeight.Heavy),
    Bold = Font.new(Family, Enum.FontWeight.Bold),
    Medium = Font.new(Family, Enum.FontWeight.Medium),
}

local W, H = Config.Size.X, Config.Size.Y
local Conns = {}

------------------------------------------------------------------
-- HELPERS
------------------------------------------------------------------
local function New(Class, Props, Parent)
    local Object = Instance.new(Class)

    for Key, Value in pairs(Props) do
        Object[Key] = Value
    end

    Object.Parent = Parent

    return Object
end

local function Tween(Object, Time, Goal, Style, Direction)
    local Info = TweenInfo.new(Time, Style or Enum.EasingStyle.Quint, Direction or Enum.EasingDirection.Out)
    local Item = TweenService:Create(Object, Info, Goal)

    Item:Play()

    return Item
end

local function Corner(Object, Radius)
    return New("UICorner", { CornerRadius = UDim.new(0, Radius) }, Object)
end

local function Stroke(Object, Color, Transparency, Thickness)
    return New("UIStroke", {
        Color = Color or White,
        Transparency = Transparency or 0.88,
        Thickness = Thickness or 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, Object)
end

local function Pad(Object, Left, Right, Top, Bottom)
    return New("UIPadding", {
        PaddingLeft = UDim.new(0, Left or 0),
        PaddingRight = UDim.new(0, Right or Left or 0),
        PaddingTop = UDim.new(0, Top or 0),
        PaddingBottom = UDim.new(0, Bottom or Top or 0),
    }, Object)
end

local function Text(Parent, Content, Size, Font, Color, X, Y, Extra)
    local Props = {
        BackgroundTransparency = 1,
        Text = Content,
        TextSize = Size,
        FontFace = Font,
        TextColor3 = Color,
        Position = UDim2.fromOffset(X or 0, Y or 0),
        Size = UDim2.fromOffset(0, Size + 2),
        AutomaticSize = Enum.AutomaticSize.X,
        TextXAlignment = Enum.TextXAlignment.Left,
        RichText = true,
    }

    for Key, Value in pairs(Extra or {}) do
        Props[Key] = Value
    end

    return New("TextLabel", Props, Parent)
end

local function Icon(Parent, Name, Size, X, Y, Color)
    return New("ImageLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(Size, Size),
        Position = UDim2.fromOffset(X, Y),
        Image = Icons[Name] or "",
        ImageColor3 = Color or White,
    }, Parent)
end

-- dark glass panel with a soft sheen on the border
local function Panel(Parent, Size, Position, Tint, Class, Radius)
    local Frame = New(Class or "Frame", {
        Size = Size,
        Position = Position or UDim2.new(),
        BackgroundColor3 = Ink,
        BackgroundTransparency = Tint or 0.3,
        BorderSizePixel = 0,
    }, Parent)

    Corner(Frame, Radius or 16)

    local Edge = Stroke(Frame, White, 0.5, 1)

    New("UIGradient", {
        Rotation = 45,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.1),
            NumberSequenceKeypoint.new(1, 0.9),
        }),
    }, Edge)

    return Frame
end

local function Glow(Object, Radius)
    return Stroke(Object, Accent, 1, 1.5)
end

------------------------------------------------------------------
-- GUI ROOT
------------------------------------------------------------------
local function GetHost()
    if typeof(gethui) == "function" then
        local Ok, Host = pcall(gethui)

        if Ok and Host then return Host end
    end

    local Ok = pcall(function()
        return CoreGui.Name
    end)

    if Ok then return CoreGui end

    return LocalPlayer:WaitForChild("PlayerGui")
end

local Gui = New("ScreenGui", {
    Name = HttpService:GenerateGUID(false):gsub("-", ""):sub(1, 12),
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 9999,
}, GetHost())

local Hub = {}
local State = { Open = false }

------------------------------------------------------------------
-- NOTIFICATIONS
------------------------------------------------------------------
local Toasts = New("Frame", {
    AnchorPoint = Vector2.new(1, 1),
    Position = UDim2.new(1, -20, 1, -20),
    Size = UDim2.fromOffset(300, 140),
    BackgroundTransparency = 1,
    ZIndex = 50,
}, Gui)

New("UIListLayout", {
    Padding = UDim.new(0, 8),
    VerticalAlignment = Enum.VerticalAlignment.Bottom,
    SortOrder = Enum.SortOrder.LayoutOrder,
}, Toasts)

local ToastScale = New("UIScale", { Scale = 0.8 }, Toasts)
local ToastId = 0
local MaxToasts = 2

local function Notify(Title, Body)
    ToastId += 1

    local Id = ToastId
    local Name = string.upper(Title)

    -- same title replaces the old toast, so repeated taps never stack
    local Existing = Toasts:FindFirstChild(Name)

    if Existing then
        Existing:Destroy()
    end

    -- keep at most MaxToasts visible
    local Alive = {}

    for _, Child in ipairs(Toasts:GetChildren()) do
        if Child:IsA("Frame") then
            table.insert(Alive, Child)
        end
    end

    table.sort(Alive, function(A, B)
        return A.LayoutOrder < B.LayoutOrder
    end)

    while #Alive >= MaxToasts do
        table.remove(Alive, 1):Destroy()
    end

    local Slot = New("Frame", { Name = Name, Size = UDim2.new(1, 0, 0, 62), BackgroundTransparency = 1, LayoutOrder = Id }, Toasts)
    local Card = Panel(Slot, UDim2.fromScale(1, 1), UDim2.new(1.3, 0, 0, 0), 0.08, "Frame", 14)

    local Bar = New("Frame", {
        Position = UDim2.fromOffset(12, 14),
        Size = UDim2.fromOffset(3, 34),
        BackgroundColor3 = Accent,
        BorderSizePixel = 0,
    }, Card)

    Corner(Bar, 2)
    Text(Card, Name, 13, Fonts.Heavy, White, 26, 12)
    Text(Card, Body, 12, Fonts.Medium, Muted, 26, 33, { AutomaticSize = Enum.AutomaticSize.None, Size = UDim2.new(1, -40, 0, 16), TextTruncate = Enum.TextTruncate.AtEnd })

    Tween(Card, 0.4, { Position = UDim2.new() })

    task.delay(1.8, function()
        if not Slot.Parent then return end

        Tween(Card, 0.35, { Position = UDim2.new(1.3, 0, 0, 0) })

        task.delay(0.4, function()
            Slot:Destroy()
        end)
    end)
end

------------------------------------------------------------------
-- MAIN WINDOW
------------------------------------------------------------------
local Home = UDim2.fromScale(0.5, 0.5)

local Main = New("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = Home + UDim2.fromScale(0, 1.3),
    Size = UDim2.fromOffset(W, H),
    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
    Visible = false,
}, Gui)

Corner(Main, 20)

local Scale = New("UIScale", { Scale = 1 }, Main)
local UserScale = 1

local function Fit()
    local Viewport = workspace.CurrentCamera.ViewportSize
    Scale.Scale = math.min(1, (Viewport.X - 24) / W, (Viewport.Y - 24) / H) * UserScale
end

Fit()
table.insert(Conns, workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(Fit))

-- soft shadow
New("ImageLabel", {
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.52),
    Size = UDim2.new(1, 70, 1, 70),
    Image = "rbxassetid://6014261993",
    ImageColor3 = Color3.new(0, 0, 0),
    ImageTransparency = 0.45,
    ScaleType = Enum.ScaleType.Slice,
    SliceCenter = Rect.new(49, 49, 450, 450),
    ZIndex = 0,
}, Main)

-- animated glowing border
local Rim = Stroke(Main, White, 0.1, 1.5)
local RimGradient = New("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Config.Accent),
        ColorSequenceKeypoint.new(0.25, Color3.fromRGB(18, 18, 18)),
        ColorSequenceKeypoint.new(0.5, Config.Accent2),
        ColorSequenceKeypoint.new(0.75, Color3.fromRGB(18, 18, 18)),
        ColorSequenceKeypoint.new(1, Config.Accent),
    }),
}, Rim)

------------------------------------------------------------------
-- BACKDROP: blurred thumbnail + dark overlay
------------------------------------------------------------------
local Backdrop = New("CanvasGroup", {
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
    ZIndex = 1,
}, Main)

Corner(Backdrop, 20)

New("ImageLabel", {
    BackgroundTransparency = 1,
    Size = UDim2.fromScale(1, 1),
    Image = Config.Thumbnail,
    ScaleType = Enum.ScaleType.Crop,
    ImageTransparency = 0.45,
}, Backdrop)

-- the image is soft-blurred by stacking offset copies in two rings
for Ring = 1, 2 do
    for Step = 0, 7 do
        local Angle = Step / 8 * math.pi * 2 + Ring * 0.4
        local Radius = Ring * 7

        New("ImageLabel", {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, math.cos(Angle) * Radius, 0.5, math.sin(Angle) * Radius),
            Size = UDim2.new(1, 50, 1, 50),
            Image = Config.Thumbnail,
            ScaleType = Enum.ScaleType.Crop,
            ImageTransparency = 0.82,
        }, Backdrop)
    end
end

local Overlay = New("Frame", {
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
    BackgroundTransparency = 0.3,
    BorderSizePixel = 0,
}, Backdrop)

New("UIGradient", {
    Rotation = 90,
    Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.1),
        NumberSequenceKeypoint.new(1, 0.45),
    }),
}, Overlay)

-- accent tint in the corner for depth
local Tint = New("Frame", {
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.fromScale(1, 0),
    Size = UDim2.fromScale(0.7, 0.8),
    BackgroundColor3 = Accent,
    BackgroundTransparency = 0.88,
    BorderSizePixel = 0,
}, Backdrop)

New("UIGradient", {
    Rotation = 225,
    Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(1, 1),
    }),
}, Tint)

------------------------------------------------------------------
-- HEADER
------------------------------------------------------------------
local Header = New("Frame", {
    Name = "Header",
    Size = UDim2.new(1, 0, 0, 76),
    BackgroundTransparency = 1,
    Active = true,
    ZIndex = 5,
}, Main)

-- main icon
local Badge = New("Frame", {
    Position = UDim2.fromOffset(24, 15),
    Size = UDim2.fromOffset(46, 46),
    BackgroundColor3 = Ink,
    BackgroundTransparency = 0.2,
}, Header)

Corner(Badge, 23)
Stroke(Badge, Accent, 0.2, 1.5)

New("ImageLabel", {
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromScale(0.72, 0.72),
    Image = Config.Icon,
}, Badge)

Text(Header, Config.Name, 19, Fonts.Heavy, White, 82, 17)

Text(Header, Config.Sub .. "  ·  " .. Config.Version, 11, Fonts.Medium, Muted, 83, 41)

-- navigation pill
local NavItems = { "Main", "Discord", "Settings" } -- extra pages are added with Hub.AddPage
local NavW = 84

local Nav = Panel(Header, UDim2.fromOffset(#NavItems * NavW + 10, 44), UDim2.fromOffset(268, 16), 0.15, "Frame", 22)

local Indicator = New("Frame", {
    Position = UDim2.fromOffset(5, 5),
    Size = UDim2.fromOffset(NavW, 34),
    BackgroundColor3 = Accent,
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
}, Nav)

Corner(Indicator, 17)

New("UIGradient", {
    Color = ColorSequence.new(Config.Accent, Config.Accent2),
    Rotation = 20,
}, Indicator)

local NavButtons = {}

-- window dots (top right)
local Dots = New("Frame", {
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -22, 0, 27),
    Size = UDim2.fromOffset(0, 22),
    AutomaticSize = Enum.AutomaticSize.X,
    BackgroundTransparency = 1,
}, Header)

New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, Dots)

local function AddDot(Order, Color, Callback)
    local Hit = New("TextButton", {
        Size = UDim2.fromOffset(22, 22),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = Order,
    }, Dots)

    local Dot = New("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(12, 12),
        BackgroundColor3 = Color3.fromRGB(70, 70, 72),
        BorderSizePixel = 0,
    }, Hit)

    Corner(Dot, 6)

    Hit.MouseEnter:Connect(function()
        Tween(Dot, 0.2, { BackgroundColor3 = Color, Size = UDim2.fromOffset(14, 14) })
    end)

    Hit.MouseLeave:Connect(function()
        Tween(Dot, 0.2, { BackgroundColor3 = Color3.fromRGB(70, 70, 72), Size = UDim2.fromOffset(12, 12) })
    end)

    Hit.MouseButton1Click:Connect(Callback)
end

-- header divider
New("Frame", {
    Position = UDim2.new(0, 24, 1, -1),
    Size = UDim2.new(1, -48, 0, 1),
    BackgroundColor3 = White,
    BackgroundTransparency = 0.92,
    BorderSizePixel = 0,
}, Header)

------------------------------------------------------------------
-- PAGES
------------------------------------------------------------------
local PageHost = New("Frame", {
    Position = UDim2.fromOffset(24, 88),
    Size = UDim2.fromOffset(W - 48, H - 112),
    BackgroundTransparency = 1,
    ZIndex = 2,
}, Main)

local PageW, PageH = W - 48, H - 112
local Pages = {}
local Current

local function NewPage(Name)
    local Page = New("CanvasGroup", {
        Name = Name,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        GroupTransparency = 1,
        Visible = false,
    }, PageHost)

    Pages[Name] = Page

    return Page
end

local function Select(Name)
    if Current == Name then return end

    local Old = Pages[Current]
    local New_ = Pages[Name]
    local Index = table.find(NavItems, Name)

    Current = Name

    New_.Visible = true
    New_.GroupTransparency = 1
    New_.Position = UDim2.fromOffset(0, 18)

    Tween(New_, 0.5, { GroupTransparency = 0, Position = UDim2.new() })

    if Old then
        Tween(Old, 0.25, { GroupTransparency = 1 })

        task.delay(0.27, function()
            if Pages[Current] ~= Old then
                Old.Visible = false
            end
        end)
    end

    Tween(Indicator, 0.5, { Position = UDim2.fromOffset(5 + (Index - 1) * NavW, 5) }, Enum.EasingStyle.Back)

    for Key, Button in pairs(NavButtons) do
        Tween(Button, 0.25, { TextColor3 = Key == Name and Color3.fromRGB(10, 10, 10) or Muted })
    end
end

local function AddNavButton(Name)
    local Index = table.find(NavItems, Name)

    local Button = New("TextButton", {
        Position = UDim2.fromOffset(5 + (Index - 1) * NavW, 5),
        Size = UDim2.fromOffset(NavW, 34),
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        FontFace = Fonts.Bold,
        Text = Name,
        TextSize = 14,
        TextColor3 = Muted,
        ZIndex = 3,
    }, Nav)

    Button.MouseButton1Click:Connect(function()
        Select(Name)
    end)

    Button.MouseEnter:Connect(function()
        if Current ~= Name then
            Tween(Button, 0.2, { TextColor3 = White })
        end
    end)

    Button.MouseLeave:Connect(function()
        if Current ~= Name then
            Tween(Button, 0.2, { TextColor3 = Muted })
        end
    end)

    NavButtons[Name] = Button
end

for _, Name in ipairs(NavItems) do
    AddNavButton(Name)
end

-- adds a new page plus its button on the navigation pill; returns the page frame
local function AddPage(Name)
    if Pages[Name] then
        return Pages[Name]
    end

    local Page = NewPage(Name)

    table.insert(NavItems, Name)
    Tween(Nav, 0.4, { Size = UDim2.fromOffset(#NavItems * NavW + 10, 44) })
    AddNavButton(Name)

    return Page
end

------------------------------------------------------------------
-- CONTROL HELPERS
------------------------------------------------------------------
local function IsPress(Input)
    return Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch
end

local function IsMove(Input)
    return Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch
end

local function MakeSwitch(Parent, X, Y, Default, Callback)
    local Switch = { Value = false }

    local Track = New("Frame", {
        Position = UDim2.fromOffset(X, Y),
        Size = UDim2.fromOffset(40, 22),
        BackgroundColor3 = Color3.fromRGB(48, 48, 50),
    }, Parent)

    Corner(Track, 11)

    local Knob = New("Frame", {
        Position = UDim2.fromOffset(3, 3),
        Size = UDim2.fromOffset(16, 16),
        BackgroundColor3 = Color3.fromRGB(170, 170, 176),
    }, Track)

    Corner(Knob, 8)

    Switch.Track = Track

    Switch.Set = function(Value, Silent)
        Switch.Value = Value

        Tween(Track, 0.3, { BackgroundColor3 = Value and Accent or Color3.fromRGB(48, 48, 50) })
        Tween(Knob, 0.3, { Position = UDim2.fromOffset(Value and 21 or 3, 3), BackgroundColor3 = Value and Ink or Color3.fromRGB(170, 170, 176) }, Enum.EasingStyle.Back)

        if not Silent and Callback then
            task.spawn(Callback, Value)
        end
    end

    if Default then
        Switch.Set(true, true)
    end

    return Switch
end

local function AttachScrollbar(Scroller, Track)
    local Thumb = New("Frame", {
        Size = UDim2.new(1, 0, 0, 30),
        BackgroundColor3 = Accent,
        BackgroundTransparency = 0.2,
        BorderSizePixel = 0,
    }, Track)

    Corner(Thumb, 3)

    local function Update()
        local Canvas = Scroller.AbsoluteCanvasSize.Y
        local View = Scroller.AbsoluteWindowSize.Y
        local Length = Track.AbsoluteSize.Y

        if Canvas <= View + 1 or Length <= 0 then
            Track.Visible = false

            return
        end

        Track.Visible = true

        local Height = math.max(28, Length * View / Canvas)
        local Alpha = math.clamp(Scroller.CanvasPosition.Y / (Canvas - View), 0, 1)

        Thumb.Size = UDim2.new(1, 0, 0, Height)
        Thumb.Position = UDim2.fromOffset(0, (Length - Height) * Alpha)
    end

    Scroller:GetPropertyChangedSignal("CanvasPosition"):Connect(Update)
    Scroller:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(Update)
    Scroller:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(Update)
    Track:GetPropertyChangedSignal("AbsoluteSize"):Connect(Update)

    -- drag the thumb or click the track
    local Dragging = false

    local function Seek(Y)
        local Canvas = Scroller.AbsoluteCanvasSize.Y
        local View = Scroller.AbsoluteWindowSize.Y
        local Range = Track.AbsoluteSize.Y - Thumb.AbsoluteSize.Y

        if Range <= 0 then return end

        local Alpha = math.clamp((Y - Track.AbsolutePosition.Y - Thumb.AbsoluteSize.Y / 2) / Range, 0, 1)

        Scroller.CanvasPosition = Vector2.new(0, Alpha * (Canvas - View))
    end

    Track.InputBegan:Connect(function(Input)
        if not IsPress(Input) then return end

        Dragging = true
        Seek(Input.Position.Y)
        Tween(Thumb, 0.15, { BackgroundTransparency = 0 })
    end)

    table.insert(Conns, UserInputService.InputChanged:Connect(function(Input)
        if Dragging and IsMove(Input) then
            Seek(Input.Position.Y)
        end
    end))

    table.insert(Conns, UserInputService.InputEnded:Connect(function(Input)
        if Dragging and IsPress(Input) then
            Dragging = false
            Tween(Thumb, 0.2, { BackgroundTransparency = 0.2 })
        end
    end))

    Track.MouseEnter:Connect(function()
        Tween(Track, 0.2, { Size = UDim2.new(0, 6, Track.Size.Y.Scale, Track.Size.Y.Offset) })
    end)

    Track.MouseLeave:Connect(function()
        Tween(Track, 0.2, { Size = UDim2.new(0, 4, Track.Size.Y.Scale, Track.Size.Y.Offset) })
    end)

    task.defer(Update)
end

------------------------------------------------------------------
-- MAIN PAGE
------------------------------------------------------------------
local MainPage = NewPage("Main")
local LeftW = 472
local RightX = LeftW + 16
local RightW = PageW - RightX

-- profile card: avatar, name, stats
local Profile = Panel(MainPage, UDim2.fromOffset(LeftW, 108), UDim2.new(), 0.28, "Frame", 18)

local Avatar = New("ImageLabel", {
    Position = UDim2.fromOffset(16, 16),
    Size = UDim2.fromOffset(76, 76),
    BackgroundColor3 = Color3.fromRGB(34, 34, 34),
    Image = "",
}, Profile)

Corner(Avatar, 20)
Stroke(Avatar, Accent, 0.2, 2)

task.spawn(function()
    local Ok, Image = pcall(Players.GetUserThumbnailAsync, Players, LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)

    if Ok and Avatar.Parent then
        Avatar.Image = Image
    end
end)

local Status = New("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(1, -6, 1, -6),
    Size = UDim2.fromOffset(16, 16),
    BackgroundColor3 = Green,
}, Avatar)

Corner(Status, 8)
Stroke(Status, Ink, 0, 3)

Text(Profile, LocalPlayer.DisplayName, 20, Fonts.Heavy, White, 108, 17, { AutomaticSize = Enum.AutomaticSize.None, Size = UDim2.fromOffset(230, 22), TextTruncate = Enum.TextTruncate.AtEnd })
Text(Profile, "@" .. LocalPlayer.Name, 12, Fonts.Medium, Muted, 108, 42, { AutomaticSize = Enum.AutomaticSize.None, Size = UDim2.fromOffset(230, 14), TextTruncate = Enum.TextTruncate.AtEnd })

local Online = New("TextLabel", {
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -16, 0, 16),
    Size = UDim2.fromOffset(0, 24),
    AutomaticSize = Enum.AutomaticSize.X,
    BackgroundColor3 = Green,
    BackgroundTransparency = 0.85,
    FontFace = Fonts.Bold,
    Text = "ONLINE",
    TextSize = 11,
    TextColor3 = Green,
}, Profile)

Corner(Online, 12)
Pad(Online, 12, 12)

local Clock = Text(Profile, os.date("%I:%M %p"), 12, Fonts.Medium, Muted, 0, 46)
Clock.AnchorPoint = Vector2.new(1, 0)
Clock.Position = UDim2.new(1, -18, 0, 46)

local Stats = New("Frame", {
    Position = UDim2.fromOffset(108, 66),
    Size = UDim2.fromOffset(350, 26),
    BackgroundTransparency = 1,
}, Profile)

New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, Stats)

local function StatPill(Order)
    local Pill = New("TextLabel", {
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 26),
        BackgroundColor3 = White,
        BackgroundTransparency = 0.92,
        FontFace = Fonts.Bold,
        Text = "",
        TextSize = 12,
        TextColor3 = White,
        RichText = true,
        LayoutOrder = Order,
    }, Stats)

    Corner(Pill, 13)
    Stroke(Pill, White, 0.88)
    Pad(Pill, 12, 12)

    return Pill
end

local FpsPill, PingPill, PlayersPill = StatPill(1), StatPill(2), StatPill(3)

local function Fmt(Label, Value)
    return string.format('<font color="#A0A0A6">%s</font>  %s', Label, tostring(Value))
end

FpsPill.Text = Fmt("FPS", 60)
PingPill.Text = Fmt("PING", 0)
PlayersPill.Text = Fmt("PLAYERS", #Players:GetPlayers())

-- features header
Text(MainPage, "F E A T U R E S", 11, Fonts.Bold, Dim, 4, 122)

local Hint = Text(MainPage, "Scroll to see more  →", 11, Fonts.Medium, Dim, 0, 122)
Hint.AnchorPoint = Vector2.new(1, 0)
Hint.Position = UDim2.fromOffset(LeftW - 4, 122)

-- horizontal feature cards
local Row = New("ScrollingFrame", {
    Position = UDim2.fromOffset(0, 144),
    Size = UDim2.fromOffset(LeftW, PageH - 144),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.X,
    ScrollingDirection = Enum.ScrollingDirection.X,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = Accent,
    ScrollBarImageTransparency = 0.2,
    ElasticBehavior = Enum.ElasticBehavior.Always,
}, MainPage)

New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, Row)
Pad(Row, 0, 0, 4, 0)

local CardH = PageH - 144 - 18

local function FeatureCard(Info, Order)
    local Slot = New("Frame", {
        Size = UDim2.fromOffset(138, CardH),
        BackgroundTransparency = 1,
        LayoutOrder = Order,
    }, Row)

    local Card = Panel(Slot, UDim2.fromScale(1, 1), UDim2.new(), 0.25, "TextButton", 16)
    Card.Text = ""
    Card.AutoButtonColor = false

    local Ring = Glow(Card)

    local Tile = New("Frame", {
        Position = UDim2.fromOffset(14, 14),
        Size = UDim2.fromOffset(44, 44),
        BackgroundColor3 = Accent,
        BackgroundTransparency = 0.82,
    }, Card)

    Corner(Tile, 12)
    Stroke(Tile, Accent, 0.6)
    Icon(Tile, Info.Icon, 22, 11, 11, White)

    Text(Card, Info.Name, 15, Fonts.Bold, White, 14, 70, { AutomaticSize = Enum.AutomaticSize.None, Size = UDim2.fromOffset(110, 18), TextTruncate = Enum.TextTruncate.AtEnd })

    Text(Card, Info.Desc, 11, Fonts.Medium, Muted, 14, 92, {
        AutomaticSize = Enum.AutomaticSize.None,
        Size = UDim2.fromOffset(112, 44),
        TextWrapped = true,
        TextYAlignment = Enum.TextYAlignment.Top,
    })

    local State_ = Text(Card, "OFF", 11, Fonts.Bold, Dim, 62, CardH - 33)

    local Switch = MakeSwitch(Card, 14, CardH - 36, false, function(Value)
        State_.Text = Value and "ON" or "OFF"
        Tween(State_, 0.25, { TextColor3 = Value and Accent or Dim })
        Tween(Ring, 0.3, { Transparency = Value and 0.2 or 1 })
        Tween(Tile, 0.3, { BackgroundTransparency = Value and 0.55 or 0.82 })

        if Info.Callback then
            Info.Callback(Value)
        end

        Notify(Info.Name, Value and "Enabled" or "Disabled")
    end)

    Card.MouseEnter:Connect(function()
        Tween(Card, 0.3, { Position = UDim2.fromOffset(0, -4) })

        if not Switch.Value then
            Tween(Ring, 0.3, { Transparency = 0.65 })
        end
    end)

    Card.MouseLeave:Connect(function()
        Tween(Card, 0.3, { Position = UDim2.new() })

        if not Switch.Value then
            Tween(Ring, 0.3, { Transparency = 1 })
        end
    end)

    Card.MouseButton1Click:Connect(function()
        Switch.Set(not Switch.Value)
    end)
end

for Order, Info in ipairs(Features) do
    FeatureCard(Info, Order)
end

-- large vertical card (tabs + custom scrollbar)
local Side = Panel(MainPage, UDim2.fromOffset(RightW, PageH), UDim2.fromOffset(RightX, 0), 0.28, "Frame", 18)

Text(Side, "T A B S", 11, Fonts.Bold, Dim, 18, 16)

local Count = New("TextLabel", {
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -18, 0, 12),
    Size = UDim2.fromOffset(0, 20),
    AutomaticSize = Enum.AutomaticSize.X,
    BackgroundColor3 = Accent,
    BackgroundTransparency = 0.8,
    FontFace = Fonts.Bold,
    Text = tostring(#Tabs),
    TextSize = 11,
    TextColor3 = White,
}, Side)

Corner(Count, 10)
Pad(Count, 9, 9)

New("Frame", {
    Position = UDim2.fromOffset(16, 42),
    Size = UDim2.new(1, -32, 0, 1),
    BackgroundColor3 = White,
    BackgroundTransparency = 0.92,
    BorderSizePixel = 0,
}, Side)

local List = New("ScrollingFrame", {
    Position = UDim2.fromOffset(10, 52),
    Size = UDim2.new(1, -30, 1, -62),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollBarThickness = 0,
    ScrollBarImageTransparency = 1,
    ScrollingDirection = Enum.ScrollingDirection.Y,
    ElasticBehavior = Enum.ElasticBehavior.Always,
}, Side)

New("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, List)
Pad(List, 0, 0, 2, 4)

local ScrollTrack = New("Frame", {
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -9, 0, 56),
    Size = UDim2.new(0, 4, 1, -70),
    BackgroundColor3 = White,
    BackgroundTransparency = 0.92,
    BorderSizePixel = 0,
}, Side)

Corner(ScrollTrack, 2)
AttachScrollbar(List, ScrollTrack)

local ActiveTab, ActiveStroke

for Order, Info in ipairs(Tabs) do
    local Item = New("TextButton", {
        Size = UDim2.new(1, 0, 0, 62),
        BackgroundColor3 = White,
        BackgroundTransparency = 0.94,
        AutoButtonColor = false,
        Text = "",
        LayoutOrder = Order,
    }, List)

    Corner(Item, 14)

    local Rim_ = Stroke(Item, Accent, 1, 1.2)

    local Tile = New("Frame", {
        Position = UDim2.fromOffset(12, 13),
        Size = UDim2.fromOffset(36, 36),
        BackgroundColor3 = Accent,
        BackgroundTransparency = 0.85,
    }, Item)

    Corner(Tile, 10)
    Icon(Tile, Info.Icon, 18, 9, 9, White)

    Text(Item, Info.Name, 14, Fonts.Bold, White, 58, 12, { AutomaticSize = Enum.AutomaticSize.None, Size = UDim2.new(1, -92, 0, 16), TextTruncate = Enum.TextTruncate.AtEnd })
    Text(Item, Info.Desc, 11, Fonts.Medium, Muted, 58, 31, { AutomaticSize = Enum.AutomaticSize.None, Size = UDim2.new(1, -92, 0, 14), TextTruncate = Enum.TextTruncate.AtEnd })

    local Arrow = Icon(Item, "chevron-right", 16, 0, 0, Dim)
    Arrow.AnchorPoint = Vector2.new(1, 0.5)
    Arrow.Position = UDim2.new(1, -12, 0.5, 0)

    Item.MouseEnter:Connect(function()
        Tween(Item, 0.25, { BackgroundTransparency = 0.88 })
        Tween(Arrow, 0.25, { Position = UDim2.new(1, -8, 0.5, 0), ImageColor3 = White })
    end)

    Item.MouseLeave:Connect(function()
        Tween(Item, 0.25, { BackgroundTransparency = ActiveTab == Item and 0.86 or 0.94 })
        Tween(Arrow, 0.25, { Position = UDim2.new(1, -12, 0.5, 0), ImageColor3 = Dim })
    end)

    Item.MouseButton1Click:Connect(function()
        if ActiveStroke then
            Tween(ActiveStroke, 0.25, { Transparency = 1 })
            Tween(ActiveTab, 0.25, { BackgroundTransparency = 0.94 })
        end

        ActiveTab = Item
        ActiveStroke = Rim_
        Tween(Item, 0.25, { BackgroundTransparency = 0.86 })
        Tween(Rim_, 0.25, { Transparency = 0.3 })

        if Info.Callback then
            task.spawn(Info.Callback)
        end

        Notify(Info.Name, Info.Desc)
    end)
end

------------------------------------------------------------------
-- DISCORD PAGE
------------------------------------------------------------------
local DiscordPage = NewPage("Discord")

local Hero = Panel(DiscordPage, UDim2.fromOffset(PageW, 196), UDim2.new(), 0.28, "Frame", 20)

local HeroGlow = New("Frame", {
    Position = UDim2.fromOffset(34, 40),
    Size = UDim2.fromOffset(112, 112),
    BackgroundColor3 = Accent,
    BackgroundTransparency = 0.82,
}, Hero)

Corner(HeroGlow, 28)
Stroke(HeroGlow, Accent, 0.3, 1.5)
Icon(HeroGlow, "message-circle", 52, 30, 30, White)

Text(Hero, "C O M M U N I T Y", 11, Fonts.Bold, Accent, 174, 34)
Text(Hero, "Join the Zen Hub Discord", 26, Fonts.Heavy, White, 174, 52)

Text(Hero, "Get updates, support, giveaways and early access to new features.", 13, Fonts.Medium, Muted, 174, 90, {
    AutomaticSize = Enum.AutomaticSize.None,
    Size = UDim2.fromOffset(PageW - 210, 36),
    TextWrapped = true,
    TextYAlignment = Enum.TextYAlignment.Top,
})

local Invite = New("TextLabel", {
    Position = UDim2.fromOffset(174, 138),
    Size = UDim2.fromOffset(210, 38),
    BackgroundColor3 = White,
    BackgroundTransparency = 0.92,
    FontFace = Fonts.Medium,
    Text = Config.Discord,
    TextSize = 13,
    TextColor3 = White,
}, Hero)

Corner(Invite, 19)
Stroke(Invite, White, 0.86)

local Copy = New("TextButton", {
    Position = UDim2.fromOffset(394, 138),
    Size = UDim2.fromOffset(150, 38),
    BackgroundColor3 = White,
    AutoButtonColor = false,
    FontFace = Fonts.Heavy,
    Text = "COPY INVITE",
    TextSize = 13,
    TextColor3 = Color3.fromRGB(10, 10, 10),
}, Hero)

Corner(Copy, 19)

New("UIGradient", { Color = ColorSequence.new(Config.Accent, Config.Accent2), Rotation = 20 }, Copy)

local CopyScale = New("UIScale", { Scale = 1 }, Copy)

Copy.MouseEnter:Connect(function()
    Tween(CopyScale, 0.2, { Scale = 1.04 })
end)

Copy.MouseLeave:Connect(function()
    Tween(CopyScale, 0.2, { Scale = 1 })
end)

Copy.MouseButton1Down:Connect(function()
    Tween(CopyScale, 0.12, { Scale = 0.95 })
end)

Copy.MouseButton1Click:Connect(function()
    Tween(CopyScale, 0.25, { Scale = 1.04 }, Enum.EasingStyle.Back)

    local Link = Config.Discord

    if not string.find(Link, "^https?://") then
        Link = "https://" .. Link
    end

    local Ok = pcall(function()
        (setclipboard or toclipboard)(Link)
    end)

    Notify("Discord", Ok and "Invite link copied" or Link)
end)

local Small = {
    { "Updates", "New features every week", "tag" },
    { "Support", "Fast help from staff", "message-circle" },
    { "Giveaways", "Win premium and more", "crown" },
}

local SmallW = math.floor((PageW - 34) / 3)

for Index, Info in ipairs(Small) do
    local Card = Panel(DiscordPage, UDim2.fromOffset(SmallW, 136), UDim2.fromOffset((Index - 1) * (SmallW + 17), 212), 0.28, "Frame", 18)

    local Tile = New("Frame", {
        Position = UDim2.fromOffset(18, 18),
        Size = UDim2.fromOffset(44, 44),
        BackgroundColor3 = Accent,
        BackgroundTransparency = 0.82,
    }, Card)

    Corner(Tile, 12)
    Icon(Tile, Info[3], 22, 11, 11, White)
    Text(Card, Info[1], 17, Fonts.Bold, White, 18, 78)
    Text(Card, Info[2], 12, Fonts.Medium, Muted, 18, 102)
end

------------------------------------------------------------------
-- SETTINGS PAGE
------------------------------------------------------------------
local SettingsPage = NewPage("Settings")

local Rows = New("Frame", {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
}, SettingsPage)

New("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, Rows)

local function SettingRow(Order, Title, Desc)
    local Row_ = Panel(Rows, UDim2.new(1, 0, 0, 66), UDim2.new(), 0.28, "Frame", 16)
    Row_.LayoutOrder = Order

    Text(Row_, Title, 15, Fonts.Bold, White, 22, 14)
    Text(Row_, Desc, 12, Fonts.Medium, Muted, 22, 35)

    return Row_
end

-- show / hide the stats pills
local StatsRow = SettingRow(1, "Show Stats", "Display FPS, ping and player count on the profile card")

MakeSwitch(StatsRow, PageW - 62, 22, true, function(Value)
    Stats.Visible = Value
end)

-- interface scale slider
local ScaleRow = SettingRow(2, "Interface Scale", "Resize the whole hub")

local ScaleValue = Text(ScaleRow, "100%", 13, Fonts.Bold, White, 0, 24)
ScaleValue.AnchorPoint = Vector2.new(1, 0)
ScaleValue.Position = UDim2.new(1, -22, 0, 24)

local Hit = New("TextButton", {
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -80, 0.5, 0),
    Size = UDim2.fromOffset(200, 28),
    BackgroundTransparency = 1,
    Text = "",
    AutoButtonColor = false,
}, ScaleRow)

local SliderTrack = New("Frame", {
    AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.fromScale(0, 0.5),
    Size = UDim2.new(1, 0, 0, 6),
    BackgroundColor3 = Color3.fromRGB(48, 48, 50),
    BorderSizePixel = 0,
}, Hit)

Corner(SliderTrack, 3)

local SliderFill = New("Frame", {
    Size = UDim2.fromScale(0.75, 1),
    BackgroundColor3 = Accent,
    BorderSizePixel = 0,
}, SliderTrack)

Corner(SliderFill, 3)

local SliderKnob = New("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.75, 0.5),
    Size = UDim2.fromOffset(16, 16),
    BackgroundColor3 = White,
}, SliderTrack)

Corner(SliderKnob, 8)
Stroke(SliderKnob, Accent, 0.2, 2)

local function SetScale(Alpha)
    local Percent = 70 + math.floor(Alpha * 8 + 0.5) * 5
    Alpha = (Percent - 70) / 40

    ScaleValue.Text = Percent .. "%"
    Tween(SliderFill, 0.15, { Size = UDim2.fromScale(Alpha, 1) })
    Tween(SliderKnob, 0.15, { Position = UDim2.fromScale(Alpha, 0.5) })

    UserScale = Percent / 100
    Fit()
end

local Sliding = false

local function SlideTo(X)
    SetScale(math.clamp((X - Hit.AbsolutePosition.X) / Hit.AbsoluteSize.X, 0, 1))
end

Hit.InputBegan:Connect(function(Input)
    if not IsPress(Input) then return end

    Sliding = true
    SlideTo(Input.Position.X)
end)

table.insert(Conns, UserInputService.InputChanged:Connect(function(Input)
    if Sliding and IsMove(Input) then
        SlideTo(Input.Position.X)
    end
end))

table.insert(Conns, UserInputService.InputEnded:Connect(function(Input)
    if IsPress(Input) then
        Sliding = false
    end
end))

-- toggle key
local KeyRow = SettingRow(3, "Toggle Key", "Press this key to open or close the hub")

local KeyPill = New("TextLabel", {
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -22, 0.5, 0),
    Size = UDim2.fromOffset(0, 30),
    AutomaticSize = Enum.AutomaticSize.X,
    BackgroundColor3 = White,
    BackgroundTransparency = 0.9,
    FontFace = Fonts.Bold,
    Text = Config.ToggleKey.Name,
    TextSize = 13,
    TextColor3 = White,
}, KeyRow)

Corner(KeyPill, 10)
Stroke(KeyPill, White, 0.86)
Pad(KeyPill, 14, 14)

-- unload
local UnloadRow = SettingRow(4, "Unload Hub", "Completely remove Zen Hub from this session")

local Unload = New("TextButton", {
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -22, 0.5, 0),
    Size = UDim2.fromOffset(110, 32),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundTransparency = 0.8,
    AutoButtonColor = false,
    FontFace = Fonts.Bold,
    Text = "Unload",
    TextSize = 13,
    TextColor3 = Color3.fromRGB(235, 235, 235),
}, UnloadRow)

Corner(Unload, 16)
Stroke(Unload, Color3.fromRGB(255, 255, 255), 0.5)

Unload.MouseEnter:Connect(function()
    Tween(Unload, 0.2, { BackgroundTransparency = 0.6 })
end)

Unload.MouseLeave:Connect(function()
    Tween(Unload, 0.2, { BackgroundTransparency = 0.8 })
end)

------------------------------------------------------------------
-- NEW PAGE: Scripts
------------------------------------------------------------------
local ScriptsPage = AddPage("Scripts")

local Empty = Panel(ScriptsPage, UDim2.fromOffset(PageW, 196), UDim2.new(), 0.28, "Frame", 20)

local EmptyTile = New("Frame", {
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 36),
    Size = UDim2.fromOffset(64, 64),
    BackgroundColor3 = Accent,
    BackgroundTransparency = 0.85,
}, Empty)

Corner(EmptyTile, 18)
Stroke(EmptyTile, Accent, 0.5, 1.5)
Icon(EmptyTile, "sliders-horizontal", 30, 17, 17, White)

local EmptyTitle = Text(Empty, "New Page", 20, Fonts.Heavy, White, 0, 112, { AutomaticSize = Enum.AutomaticSize.None, Size = UDim2.new(1, 0, 0, 24), TextXAlignment = Enum.TextXAlignment.Center })
Text(Empty, "Add your own content here with Hub.AddPage(\"Name\")", 13, Fonts.Medium, Muted, 0, 144, { AutomaticSize = Enum.AutomaticSize.None, Size = UDim2.new(1, 0, 0, 18), TextXAlignment = Enum.TextXAlignment.Center })

------------------------------------------------------------------
-- OPEN / CLOSE, DRAG, TOGGLE BUBBLE
------------------------------------------------------------------
local function SetOpen(Open)
    if State.Open == Open then return end

    State.Open = Open

    if not Open then
        Home = Main.Position
    else
        Main.Visible = true
    end

    Tween(
        Main,
        0.55,
        { Position = Open and Home or Home + UDim2.fromScale(0, 1.3) },
        Enum.EasingStyle.Back,
        Open and Enum.EasingDirection.Out or Enum.EasingDirection.In
    )

    if not Open then
        task.delay(0.57, function()
            if not State.Open then
                Main.Visible = false
            end
        end)
    end
end

AddDot(1, Color3.fromRGB(190, 190, 190), function()
    SetOpen(false)
end)

AddDot(2, Color3.fromRGB(220, 220, 220), function()
    Home = UDim2.fromScale(0.5, 0.5)
    Tween(Main, 0.5, { Position = Home })
end)

AddDot(3, Color3.fromRGB(255, 255, 255), function()
    Hub.Destroy()
end)

-- drag the window by its header
local DragStart, DragOrigin

Header.InputBegan:Connect(function(Input)
    if not IsPress(Input) then return end

    DragOrigin = Input.Position
    DragStart = Main.Position
end)

table.insert(Conns, UserInputService.InputChanged:Connect(function(Input)
    if not DragOrigin or not IsMove(Input) then return end

    local Delta = Input.Position - DragOrigin

    Main.Position = UDim2.new(DragStart.X.Scale, DragStart.X.Offset + Delta.X, DragStart.Y.Scale, DragStart.Y.Offset + Delta.Y)
end))

table.insert(Conns, UserInputService.InputEnded:Connect(function(Input)
    if IsPress(Input) then
        DragOrigin = nil
    end
end))

-- floating bubble
local Bubble = New("ImageButton", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0, 56, 0, 110),
    Size = UDim2.fromOffset(56, 56),
    BackgroundColor3 = Ink,
    AutoButtonColor = false,
    Image = "",
    ZIndex = 10,
}, Gui)

Corner(Bubble, 28)

local BubbleStroke = Stroke(Bubble, Accent, 0.2, 1.5)

New("ImageLabel", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromScale(0.7, 0.7),
    BackgroundTransparency = 1,
    Image = Config.Icon,
    ZIndex = 11,
}, Bubble)

local BubbleScale = New("UIScale", { Scale = 1 }, Bubble)
local BubbleOrigin, BubbleStart, BubbleMoved, BubbleInput

local function ClampBubble(Position)
    local Screen = Gui.AbsoluteSize
    local Half = Bubble.AbsoluteSize / 2 + Vector2.new(8, 8)

    if Screen.X <= 0 then return Position end

    return UDim2.fromOffset(
        math.clamp(Position.X.Offset, Half.X, math.max(Half.X, Screen.X - Half.X)),
        math.clamp(Position.Y.Offset, Half.Y, math.max(Half.Y, Screen.Y - Half.Y))
    )
end

Bubble.InputBegan:Connect(function(Input)
    if not IsPress(Input) or BubbleInput then return end

    BubbleInput = Input
    BubbleOrigin = Input.Position
    BubbleStart = Bubble.Position
    BubbleMoved = false
    Tween(BubbleScale, 0.15, { Scale = 0.9 })
end)

table.insert(Conns, UserInputService.InputChanged:Connect(function(Input)
    if not BubbleOrigin or not IsMove(Input) then return end
    if Input.UserInputType == Enum.UserInputType.Touch and Input ~= BubbleInput then return end

    local Delta = Input.Position - BubbleOrigin

    if Delta.Magnitude > 6 then
        BubbleMoved = true
    end

    if BubbleMoved then
        Bubble.Position = ClampBubble(UDim2.fromOffset(BubbleStart.X.Offset + Delta.X, BubbleStart.Y.Offset + Delta.Y))
    end
end))

table.insert(Conns, UserInputService.InputEnded:Connect(function(Input)
    if not BubbleOrigin or not IsPress(Input) then return end
    if Input.UserInputType == Enum.UserInputType.Touch and Input ~= BubbleInput then return end

    BubbleOrigin = nil
    BubbleInput = nil
    Tween(BubbleScale, 0.2, { Scale = 1 }, Enum.EasingStyle.Back)

    if not BubbleMoved then
        SetOpen(not State.Open)
    end
end))

table.insert(Conns, UserInputService.InputBegan:Connect(function(Input, Processed)
    if Processed then return end

    if Input.KeyCode == Config.ToggleKey then
        SetOpen(not State.Open)
    end
end))

------------------------------------------------------------------
-- LIVE UPDATES
------------------------------------------------------------------
local Frames, Elapsed = 0, 0

table.insert(Conns, RunService.Heartbeat:Connect(function(Dt)
    if State.Open then
        RimGradient.Rotation = (os.clock() * 55) % 360
    end

    Frames += 1
    Elapsed += Dt

    if Elapsed < 0.5 then return end

    if Stats.Visible and State.Open then
        local Latency = 0

        pcall(function()
            Latency = math.floor(LocalPlayer:GetNetworkPing() * 2000)
        end)

        FpsPill.Text = Fmt("FPS", math.floor(Frames / Elapsed + 0.5))
        PingPill.Text = Fmt("PING", Latency)
        PlayersPill.Text = Fmt("PLAYERS", #Players:GetPlayers())
    end

    Clock.Text = os.date("%I:%M %p")
    Frames, Elapsed = 0, 0
end))

------------------------------------------------------------------
-- PUBLIC API
------------------------------------------------------------------
Hub.Notify = Notify
Hub.SetOpen = SetOpen
Hub.Select = Select
Hub.AddPage = AddPage

Hub.Destroy = function()
    for _, Connection in ipairs(Conns) do
        Connection:Disconnect()
    end

    Gui:Destroy()
end

Unload.MouseButton1Click:Connect(Hub.Destroy)

------------------------------------------------------------------
-- START
------------------------------------------------------------------
Select("Main")
SetOpen(true)
task.delay(0.7, function()
    Notify(Config.Name, "Welcome back, " .. LocalPlayer.DisplayName)
end)

return Hub
