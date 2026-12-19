local Players: Players = game:GetService("Players")
local TweenService: TweenService = game:GetService("TweenService")
local RunService: RunService = game:GetService("RunService")
local UserInputService: UserInputService = game:GetService("UserInputService")
local CoreGui: CoreGui = game:GetService("CoreGui")
local InsertService: InsertService = game:GetService("InsertService")
local HttpService: HttpService = game:GetService("HttpService")

local NightZSettings = {
    Logo = "rbxassetid://112912821686427",
    Glow = "rbxassetid://127417757716538",
    Topo = "rbxassetid://112912821686427",
    DevicePath = "YinZ/Device.json",
    Size = Vector2.new(960, 660),
    Accent = Color3.fromRGB(255, 255, 255),
    AccentDeep = Color3.fromRGB(38, 38, 42),
    OnAccent = Color3.fromRGB(10, 10, 12),
    Surface = Color3.fromRGB(30, 28, 36),
    Black = Color3.fromRGB(19, 19, 21),
    White = Color3.fromRGB(250, 250, 250),
    Muted = Color3.fromRGB(165, 165, 172),
    FrontSign = -1,
    SideSign = 1,
    NoGethui = false,
    Folder = "YinZ",
    ToggleKey = Enum.KeyCode.RightControl,
    Icons = {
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
        ["arrow-left"] = "rbxassetid://107407814139868",
        ["chevron-right"] = "rbxassetid://122935920580153",
        ["user"] = "rbxassetid://111882894665866",
    },
    Fonts = {
        Heavy = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy),
        Bold = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold),
        Medium = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium),
    },
    Poses = {
        Home = { Yaw = 28, Pitch = 4, Distance = 4.6, Fov = 17, Lift = 0.07, Shift = 0 },
        Page = { Yaw = 28, Pitch = 10, Distance = 3, Fov = 17, Lift = 0, Shift = 0 },
        About = { Yaw = 84, Pitch = 3, Distance = 2.4, Fov = 17, Lift = 0, Shift = -130 },
        Intro = { Yaw = 90, Pitch = 2, Distance = 2.5, Fov = 17, Lift = 0.02, Shift = 0 },
        IntroNear = { Yaw = 90, Pitch = 3, Distance = 2.2, Fov = 17, Lift = 0.02, Shift = 0 },
    },
    IntroWipe = 2.8,
    IntroHold = 0.9,
    IntroReveal = 2,
    Dim = { Home = 1, Page = 0.72, Tab = 0.36, About = 0.86 },
    Scale = 0.8,
    GhostY = 186,
    BadgeTilt = 29,
    BadgeSpin = 90,
    CarParts = {
        { Name = "Carbon1", Mesh = "rbxassetid://96885118544362", Size = Vector3.new(5.1137, 1.0817, 2.0712), Position = Vector3.new(0.0452, 0.5830, -0.0000) },
        { Name = "Cover1", Mesh = "rbxassetid://128815395666130", Size = Vector3.new(3.6145, 0.5400, 2.0300), Position = Vector3.new(0.0000, 0.3700, 0.0000) },
        { Name = "Dash1", Mesh = "rbxassetid://111741507523362", Size = Vector3.new(0.0120, 0.0420, 1.0013), Position = Vector3.new(-0.9500, 0.8150, 0.0000) },
        { Name = "Glass1", Mesh = "rbxassetid://116142228796539", Size = Vector3.new(3.7597, 0.6063, 1.5593), Position = Vector3.new(-0.0500, 0.7912, 0.0000) },
        { Name = "GlossBlack1", Mesh = "rbxassetid://82937876311316", Size = Vector3.new(4.3215, 0.9579, 2.0071), Position = Vector3.new(0.3758, 0.5739, 0.0000) },
        { Name = "Glow1", Mesh = "rbxassetid://76291700910901", Size = Vector3.new(0.7128, 0.5886, 1.8855), Position = Vector3.new(-1.9336, 0.5589, -0.0000) },
        { Name = "Gun1", Mesh = "rbxassetid://78144924814802", Size = Vector3.new(3.6207, 0.6007, 1.9900), Position = Vector3.new(0.0000, 0.3700, 0.0000) },
        { Name = "Light1", Mesh = "rbxassetid://94558931971558", Size = Vector3.new(0.6913, 0.5621, 1.8365), Position = Vector3.new(-1.9250, 0.5478, -0.0000) },
        { Name = "Logo1", Mesh = "rbxassetid://85676145000940", Size = Vector3.new(0.1310, 0.0731, 0.1500), Position = Vector3.new(-2.2019, 0.6127, 0.0000) },
        { Name = "Paint1", Mesh = "rbxassetid://72456424034231", Size = Vector3.new(1.8256, 0.7764, 2.0420), Position = Vector3.new(1.5063, 0.5218, 0.0000) },
        { Name = "Paint2", Mesh = "rbxassetid://108194475163777", Size = Vector3.new(1.3975, 0.7281, 2.0420), Position = Vector3.new(-1.6946, 0.4548, 0.0000) },
        { Name = "Paint3", Mesh = "rbxassetid://70715501449707", Size = Vector3.new(1.6095, 0.7205, 2.0219), Position = Vector3.new(-0.1985, 0.4863, -0.0000) },
        { Name = "Tail1", Mesh = "rbxassetid://87090353621085", Size = Vector3.new(0.4425, 0.5206, 1.7966), Position = Vector3.new(2.2994, 0.6160, 0.0000) },
        { Name = "TailGlow1", Mesh = "rbxassetid://97875385361027", Size = Vector3.new(0.5050, 0.5831, 1.8586), Position = Vector3.new(2.2992, 0.6162, 0.0000) },
        { Name = "Text1", Mesh = "rbxassetid://123692243246315", Size = Vector3.new(0.0040, 0.0456, 0.1971), Position = Vector3.new(2.5040, 0.5263, -0.0015) },
        { Name = "Tire1", Mesh = "rbxassetid://75032771680899", Size = Vector3.new(3.7600, 0.7400, 2.0080), Position = Vector3.new(0.0000, 0.3700, 0.0000) },
        { Name = "Trim1", Mesh = "rbxassetid://104420356737513", Size = Vector3.new(4.6220, 1.0530, 2.0414), Position = Vector3.new(0.2910, 0.5235, 0.0000) },
    },
    TabTurn = 14,
    SlideTime = 1.05,
    SlideDrop = 34,
    Looks = {
        { Prefix = "TailGlow", Color = Color3.fromRGB(255, 255, 255), Transparency = 0.8 },
        { Prefix = "Glow", Color = Color3.fromRGB(255, 255, 255), Transparency = 0.82 },
        { Prefix = "Tail", Color = Color3.fromRGB(255, 255, 255), Transparency = 0 },
        { Prefix = "Light", Color = Color3.fromRGB(255, 255, 255), Transparency = 0 },
        { Prefix = "Dash", Color = Color3.fromRGB(255, 255, 255), Transparency = 0 },
        { Prefix = "Text", Color = Color3.fromRGB(255, 255, 255), Transparency = 0 },
        { Prefix = "Paint", Color = Color3.fromRGB(255, 255, 255), Transparency = 0 },
        { Prefix = "Trim", Color = Color3.fromRGB(255, 255, 255), Transparency = 0 },
        { Prefix = "GlossBlack", Color = Color3.fromRGB(255, 255, 255), Transparency = 0 },
        { Prefix = "Carbon", Color = Color3.fromRGB(255, 255, 255), Transparency = 0 },
    },
}

local NightZ = {}
local InstanceUtility = {}
local CardUtility = {}
local CarUtility = {}
local CameraUtility = {}
local PageUtility = {}
local TabUtility = {}
local ControlUtility = {}
local SectionUtility = {}
local WindowUtility = {}
local IntroUtility = {}
local DeviceUtility = {}
local LanguageUtility = { Dropdowns = setmetatable({}, { __mode = "k" }) }
local ConfigUtility = {}
local SearchUtility = {}

InstanceUtility.Junk = function()
    local Chars = {}

    for index = 1, math.random(8, 14) do
        Chars[index] = string.char(if math.random() < 0.5 then math.random(65, 90) else math.random(97, 122))
    end

    return table.concat(Chars)
end

InstanceUtility.Create = function(ClassName: string, Properties: { [string]: any }, Parent: Instance?)
    local Object = Instance.new(ClassName)

    for Name, Value in pairs(Properties) do
        Object[Name] = Value
    end

    if not Properties.Name or ClassName == "ScreenGui" then
        Object.Name = InstanceUtility.Junk()
    end

    Object.Parent = Parent

    return Object
end

InstanceUtility.Tween = function(Object: Instance, Time: number, Goal: { [string]: any })
    TweenService:Create(Object, TweenInfo.new(Time, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), Goal):Play()
end

InstanceUtility.Slide = function(Object: Instance, Goal: { [string]: any })
    TweenService:Create(Object, TweenInfo.new(NightZSettings.SlideTime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), Goal):Play()
end

InstanceUtility.Text = function(Parent: Instance, Text: string, Size: number, FontFace: Font, Color: Color3, Position: UDim2)
    return InstanceUtility.Create("TextLabel", {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Position = Position,
        FontFace = FontFace,
        Text = Text,
        TextSize = Size,
        TextColor3 = Color,
        TextXAlignment = Enum.TextXAlignment.Left,
        RichText = true,
    }, Parent)
end

InstanceUtility.Icon = function(Parent: Instance, Name: string, Size: number, Position: UDim2, Color: Color3)
    return InstanceUtility.Create("ImageLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(Size, Size),
        Position = Position,
        Image = NightZSettings.Icons[Name] or "",
        ImageColor3 = Color,
    }, Parent)
end

InstanceUtility.GetHost = function(NoGethui: boolean?)
    if not NoGethui and not NightZSettings.NoGethui and typeof(gethui) == "function" then
        local ok, Host = pcall(gethui)
        if ok and Host then return Host end
    end

    local ok = pcall(function()
        return CoreGui.Name
    end)
    if ok then return CoreGui end

    return Players.LocalPlayer:WaitForChild("PlayerGui")
end

-- black / white smooth gradient used on cards, sections and rows
CardUtility.Gradient = function(Target: Instance, Light: number, Rotation: number)
    return InstanceUtility.Create("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(Light, Light, Light + 6)),
            ColorSequenceKeypoint.new(0.45, Color3.fromRGB(Light * 0.45, Light * 0.45, Light * 0.45 + 3)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 8, 9)),
        }),
        Rotation = Rotation,
    }, Target)
end

CardUtility.Create = function(Parent: Instance, Size: UDim2, Position: UDim2)
    local Card = InstanceUtility.Create("TextButton", {
        Size = Size,
        Position = Position,
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0,
        AutoButtonColor = false,
        Text = "",
    }, Parent)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 12) }, Card)

    local Fade = CardUtility.Gradient(Card, 70, 40)

    local Stroke = InstanceUtility.Create("UIStroke", {
        Color = Color3.new(1, 1, 1),
        Transparency = 0.92,
        Thickness = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, Card)

    Card.MouseEnter:Connect(function()
        InstanceUtility.Tween(Fade, 0.35, { Rotation = 75 })
        InstanceUtility.Tween(Stroke, 0.2, { Transparency = 0.78 })
    end)

    Card.MouseLeave:Connect(function()
        InstanceUtility.Tween(Fade, 0.35, { Rotation = 40 })
        InstanceUtility.Tween(Stroke, 0.2, { Transparency = 0.92 })
    end)

    return Card
end

CardUtility.Tile = function(Card: Instance, Icon: string, Position: UDim2)
    local Tile = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(42, 42),
        Position = Position,
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.93,
    }, Card)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 10) }, Tile)
    InstanceUtility.Create("UIStroke", { Color = Color3.fromRGB(255, 255, 255), Transparency = 0.9 }, Tile)
    InstanceUtility.Icon(Tile, Icon, 22, UDim2.fromOffset(10, 10), NightZSettings.White)

    return Tile
end

CarUtility.GetLook = function(Part: BasePart)
    for _, Look in ipairs(NightZSettings.Looks) do
        if string.sub(Part.Name, 1, #Look.Prefix) == Look.Prefix then return Look end
    end
end

CarUtility.Paint = function(Part: BasePart)
    local Look = CarUtility.GetLook(Part)

    -- Ghost-white car: every part is white Neon, body parts are see-through so baked mesh colors show less
    Part.Color = Look and Look.Color or Color3.new(1, 1, 1)
    Part.Material = Enum.Material.Neon
    Part.Transparency = Look and Look.Transparency or 0.3
    Part.Anchored = true
    Part.CastShadow = false
end

CarUtility.AddBadge = function(Model: Model, Info: { [string]: any })
    local Plate = InstanceUtility.Create("Part", {
        Name = "Badge",
        Size = Vector3.new(0.125, 0.002, 0.125),
        CFrame = CFrame.new(Info.Position + Vector3.new(0, 0.006, 0)) * CFrame.Angles(0, 0, math.rad(NightZSettings.BadgeTilt)) * CFrame.Angles(0, math.rad(NightZSettings.BadgeSpin), 0),
        Transparency = 1,
        Anchored = true,
        CastShadow = false,
    }, Model)

    InstanceUtility.Create("Decal", { Face = Enum.NormalId.Top, Texture = NightZSettings.Logo }, Plate)
end

CarUtility.Build = function(Model: Model, Info: { [string]: any })
    local ok, Part = pcall(function()
        return InsertService:CreateMeshPartAsync(Info.Mesh, Enum.CollisionFidelity.Box, Enum.RenderFidelity.Performance)
    end)
    if not ok then return end

    Part.Name = Info.Name
    Part.Size = Info.Size
    Part.CFrame = CFrame.new(Info.Position)
    CarUtility.Paint(Part)
    Part.Parent = Model

    if string.sub(Info.Name, 1, 4) ~= "Logo" then return end

    CarUtility.AddBadge(Model, Info)
end

CarUtility.Load = function(Window: { [string]: any })
    local Model = Instance.new("Model")
    local left = #NightZSettings.CarParts
    local start = os.clock()

    for _, Info in ipairs(NightZSettings.CarParts) do
        task.spawn(function()
            CarUtility.Build(Model, Info)
            left -= 1
        end)
    end

    while left > 0 and os.clock() - start < 25 do
        task.wait(0.1)
    end

    if #Model:GetChildren() == 0 then return end

    Model.Parent = Window.Viewport

    local cf, size = Model:GetBoundingBox()
    local front = size.X > size.Z and cf.XVector or cf.ZVector

    Window.Car = {
        Model = Model,
        Center = cf.Position,
        Length = math.max(size.X, size.Z),
        Front = front * NightZSettings.FrontSign,
        Up = cf.YVector,
        Side = front:Cross(cf.YVector) * NightZSettings.SideSign * NightZSettings.FrontSign,
    }
end

CameraUtility.Copy = function(Pose: { [string]: number })
    local out = {}

    for Name, Value in pairs(Pose) do
        out[Name] = Value
    end

    return out
end

CameraUtility.Go = function(Window: { [string]: any }, Queue: { { [string]: number } })
    Window.Queue = Queue
    Window.Goal = table.remove(Queue, 1)
    Window.Speed = 1.5
end

CameraUtility.GetGap = function(Window: { [string]: any })
    local Pose = Window.Pose
    local Goal = Window.Goal

    return math.abs(Pose.Yaw - Goal.Yaw) / 60 + math.abs(Pose.Pitch - Goal.Pitch) / 40 + math.abs(Pose.Distance - Goal.Distance)
end

CameraUtility.Step = function(Window: { [string]: any }, dt: number)
    local Car = Window.Car
    if not Car then return end

    local Pose = Window.Pose
    local Goal = Window.Goal
    local moving = #Window.Queue > 0

    for Name, Value in pairs(Goal) do
        moving = moving or math.abs(Pose[Name] - Value) > 0.01
    end

    Window.Viewport.Visible = not Window.Lite and Window.Open ~= false and not Window.Sliding
    if Window.Lite then return end
    if not moving and Window.Settled == Goal then return end

    Window.Settled = if moving then nil else Goal
    Window.Speed = math.min(7, Window.Speed + dt * 9)

    local k = 1 - math.exp(-dt * Window.Speed)

    for Name, Value in pairs(Goal) do
        Pose[Name] = Pose[Name] + (Value - Pose[Name]) * k
    end

    if #Window.Queue > 0 and CameraUtility.GetGap(Window) < 0.12 then
        Window.Goal = table.remove(Window.Queue, 1)
        Window.Speed = 1.5
    end

    local yaw = math.rad(Pose.Yaw)
    local pitch = math.rad(Pose.Pitch)
    local dir = Car.Front * math.sin(yaw) * math.cos(pitch) + Car.Side * math.cos(yaw) * math.cos(pitch) + Car.Up * math.sin(pitch)
    local target = Car.Center + Car.Up * Pose.Lift * Car.Length
    local up = Pose.Pitch > 75 and Car.Front or Car.Up

    Window.Camera.FieldOfView = Pose.Fov
    Window.Camera.CFrame = CFrame.lookAt(target + dir * Pose.Distance * Car.Length, target, up)
    Window.Viewport.Position = UDim2.fromOffset(Pose.Shift, 0)
end

PageUtility.GetSlot = function(Name: string)
    if Name == "Home" then return 0 end
    if Name == "Page" then return 1 end
    if Name == "About" then return 3 end

    return 2
end

PageUtility.Create = function(Window: { [string]: any }, Name: string)
    local Page = InstanceUtility.Create("Frame", {
        Name = Name,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(PageUtility.GetSlot(Name), 0),
        BackgroundTransparency = 1,
    }, Window.Layout)

    Window.Pages[Name] = Page

    return Page
end



PageUtility.GetPose = function(Window: { [string]: any }, Name: string)
    local Poses = NightZSettings.Poses
    local Tab = Window.TabByPage[Name]
    if not Tab and Name ~= "Page" then return Poses[Name] end

    local Pose = CameraUtility.Copy(Poses.Page)
    local step = 180 / math.max(1, #Window.Tabs)

    Pose.Yaw = Poses.Page.Yaw + step * ((Tab and Tab.Index or Window.Hover) - 1) + (Tab and NightZSettings.TabTurn or 0)

    return Pose
end

PageUtility.Show = function(Window: { [string]: any }, Name: string)
    if Window.Current == Name then return end

    local New = Window.Pages[Name]
    local Section = Window.TabByPage[Name] and "Page" or Name

    for _, Tab in ipairs(Window.Tabs) do
        Tab.Page.Visible = Tab.Page == New or Tab.PageName == Window.Current
    end

    local Old = Window.Pages[Window.Current]

    CameraUtility.Go(Window, { PageUtility.GetPose(Window, Name) })
    Window.Current = Name

    New.Position = UDim2.new(PageUtility.GetSlot(Name), 0, 0, NightZSettings.SlideDrop)
    InstanceUtility.Slide(New, { Position = UDim2.fromScale(PageUtility.GetSlot(Name), 0) })
    InstanceUtility.Slide(Old, { Position = UDim2.new(PageUtility.GetSlot(Old.Name), 0, 0, NightZSettings.SlideDrop) })
    InstanceUtility.Slide(Window.Layout, { Position = UDim2.fromScale(-PageUtility.GetSlot(Name), 0) })

    if Window.TabByPage[Old.Name] and PageUtility.GetSlot(Old.Name) == PageUtility.GetSlot(Name) then
        Old.Visible = false
    end

    task.delay(0.6, function()
        if Window.TabByPage[Old.Name] and Window.Current ~= Old.Name then
            Old.Visible = false
        end
    end)
    InstanceUtility.Tween(Window.Dim, 0.45, { BackgroundTransparency = NightZSettings.Dim[Name] or NightZSettings.Dim.Tab })
    InstanceUtility.Tween(Window.Ghost, 0.45, { TextTransparency = Name == "Home" and 0.74 or 1 })
    InstanceUtility.Tween(Window.GlowImage, 0.45, { GroupTransparency = Name == "Home" and 0.35 or 0.6 })

    for Key, Button in pairs(Window.NavButtons) do
        InstanceUtility.Tween(Button, 0.3, { TextColor3 = Key == Section and NightZSettings.White or Color3.fromRGB(186, 184, 204) })
    end

    for _, Tab in ipairs(Window.Tabs) do
        if Tab.SideItem then
            TabUtility.PaintSide(Window, Tab, false)
        end
    end

    InstanceUtility.Slide(Window.SidePanel, { Position = Name == "About" and UDim2.fromOffset(-260, 118) or UDim2.fromOffset(30, 118) })

    WindowUtility.MovePill(Window, Section)
end

PageUtility.BuildHome = function(Window: { [string]: any }, Config: { [string]: any })
    local Page = PageUtility.Create(Window, "Home")
    local Fonts = NightZSettings.Fonts

    local Me = Players.LocalPlayer
    local Avatar = InstanceUtility.Create("ImageLabel", {
        Position = UDim2.fromOffset(276, 122),
        Size = UDim2.fromOffset(68, 68),
        BackgroundColor3 = Color3.fromRGB(60, 56, 70),
        BackgroundTransparency = 0.2,
        Image = "",
    }, Page)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Avatar)
    InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = 0.8, Thickness = 1.5 }, Avatar)

    task.spawn(function()
        local ok, Image = pcall(Players.GetUserThumbnailAsync, Players, Me.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)

        if ok and Avatar.Parent then
            Avatar.Image = Image
        end
    end)

    InstanceUtility.Text(Page, "Welcome, " .. Me.DisplayName, 30, Fonts.Heavy, NightZSettings.White, UDim2.fromOffset(360, 126))

    local Sun = InstanceUtility.Text(Page, "\u{2600}", 18, Fonts.Bold, Color3.fromRGB(255, 200, 70), UDim2.fromOffset(362, 168))
    local Clock = InstanceUtility.Text(Page, os.date("%I:%M:%S %p"), 15, Fonts.Medium, Color3.fromRGB(200, 198, 210), UDim2.fromOffset(388, 170))

    task.spawn(function()
        while Window.Gui and Window.Gui.Parent do
            Clock.Text = os.date("%I:%M:%S %p")
            task.wait(1)
        end
    end)

    InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(40, 3),
        Position = UDim2.fromOffset(276, 216),
        BackgroundColor3 = NightZSettings.Accent,
        BorderSizePixel = 0,
    }, Page)

    InstanceUtility.Text(Page, '<font color="#FFFFFF">BEST</font>  ROBLOX SCRIPT IN  <font color="#FFFFFF">2026</font>', 15, Fonts.Bold, Color3.fromRGB(205, 205, 210), UDim2.fromOffset(328, 208))

    Window.Quick = InstanceUtility.Create("ScrollingFrame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(36, 514),
        Size = UDim2.fromOffset(888, 104),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.X,
        ScrollingDirection = Enum.ScrollingDirection.X,
        ScrollBarThickness = 0,
        ScrollBarImageTransparency = 1,
        Visible = false,
    }, Page)

    InstanceUtility.Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, Window.Quick)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingTop = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) }, Window.Quick)

    local Panel = InstanceUtility.Create("Frame", {
        Name = "Sidebar",
        Position = UDim2.fromOffset(30, 118),
        Size = UDim2.fromOffset(216, 508),
        BackgroundColor3 = NightZSettings.Surface,
        BackgroundTransparency = 0.2,
        ZIndex = 6,
    }, Window.Main)

    Window.SidePanel = Panel

    Panel.BackgroundTransparency = 0.04
    Panel.ClipsDescendants = true

    -- black to white wave background (dark at the bottom left, light at the top right)
    InstanceUtility.Create("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(12, 12, 14)),
            ColorSequenceKeypoint.new(0.6, Color3.fromRGB(30, 30, 33)),
            ColorSequenceKeypoint.new(0.84, Color3.fromRGB(110, 110, 116)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(246, 246, 249)),
        }),
        Rotation = -62,
    }, Panel)

    for Index, Wave in ipairs({
        { 0.9, UDim2.fromOffset(330, 230), UDim2.fromOffset(-40, -70), -32, 0.9 },
        { 0.8, UDim2.fromOffset(360, 250), UDim2.fromOffset(-110, -20), -28, 0.93 },
        { 0.5, UDim2.fromOffset(380, 260), UDim2.fromOffset(-160, 70), -24, 0.95 },
    }) do
        local Layer = InstanceUtility.Create("Frame", {
            Size = Wave[2],
            Position = Wave[3],
            Rotation = Wave[4],
            BackgroundColor3 = Color3.new(1, 1, 1),
            BackgroundTransparency = Wave[5],
            BorderSizePixel = 0,
        }, Panel)

        InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0.5, 0) }, Layer)
    end

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 14) }, Panel)
    InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = 0.92, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Panel)
    InstanceUtility.Icon(Panel, "sliders-horizontal", 16, UDim2.fromOffset(18, 15), Color3.fromRGB(225, 225, 232))
    InstanceUtility.Text(Panel, "Elements", 14, Fonts.Medium, Color3.fromRGB(225, 225, 232), UDim2.fromOffset(44, 14))

    Window.Sidebar = InstanceUtility.Create("ScrollingFrame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(8, 42),
        Size = UDim2.fromOffset(200, 396),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 0,
        ScrollBarImageTransparency = 1,
    }, Panel)

    InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, Window.Sidebar)

    -- user footer: avatar, display name and @username
    local Me2 = Players.LocalPlayer
    local Footer = InstanceUtility.Create("Frame", {
        Position = UDim2.new(0, 0, 1, -62),
        Size = UDim2.new(1, 0, 0, 62),
        BackgroundColor3 = Color3.fromRGB(20, 19, 25),
        BackgroundTransparency = 0.3,
        BorderSizePixel = 0,
        ZIndex = 7,
    }, Panel)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 14) }, Footer)

    local FootAvatar = InstanceUtility.Create("ImageLabel", {
        Position = UDim2.fromOffset(14, 11),
        Size = UDim2.fromOffset(40, 40),
        BackgroundColor3 = Color3.fromRGB(60, 56, 70),
        Image = "",
        ZIndex = 8,
    }, Footer)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, FootAvatar)

    task.spawn(function()
        local ok, Image = pcall(Players.GetUserThumbnailAsync, Players, Me2.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)

        if ok and FootAvatar.Parent then
            FootAvatar.Image = Image
        end
    end)

    local FootName = InstanceUtility.Text(Footer, Me2.DisplayName, 14, Fonts.Bold, NightZSettings.White, UDim2.fromOffset(64, 12))
    local FootUser = InstanceUtility.Text(Footer, "@" .. Me2.Name, 12, Fonts.Medium, Color3.fromRGB(165, 163, 178), UDim2.fromOffset(64, 31))
    FootName.ZIndex = 8
    FootUser.ZIndex = 8
    FootName.TextTruncate = Enum.TextTruncate.AtEnd
    FootName.AutomaticSize = Enum.AutomaticSize.None
    FootName.Size = UDim2.fromOffset(130, 16)
    FootUser.TextTruncate = Enum.TextTruncate.AtEnd
    FootUser.AutomaticSize = Enum.AutomaticSize.None
    FootUser.Size = UDim2.fromOffset(130, 14)

    -- right panel: quick info and Discord invite
    local Link = Config.Discord or "https://discord.gg/rkraCFBn4G"
    if not string.find(Link, "^https?://") then
        Link = "https://" .. Link
    end

    local Info = InstanceUtility.Create("Frame", {
        Position = UDim2.fromOffset(714, 118),
        Size = UDim2.fromOffset(216, 508),
        BackgroundColor3 = NightZSettings.Surface,
        BackgroundTransparency = 0.12,
    }, Page)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 14) }, Info)
    InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = 0.92, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Info)
    InstanceUtility.Text(Info, "I N F O", 11, Fonts.Bold, Color3.fromRGB(140, 140, 148), UDim2.fromOffset(20, 16))

    for Order, Row in ipairs({
        { "GAME", "Blox Fruits" },
        { "SEAS", "1  ·  2  ·  3" },
        { "PLAN", "Premium" },
        { "STATUS", "Active" },
    }) do
        local y = 46 + (Order - 1) * 56

        InstanceUtility.Text(Info, Row[1], 11, Fonts.Bold, Color3.fromRGB(125, 125, 133), UDim2.fromOffset(20, y))
        InstanceUtility.Text(Info, Row[2], 16, Fonts.Bold, NightZSettings.White, UDim2.fromOffset(20, y + 17))

        InstanceUtility.Create("Frame", {
            Position = UDim2.fromOffset(20, y + 46),
            Size = UDim2.new(1, -40, 0, 1),
            BackgroundColor3 = Color3.new(1, 1, 1),
            BackgroundTransparency = 0.94,
            BorderSizePixel = 0,
        }, Info)
    end

    local Discord = InstanceUtility.Create("TextButton", {
        Position = UDim2.new(0, 14, 1, -82),
        Size = UDim2.new(1, -28, 0, 68),
        BackgroundColor3 = Color3.new(1, 1, 1),
        AutoButtonColor = false,
        Text = "",
    }, Info)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 12) }, Discord)
    InstanceUtility.Text(Discord, "JOIN DISCORD", 15, Fonts.Heavy, NightZSettings.OnAccent, UDim2.fromOffset(16, 14))
    InstanceUtility.Text(Discord, "Tap to copy invite", 11, Fonts.Medium, Color3.fromRGB(80, 80, 88), UDim2.fromOffset(16, 38))
    InstanceUtility.Icon(Discord, "message-circle", 24, UDim2.new(1, -42, 0.5, -12), NightZSettings.OnAccent)

    Discord.MouseEnter:Connect(function()
        InstanceUtility.Tween(Discord, 0.15, { BackgroundColor3 = Color3.fromRGB(220, 220, 226) })
    end)

    Discord.MouseLeave:Connect(function()
        InstanceUtility.Tween(Discord, 0.15, { BackgroundColor3 = Color3.new(1, 1, 1) })
    end)

    Discord.MouseButton1Click:Connect(function()
        local ok = pcall(function()
            (setclipboard or toclipboard)(Link)
        end)

        WindowUtility.Notify(Window, { Title = "Discord", Content = ok and "Invite link copied" or Link })
    end)

    PageUtility.BuildBanner(Window, Page)
end

PageUtility.BuildBanner = function(Window: { [string]: any }, Page: Instance)
    local Fonts = NightZSettings.Fonts

    local Banner = InstanceUtility.Create("Frame", {
        Position = UDim2.fromOffset(266, 262),
        Size = UDim2.fromOffset(436, 196),
        BackgroundColor3 = NightZSettings.Surface,
        BackgroundTransparency = 0.25,
        ClipsDescendants = true,
        Visible = false,
    }, Page)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 30) }, Banner)

    local Stroke = InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 1.5 }, Banner)
    InstanceUtility.Create("UIGradient", {
        Color = ColorSequence.new(NightZSettings.Accent),
        Rotation = 20,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.2),
            NumberSequenceKeypoint.new(0.6, 0.95),
            NumberSequenceKeypoint.new(1, 0.6),
        }),
    }, Stroke)

    local Glyph = InstanceUtility.Text(Banner, "Z", 300, Fonts.Heavy, NightZSettings.Accent, UDim2.fromOffset(640, -70))
    Glyph.TextTransparency = 0.86

    InstanceUtility.Text(Banner, "B L O X   F R U I T S", 12, Fonts.Bold, NightZSettings.Accent, UDim2.fromOffset(34, 30))
    InstanceUtility.Text(Banner, "Everything. One Hub.", 38, Fonts.Heavy, NightZSettings.White, UDim2.fromOffset(32, 50))
    InstanceUtility.Text(Banner, "Farm  ·  Raid  ·  Sea Events  ·  Race V4  ·  Fruits", 15, Fonts.Medium, NightZSettings.Muted, UDim2.fromOffset(34, 100))

    local Chips = InstanceUtility.Create("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(32, 134),
        AutomaticSize = Enum.AutomaticSize.XY,
    }, Banner)

    InstanceUtility.Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, Chips)

    for Order, Label in ipairs({ "SEA 1 - 3", "AUTO SAVE", "PREMIUM" }) do
        local Chip = InstanceUtility.Create("TextLabel", {
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromOffset(0, 32),
            BackgroundColor3 = if Order == 3 then NightZSettings.Accent else Color3.new(1, 1, 1),
            BackgroundTransparency = if Order == 3 then 0.15 else 0.92,
            FontFace = Fonts.Bold,
            Text = Label,
            TextSize = 12,
            TextColor3 = if Order == 3 then NightZSettings.OnAccent else NightZSettings.White,
            LayoutOrder = Order,
        }, Chips)

        InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Chip)
        InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16) }, Chip)
    end

    Window.Banner = Banner
end

SearchUtility.GetPath = function(Holder: { [string]: any })
    local Path = {}
    local Node = Holder

    while Node do
        local Label = Node.Title or (Node.Pill and Node.Pill.Text) or (Node.PageName and Node.Name)

        if Label then
            table.insert(Path, 1, Label)
        end

        Node = Node.Parent
    end

    return table.concat(Path, "  >  ")
end

SearchUtility.Go = function(Window: { [string]: any }, Entry: { [string]: any })
    local Node = Entry.Holder
    local SubTab = nil

    while Node and not Node.PageName do
        if Node.Pill then
            SubTab = Node
        end

        Node = Node.Parent
    end

    if not Node then return end

    PageUtility.Show(Window, Node.PageName)

    if SubTab then
        TabUtility.Select(Node, SubTab)
    end

    task.delay(NightZSettings.SlideTime, function()
        local Container = SubTab and SubTab.Container or Node.Container
        local y = (Entry.Row.AbsolutePosition.Y - Container.AbsolutePosition.Y) / Window.Scale.Scale

        Container.CanvasPosition = Vector2.new(0, math.max(0, Container.CanvasPosition.Y + y - 130))
        Entry.Row.BackgroundColor3 = NightZSettings.Accent
        Entry.Row.BackgroundTransparency = 0.55
        InstanceUtility.Tween(Entry.Row, 1.6, { BackgroundTransparency = 1 })
    end)
end

SearchUtility.Match = function(Entry: { [string]: any }, Query: string)
    local Title = Entry.Row:FindFirstChild("Title")
    local Text = string.lower((Title and Title.Text or "") .. " " .. Entry.Name .. " " .. Entry.Desc .. " " .. SearchUtility.GetPath(Entry.Holder))

    return string.find(Text, Query, 1, true) ~= nil
end

SearchUtility.AddResult = function(Window: { [string]: any }, Entry: { [string]: any }, Order: number)
    local Title = Entry.Row:FindFirstChild("Title")

    local Result = InstanceUtility.Create("TextButton", {
        Size = UDim2.new(1, -8, 0, 58),
        BackgroundColor3 = NightZSettings.Surface,
        BackgroundTransparency = 0.1,
        AutoButtonColor = false,
        Text = "",
        LayoutOrder = Order,
    }, Window.Results)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 16) }, Result)
    InstanceUtility.Create("UIStroke", { Color = NightZSettings.Accent, Transparency = 0.7 }, Result)
    InstanceUtility.Text(Result, Title and Title.Text or "", 16, NightZSettings.Fonts.Bold, NightZSettings.White, UDim2.fromOffset(20, 10))
    InstanceUtility.Text(Result, SearchUtility.GetPath(Entry.Holder), 12, NightZSettings.Fonts.Medium, NightZSettings.Accent, UDim2.fromOffset(20, 33))
    InstanceUtility.Icon(Result, "chevron-right", 18, UDim2.new(1, -40, 0.5, -9), NightZSettings.Accent)

    Result.MouseButton1Click:Connect(function()
        SearchUtility.Go(Window, Entry)
    end)
end

SearchUtility.Refresh = function(Window: { [string]: any })
    local Query = string.lower(Window.SearchBox.Text)

    for _, Child in ipairs(Window.Results:GetChildren()) do
        if Child:IsA("GuiObject") then
            Child:Destroy()
        end
    end

    Window.Results.Visible = Query ~= ""
    Window.Grid.Visible = Query == ""

    if Query == "" then return end

    local found = 0

    for _, Entry in ipairs(Window.Index) do
        if found < 40 and Entry.Row.Parent and SearchUtility.Match(Entry, Query) then
            found += 1
            SearchUtility.AddResult(Window, Entry, found)
        end
    end
end

SearchUtility.Build = function(Window: { [string]: any }, Page: Instance)
    -- soft glow behind the search pill
    local SearchHalo = InstanceUtility.Create("Frame", {
        Position = UDim2.fromOffset(584, 146),
        Size = UDim2.fromOffset(352, 52),
        BackgroundTransparency = 1,
    }, Page)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, SearchHalo)
    InstanceUtility.Create("UIStroke", { Color = Color3.fromRGB(130, 135, 185), Transparency = 0.88, Thickness = 5 }, SearchHalo)

    Window.SearchBox = InstanceUtility.Create("TextBox", {
        Position = UDim2.fromOffset(590, 152),
        Size = UDim2.fromOffset(340, 40),
        BackgroundColor3 = Color3.fromRGB(12, 12, 16),
        BackgroundTransparency = 0,
        FontFace = NightZSettings.Fonts.Medium,
        PlaceholderText = "Search any feature...",
        PlaceholderColor3 = Color3.fromRGB(140, 140, 156),
        Text = "",
        TextSize = 15,
        TextColor3 = NightZSettings.White,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
    }, Page)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Window.SearchBox)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 62), PaddingRight = UDim.new(0, 20) }, Window.SearchBox)
    InstanceUtility.Create("UIStroke", { Color = Color3.fromRGB(92, 94, 116), Transparency = 0.15, Thickness = 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Window.SearchBox)
    InstanceUtility.Icon(Window.SearchBox, "eye", 18, UDim2.new(0, -44, 0.5, -9), Color3.fromRGB(205, 205, 216))

    -- thin divider between the icon and the text
    InstanceUtility.Create("Frame", {
        Position = UDim2.new(0, -18, 0.5, -10),
        Size = UDim2.fromOffset(1, 20),
        BackgroundColor3 = Color3.fromRGB(110, 112, 130),
        BorderSizePixel = 0,
    }, Window.SearchBox)

    Window.Results = InstanceUtility.Create("ScrollingFrame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(262, 216),
        Size = UDim2.fromOffset(668, 420),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = NightZSettings.Accent,
        Visible = false,
    }, Page)

    InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, Window.Results)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 12) }, Window.Results)

    Window.SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
        SearchUtility.Refresh(Window)
    end)
end

PageUtility.BuildPage = function(Window: { [string]: any })
    local Page = PageUtility.Create(Window, "Page")
    local Fonts = NightZSettings.Fonts

    InstanceUtility.Text(Page, "A L L   T A B S", 11, Fonts.Bold, Color3.fromRGB(140, 140, 148), UDim2.fromOffset(272, 132))
    InstanceUtility.Text(Page, "Page", 32, Fonts.Heavy, NightZSettings.White, UDim2.fromOffset(270, 150))

    Window.Grid = InstanceUtility.Create("ScrollingFrame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(262, 216),
        Size = UDim2.fromOffset(668, 420),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 0,
        ScrollBarImageTransparency = 1,
    }, Page)

    InstanceUtility.Create("UIGridLayout", { CellSize = UDim2.fromOffset(322, 84), CellPadding = UDim2.fromOffset(14, 12), SortOrder = Enum.SortOrder.LayoutOrder }, Window.Grid)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 12) }, Window.Grid)

    SearchUtility.Build(Window, Page)
end

PageUtility.AddInfo = function(Window: { [string]: any }, Parent: Instance, y: number, Icon: string, Label: string, Value: string, Link: string?)
    local Card = CardUtility.Create(Parent, UDim2.fromOffset(362, 74), UDim2.fromOffset(558, y))

    CardUtility.Tile(Card, Icon, UDim2.fromOffset(16, 16))
    InstanceUtility.Text(Card, Label, 11, NightZSettings.Fonts.Bold, Color3.fromRGB(140, 140, 148), UDim2.fromOffset(70, 17))
    InstanceUtility.Text(Card, Value, 17, NightZSettings.Fonts.Bold, NightZSettings.White, UDim2.fromOffset(70, 37))

    if Link then
        local Hint = InstanceUtility.Text(Card, "COPY", 10, NightZSettings.Fonts.Bold, Color3.fromRGB(110, 110, 118), UDim2.new(1, -18, 0, 18))
        Hint.AnchorPoint = Vector2.new(1, 0)

        Card.MouseButton1Click:Connect(function()
            local ok = pcall(function()
                (setclipboard or toclipboard)(Link)
            end)

            WindowUtility.Notify(Window, { Title = Label:gsub(" ", ""), Content = ok and "Link copied" or Link })
        end)
    end

    return Card
end

PageUtility.BuildAbout = function(Window: { [string]: any }, Config: { [string]: any })
    local Page = PageUtility.Create(Window, "About")
    local Fonts = NightZSettings.Fonts
    local Subscription = Config.Subscription or {}
    local now = os.time()
    local started = Subscription.Started or now
    local expires = Subscription.Expires or now
    local left = math.max(0, math.ceil((expires - now) / 86400))
    local Lifetime = Subscription.Expires == nil
    local used = if Lifetime then 1 else math.clamp((now - started) / math.max(1, expires - started), 0, 1)

    InstanceUtility.Text(Page, "O W N E R", 12, Fonts.Bold, NightZSettings.Accent, UDim2.fromOffset(562, 140))
    local Head = InstanceUtility.Create("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(558, 156),
        AutomaticSize = Enum.AutomaticSize.XY,
    }, Page)

    InstanceUtility.Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 14), VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder }, Head)
    local OwnerLabel = InstanceUtility.Text(Head, Config.Owner or "Night", 54, Fonts.Heavy, NightZSettings.White, UDim2.new())
    OwnerLabel.LayoutOrder = 1

    local Version = InstanceUtility.Create("TextLabel", {
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 26),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.9,
        FontFace = Fonts.Bold,
        Text = Config.Version or "",
        TextSize = 13,
        TextColor3 = Color3.fromRGB(220, 220, 226),
        LayoutOrder = 2,
    }, Head)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Version)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 13), PaddingRight = UDim.new(0, 13) }, Version)

    local FitOwner = function()
        local Params = Instance.new("GetTextBoundsParams")
        Params.Text = OwnerLabel.Text
        Params.Font = Fonts.Heavy
        Params.Size = 54
        Params.Width = math.huge

        local ok, Bounds = pcall(game:GetService("TextService").GetTextBoundsAsync, game:GetService("TextService"), Params)
        local room = 362 - (if Version.Text ~= "" then #Version.Text * 8 + 40 else 0)
        if not ok then return end

        OwnerLabel.TextSize = if Bounds.X <= room then 54 else math.max(22, math.floor(54 * room / Bounds.X))
    end

    task.spawn(FitOwner)
    OwnerLabel:GetPropertyChangedSignal("Text"):Connect(function()
        task.spawn(FitOwner)
    end)

    local AboutText = InstanceUtility.Text(Page, Config.About or "", 14, Fonts.Medium, Color3.fromRGB(170, 170, 178), UDim2.fromOffset(562, 222))
    AboutText.AutomaticSize = Enum.AutomaticSize.Y
    AboutText.Size = UDim2.fromOffset(350, 0)
    AboutText.TextWrapped = true

    local Card = CardUtility.Create(Page, UDim2.fromOffset(362, 128), UDim2.fromOffset(558, 262))

    CardUtility.Tile(Card, "crown", UDim2.fromOffset(18, 20))
    InstanceUtility.Text(Card, "S U B S C R I P T I O N", 11, Fonts.Bold, Color3.fromRGB(255, 255, 255), UDim2.fromOffset(78, 20))
    InstanceUtility.Text(Card, Subscription.Plan or "Premium", 21, Fonts.Bold, NightZSettings.White, UDim2.fromOffset(78, 40))
    InstanceUtility.Text(Card, if Lifetime then "Lifetime access" else "Expires in " .. left .. " days", 13, Fonts.Medium, Color3.fromRGB(175, 175, 182), UDim2.fromOffset(20, 84))

    local Date = InstanceUtility.Text(Card, if Lifetime then "Never expires" else os.date("%d %b %Y", expires), 13, Fonts.Bold, Color3.fromRGB(225, 225, 230), UDim2.new(1, -20, 0, 84))
    Date.AnchorPoint = Vector2.new(1, 0)

    local Badge = InstanceUtility.Create("TextLabel", {
        Size = UDim2.fromOffset(72, 26),
        Position = UDim2.new(1, -92, 0, 22),
        BackgroundColor3 = NightZSettings.Accent,
        FontFace = Fonts.Bold,
        Text = Subscription.Status or "ACTIVE",
        TextSize = 12,
        TextColor3 = NightZSettings.OnAccent,
    }, Card)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Badge)

    local Track = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, -40, 0, 5),
        Position = UDim2.fromOffset(20, 108),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.9,
        BorderSizePixel = 0,
    }, Card)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Track)

    local Fill = InstanceUtility.Create("Frame", {
        Size = UDim2.fromScale(used, 1),
        BackgroundColor3 = NightZSettings.Accent,
        BorderSizePixel = 0,
    }, Track)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Fill)

    local YouTube = Config.YouTube or "https://www.youtube.com/@SecretisAylaPH"
    local Discord = Config.Discord or "https://discord.gg/rkraCFBn4G"
    if not string.find(Discord, "^https?://") then
        Discord = "https://" .. Discord
    end

    PageUtility.AddInfo(Window, Page, 408, "user", "C R E A T O R", Config.Creator or "Alya  ·  @SecretisAylaPH")
    PageUtility.AddInfo(Window, Page, 494, "message-circle", "D I S C O R D", (string.gsub(Discord, "^https?://", "")), Discord)

    -- big YouTube card on the left of the About page
    local Channel = CardUtility.Create(Page, UDim2.fromOffset(456, 508), UDim2.fromOffset(30, 118))

    -- soft glow behind the character
    local Aura = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0, 150),
        Size = UDim2.fromOffset(250, 250),
        BackgroundColor3 = Color3.fromRGB(255, 190, 200),
        BackgroundTransparency = 0.88,
        BorderSizePixel = 0,
    }, Channel)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Aura)

    local Girl = InstanceUtility.Create("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 8),
        Size = UDim2.fromOffset(270, 270),
        BackgroundTransparency = 1,
        Image = "rbxassetid://122192752122162",
        ScaleType = Enum.ScaleType.Fit,
        ZIndex = 3,
    }, Channel)

    local GirlScale = InstanceUtility.Create("UIScale", { Scale = 1 }, Girl)

    -- idle animation: float, sway and breathe (only while the About page is open)
    table.insert(Window.Connections, RunService.RenderStepped:Connect(function()
        if Window.Current ~= "About" then return end

        local t = os.clock()
        Girl.Position = UDim2.new(0.5, 0, 0, 8 + math.sin(t * 1.6) * 7)
        Girl.Rotation = math.sin(t * 0.9) * 2.5
        GirlScale.Scale = 1 + math.sin(t * 2.2) * 0.015
        Aura.BackgroundTransparency = 0.88 + math.sin(t * 1.6) * 0.04
        Aura.Size = UDim2.fromOffset(250 + math.sin(t * 1.6) * 10, 250 + math.sin(t * 1.6) * 10)
    end))

    local function Center(Text: string, Size: number, Font: Font, Color: Color3, y: number)
        local Label = InstanceUtility.Text(Channel, Text, Size, Font, Color, UDim2.new(0.5, 0, 0, y))
        Label.AnchorPoint = Vector2.new(0.5, 0)

        return Label
    end

    Center("Y O U T U B E   C H A N N E L", 11, Fonts.Bold, Color3.fromRGB(140, 140, 148), 284)
    Center(string.upper(Config.CreatorName or "Alya"), 34, Fonts.Heavy, NightZSettings.White, 300)
    Center("@SecretisAylaPH", 16, Fonts.Medium, Color3.fromRGB(170, 170, 178), 346)

    InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 374),
        Size = UDim2.new(1, -56, 0, 1),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.94,
        BorderSizePixel = 0,
    }, Channel)

    local Blurb = Center("Scripts, tutorials and Yin Hub updates. Subscribe to support the project.", 14, Fonts.Medium, Color3.fromRGB(150, 150, 158), 384)
    Blurb.AutomaticSize = Enum.AutomaticSize.Y
    Blurb.Size = UDim2.fromOffset(360, 0)
    Blurb.TextWrapped = true
    Blurb.TextXAlignment = Enum.TextXAlignment.Center

    local Visit = InstanceUtility.Create("TextButton", {
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, -28),
        Size = UDim2.new(1, -56, 0, 52),
        BackgroundColor3 = Color3.new(1, 1, 1),
        AutoButtonColor = false,
        FontFace = Fonts.Heavy,
        Text = "COPY CHANNEL LINK",
        TextSize = 15,
        TextColor3 = NightZSettings.OnAccent,
    }, Channel)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 12) }, Visit)

    local CopyChannel = function()
        local ok = pcall(function()
            (setclipboard or toclipboard)(YouTube)
        end)

        WindowUtility.Notify(Window, { Title = "YouTube", Content = ok and "Channel link copied" or YouTube })
    end

    Visit.MouseButton1Click:Connect(CopyChannel)
    Channel.MouseButton1Click:Connect(CopyChannel)
end

SectionUtility.GetColumns = function(Tab: { [string]: any })
    if Tab.Columns then return Tab.Columns end

    local Holder = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
    }, Tab.Container)

    Tab.Columns = {}

    for Index = 0, 1 do
        local Column = InstanceUtility.Create("Frame", {
            Size = UDim2.new(0.5, -7, 0, 0),
            Position = UDim2.new(Index * 0.5, Index * 7, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
        }, Holder)

        InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 14), SortOrder = Enum.SortOrder.LayoutOrder }, Column)
        table.insert(Tab.Columns, Column)
    end

    return Tab.Columns
end

SectionUtility.AddSection = function(Tab: { [string]: any }, Config: { [string]: any })
    local Columns = SectionUtility.GetColumns(Tab)
    local Fonts = NightZSettings.Fonts

    Tab.SectionCount = (Tab.SectionCount or 0) + 1

    local Card = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0,
        LayoutOrder = Tab.SectionCount,
    }, Columns[(Tab.SectionCount - 1) % 2 + 1])

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 12) }, Card)
    CardUtility.Gradient(Card, 56, 55)
    InstanceUtility.Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, Card)
    InstanceUtility.Create("UIPadding", { PaddingBottom = UDim.new(0, 10) }, Card)

    InstanceUtility.Create("UIStroke", {
        Color = Color3.fromRGB(255, 255, 255),
        Transparency = 0.93,
        Thickness = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, Card)

    local Head = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 58),
        BackgroundTransparency = 1,
    }, Card)

    InstanceUtility.Text(Head, Config.Name, 15, Fonts.Bold, NightZSettings.White, UDim2.fromOffset(22, 13))

    local Desc = InstanceUtility.Text(Head, Config.Desc or "", 12, Fonts.Medium, Color3.fromRGB(125, 125, 133), UDim2.fromOffset(22, 33))
    Desc.AutomaticSize = Enum.AutomaticSize.None
    Desc.Size = UDim2.new(1, -44, 0, 16)
    Desc.TextWrapped = false
    Desc.TextTruncate = Enum.TextTruncate.AtEnd

    InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, -44, 0, 1),
        Position = UDim2.new(0, 22, 1, -1),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.94,
        BorderSizePixel = 0,
    }, Head)

    local Body = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        LayoutOrder = 1,
    }, Card)

    InstanceUtility.Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, Body)

    return {
        Window = Tab.Window,
        Parent = Tab,
        Title = Config.Name,
        Container = Body,
        Compact = true,
        AddToggle = ControlUtility.AddToggle,
        AddButton = ControlUtility.AddButton,
        AddSlider = ControlUtility.AddSlider,
        AddDropdown = ControlUtility.AddDropdown,
        AddInput = ControlUtility.AddInput,
        AddColor = ControlUtility.AddColor,
        AddKeybind = ControlUtility.AddKeybind,
        AddLabel = ControlUtility.AddLabel,
    }
end

ControlUtility.Row = function(Tab: { [string]: any }, Name: string, Desc: string?)
    local h = (Tab.Compact and 42 or 60) + (Desc and 16 or 0)
    local y = Tab.Compact and 12 or 20

    local Row = InstanceUtility.Create("TextButton", {
        Size = UDim2.new(1, 0, 0, h),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = Tab.Compact and 1 or 0,
        AutoButtonColor = false,
        Text = "",
    }, Tab.Container)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 10) }, Row)
    CardUtility.Gradient(Row, 46, 20)
    InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = Tab.Compact and 1 or 0.93, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Row)
    InstanceUtility.Text(Row, Name, Tab.Compact and 14 or 16, Tab.Compact and NightZSettings.Fonts.Medium or NightZSettings.Fonts.Bold, Tab.Compact and Color3.fromRGB(205, 205, 210) or NightZSettings.White, UDim2.fromOffset(22, y)).Name = "Title"

    if Desc then
        InstanceUtility.Text(Row, Desc, 12, NightZSettings.Fonts.Medium, Color3.fromRGB(130, 130, 138), UDim2.fromOffset(22, y + 21))
    end

    if Tab.Window then
        table.insert(Tab.Window.Index, { Row = Row, Name = Name, Desc = Desc or "", Holder = Tab })
    end

    return Row
end

ControlUtility.Register = function(Tab: { [string]: any }, Config: { [string]: any }, Control: { [string]: any })
    Control.SetName = function(Text: string)
        Control.Row.Title.Text = Text
    end

    if not Config.Flag then return end

    Control.Default = Config.Default
    Tab.Window.Flags[Config.Flag] = Control
end

ControlUtility.AddToggle = function(Tab: { [string]: any }, Config: { [string]: any })
    local Row = ControlUtility.Row(Tab, Config.Name, Config.Desc)
    local Toggle = { Value = Config.Default == true }

    local Track = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(40, 22),
        Position = UDim2.new(1, -62, 0.5, -11),
        BackgroundColor3 = Color3.fromRGB(48, 48, 52),
    }, Row)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Track)

    local Knob = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(16, 16),
        Position = UDim2.fromOffset(3, 3),
        BackgroundColor3 = Color3.fromRGB(125, 125, 132),
    }, Track)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Knob)

    Toggle.Set = function(Value: boolean)
        Toggle.Value = Value

        InstanceUtility.Tween(Track, 0.25, { BackgroundColor3 = Value and Color3.fromRGB(92, 92, 100) or Color3.fromRGB(48, 48, 52) })
        InstanceUtility.Tween(Knob, 0.25, { Position = UDim2.fromOffset(Value and 21 or 3, 3), BackgroundColor3 = Value and Color3.new(1, 1, 1) or Color3.fromRGB(125, 125, 132) })

        if Config.Callback then
            task.spawn(Config.Callback, Value)
        end
    end

    Row.MouseButton1Click:Connect(function()
        Toggle.Set(not Toggle.Value)
    end)

    if Toggle.Value then
        Toggle.Set(true)
    end

    Toggle.Row = Row
    ControlUtility.Register(Tab, Config, Toggle)

    return Toggle
end

ControlUtility.AddButton = function(Tab: { [string]: any }, Config: { [string]: any })
    local Row = ControlUtility.Row(Tab, Config.Name, Config.Desc)

    InstanceUtility.Icon(Row, "chevron-right", 18, UDim2.new(1, -40, 0.5, -9), Color3.fromRGB(140, 140, 148))

    Row.MouseButton1Click:Connect(function()
        if not Config.Callback then return end

        task.spawn(Config.Callback)
    end)

    return Row
end

ControlUtility.GetAlpha = function(Target: GuiObject, Position: Vector3)
    local x = (Position.X - Target.AbsolutePosition.X) / Target.AbsoluteSize.X
    local y = (Position.Y - Target.AbsolutePosition.Y) / Target.AbsoluteSize.Y

    return math.clamp(x, 0, 1), math.clamp(y, 0, 1)
end

ControlUtility.IsPress = function(Input: InputObject)
    if Input.UserInputType == Enum.UserInputType.MouseButton1 then return true end
    if Input.UserInputType == Enum.UserInputType.Touch then return true end
end

ControlUtility.IsMove = function(Input: InputObject)
    if Input.UserInputType == Enum.UserInputType.MouseMovement then return true end
    if Input.UserInputType == Enum.UserInputType.Touch then return true end
end

ControlUtility.Drag = function(Target: GuiObject, Move: (number, number) -> ())
    Target.Active = true

    Target.InputBegan:Connect(function(Input: InputObject)
        if not ControlUtility.IsPress(Input) then return end

        local Changed
        local Ended

        Move(ControlUtility.GetAlpha(Target, Input.Position))

        Changed = UserInputService.InputChanged:Connect(function(Other: InputObject)
            if not ControlUtility.IsMove(Other) then return end

            Move(ControlUtility.GetAlpha(Target, Other.Position))
        end)

        Ended = UserInputService.InputEnded:Connect(function(Other: InputObject)
            if not ControlUtility.IsPress(Other) then return end

            Changed:Disconnect()
            Ended:Disconnect()
        end)
    end)
end

ControlUtility.Head = function(Row: Instance, Height: number)
    return InstanceUtility.Create("TextButton", {
        Size = UDim2.new(1, 0, 0, Height),
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Text = "",
    }, Row)
end

ControlUtility.AddSlider = function(Tab: { [string]: any }, Config: { [string]: any })
    local Row = ControlUtility.Row(Tab, Config.Name, Config.Desc)
    local Min = Config.Min or 0
    local Max = Config.Max or 100
    local Step = Config.Step or 1
    local Slider = { Value = Min }
    local top = Row.Size.Y.Offset

    Row.Size = UDim2.new(1, 0, 0, top + 20)

    local Label = InstanceUtility.Text(Row, "", 13, NightZSettings.Fonts.Medium, Color3.fromRGB(220, 220, 225), UDim2.new(1, -22, 0, top / 2 - 12))
    Label.AnchorPoint = Vector2.new(1, 0)
    Label.BackgroundTransparency = 0
    Label.BackgroundColor3 = Color3.fromRGB(34, 34, 37)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 6) }, Label)
    InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = 0.9 }, Label)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9), PaddingTop = UDim.new(0, 3), PaddingBottom = UDim.new(0, 3) }, Label)

    local Bar = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, -44, 0, 22),
        Position = UDim2.fromOffset(22, top - 10),
        BackgroundTransparency = 1,
    }, Row)

    local Track = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 4),
        Position = UDim2.new(0, 0, 0.5, -2),
        BackgroundColor3 = Color3.fromRGB(58, 58, 64),
        BorderSizePixel = 0,
    }, Bar)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Track)

    local Fill = InstanceUtility.Create("Frame", {
        Size = UDim2.fromScale(0, 1),
        BackgroundColor3 = Color3.fromRGB(150, 150, 158),
        BorderSizePixel = 0,
    }, Track)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Fill)

    local Knob = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(14, 14),
        Position = UDim2.new(0, -7, 0.5, -7),
        BackgroundColor3 = Color3.new(1, 1, 1),
    }, Track)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Knob)

    Slider.Set = function(Value: number)
        local v = math.clamp(Min + math.floor((Value - Min) / Step + 0.5) * Step, Min, Max)
        local alpha = (v - Min) / (Max - Min)

        Label.Text = string.format("%." .. (Config.Decimals or 0) .. "f", v) .. (Config.Suffix or "")
        InstanceUtility.Tween(Fill, 0.15, { Size = UDim2.fromScale(alpha, 1) })
        InstanceUtility.Tween(Knob, 0.15, { Position = UDim2.new(alpha, -7, 0.5, -7) })

        if v == Slider.Value then return end

        Slider.Value = v

        if Config.Callback then
            task.spawn(Config.Callback, v)
        end
    end

    ControlUtility.Drag(Bar, function(x: number)
        Slider.Set(Min + (Max - Min) * x)
    end)

    Slider.Set(Config.Default or Min)

    Slider.Row = Row
    ControlUtility.Register(Tab, Config, Slider)

    return Slider
end

ControlUtility.GetChoice = function(Dropdown: { [string]: any }, Values: { string })
    if not Dropdown.Multi then return Dropdown.Value or "None" end

    local out = {}

    for _, Name in ipairs(Values) do
        if Dropdown.Picked[Name] then
            table.insert(out, Name)
        end
    end

    if #out == 0 then return "None" end

    return table.concat(out, ", ")
end

ControlUtility.AddDropdown = function(Tab: { [string]: any }, Config: { [string]: any })
    local Row = ControlUtility.Row(Tab, Config.Name, Config.Desc)
    local Values = Config.Values or {}
    local Dropdown = { Value = Config.Default, Multi = Config.Multi == true, Open = false, Options = {} }
    local top = Row.Size.Y.Offset

    if Dropdown.Multi then
        Dropdown.Value = {}
    end

    Row.ClipsDescendants = true

    local Label = InstanceUtility.Text(Row, "", 14, NightZSettings.Fonts.Medium, NightZSettings.Muted, UDim2.new(1, -50, 0, top / 2 - 8))
    Label.AnchorPoint = Vector2.new(1, 0)
    Label.AutomaticSize = Enum.AutomaticSize.None
    Label.Size = UDim2.fromOffset(170, 16)
    Label.TextXAlignment = Enum.TextXAlignment.Right
    Label.TextTruncate = Enum.TextTruncate.AtEnd

    local Arrow = InstanceUtility.Icon(Row, "chevron-right", 18, UDim2.new(1, -40, 0, top / 2 - 9), NightZSettings.Accent)
    Arrow.Rotation = 90

    local List = InstanceUtility.Create("ScrollingFrame", {
        Size = UDim2.new(1, -24, 0, math.min(#Values, 6) * 36),
        CanvasSize = UDim2.fromOffset(0, #Values * 36),
        BorderSizePixel = 0,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = NightZSettings.Accent,
        Position = UDim2.fromOffset(12, top),
        BackgroundTransparency = 1,
    }, Row)

    InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, List)

    Dropdown.Refresh = function()
        Label:SetAttribute("En", nil)
        Label.Text = LanguageUtility.Say(ControlUtility.GetChoice(Dropdown, Values))
        LanguageUtility.Dropdowns[Dropdown] = true

        for Name, Option in pairs(Dropdown.Options) do
            local on = Dropdown.Multi and Dropdown.Picked[Name] or Dropdown.Value == Name

            InstanceUtility.Tween(Option, 0.2, { BackgroundTransparency = on and 0.84 or 1, TextColor3 = on and NightZSettings.White or NightZSettings.Muted })
        end
    end

    Dropdown.Toggle = function(Open: boolean)
        Dropdown.Open = Open

        InstanceUtility.Tween(Row, 0.4, { Size = UDim2.new(1, 0, 0, Open and top + math.min(#Values, 6) * 36 + 8 or top) })
        InstanceUtility.Tween(Arrow, 0.4, { Rotation = Open and 270 or 90 })
    end

    Dropdown.Set = function(Value: any)
        if Dropdown.Multi then
            local picked, list = {}, {}

            for Key, On in pairs(type(Value) == "table" and Value or {}) do
                picked[if type(Key) == "number" then On else Key] = true
            end

            for _, Name in ipairs(Values) do
                if picked[Name] then
                    table.insert(list, Name)
                end
            end

            for Name in pairs(picked) do
                if not table.find(list, Name) then
                    table.insert(list, Name)
                end
            end

            Dropdown.Picked, Value = picked, list
        end

        Dropdown.Value = Value
        Dropdown.Refresh()

        if Config.Callback then
            task.spawn(Config.Callback, Value)
        end
    end

    Dropdown.Pick = function(Name: string)
        if not Dropdown.Multi then
            Dropdown.Toggle(false)
            Dropdown.Set(Name)

            return
        end

        Dropdown.Picked[Name] = not Dropdown.Picked[Name] or nil
        Dropdown.Set(Dropdown.Picked)
    end

    Dropdown.AddOption = function(Order: number, Name: string)
        local Option = InstanceUtility.Create("TextButton", {
            Size = UDim2.new(1, 0, 0, 34),
            BackgroundColor3 = NightZSettings.Accent,
            BackgroundTransparency = 1,
            AutoButtonColor = false,
            FontFace = NightZSettings.Fonts.Medium,
            Text = Name,
            TextSize = 14,
            TextColor3 = NightZSettings.Muted,
            TextXAlignment = Enum.TextXAlignment.Left,
            LayoutOrder = Order,
        }, List)

        InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 10) }, Option)
        InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 12) }, Option)

        Option.MouseButton1Click:Connect(function()
            Dropdown.Pick(Name)
        end)

        Dropdown.Options[Name] = Option
    end

    Dropdown.SetValues = function(New: { string })
        for _, Option in pairs(Dropdown.Options) do
            Option:Destroy()
        end

        Values = New
        Dropdown.Options = {}
        List.Size = UDim2.new(1, -24, 0, math.min(#Values, 6) * 36)
        List.CanvasSize = UDim2.fromOffset(0, #Values * 36)

        for Order, Name in ipairs(Values) do
            Dropdown.AddOption(Order, Name)
        end

        Dropdown.Toggle(Dropdown.Open)
        Dropdown.Refresh()
    end

    for Order, Name in ipairs(Values) do
        Dropdown.AddOption(Order, Name)
    end

    ControlUtility.Head(Row, top).MouseButton1Click:Connect(function()
        Dropdown.Toggle(not Dropdown.Open)
    end)

    if Dropdown.Multi then
        Dropdown.Picked = {}
        Dropdown.Value = {}

        for _, Name in ipairs(Config.Default or {}) do
            Dropdown.Picked[Name] = true
            table.insert(Dropdown.Value, Name)
        end
    end

    Dropdown.Refresh()

    Dropdown.Row = Row
    ControlUtility.Register(Tab, Config, Dropdown)

    return Dropdown
end

ControlUtility.AddInput = function(Tab: { [string]: any }, Config: { [string]: any })
    local Row = ControlUtility.Row(Tab, Config.Name, Config.Desc)
    local Input = { Value = Config.Default or "" }

    local Box = InstanceUtility.Create("TextBox", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -22, 0.5, 0),
        Size = UDim2.fromOffset(170, 32),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.93,
        FontFace = NightZSettings.Fonts.Medium,
        Text = Input.Value,
        PlaceholderText = Config.Placeholder or "Type here",
        PlaceholderColor3 = Color3.fromRGB(110, 110, 118),
        TextSize = 14,
        TextColor3 = NightZSettings.White,
        ClearTextOnFocus = false,
        ClipsDescendants = true,
    }, Row)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 10) }, Box)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, Box)

    local Stroke = InstanceUtility.Create("UIStroke", {
        Color = Color3.new(1, 1, 1),
        Transparency = 0.88,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, Box)

    Input.Set = function(Value: string)
        Input.Value = Value
        Box.Text = Value

        if Config.Callback then
            task.spawn(Config.Callback, Config.Numeric and tonumber(Value) or Value)
        end
    end

    Input.SetPlaceholder = function(Text: string)
        Box.PlaceholderText = Text
    end

    Box.Focused:Connect(function()
        InstanceUtility.Tween(Stroke, 0.2, { Color = NightZSettings.Accent, Transparency = 0.2 })
    end)

    Box.FocusLost:Connect(function()
        InstanceUtility.Tween(Stroke, 0.2, { Color = Color3.new(1, 1, 1), Transparency = 0.88 })

        if Config.Numeric and not tonumber(Box.Text) then
            Box.Text = Input.Value

            return
        end

        Input.Set(Box.Text)
    end)

    Row.MouseButton1Click:Connect(function()
        Box:CaptureFocus()
    end)

    Input.Row = Row
    ControlUtility.Register(Tab, Config, Input)

    return Input
end

ControlUtility.AddColor = function(Tab: { [string]: any }, Config: { [string]: any })
    local Row = ControlUtility.Row(Tab, Config.Name, Config.Desc)
    local Picker = { Value = Config.Default or NightZSettings.Accent, Open = false }
    local top = Row.Size.Y.Offset
    local h, s, v = Picker.Value:ToHSV()

    Row.ClipsDescendants = true

    local Swatch = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(44, 24),
        Position = UDim2.new(1, -66, 0, top / 2 - 12),
        BackgroundColor3 = Picker.Value,
    }, Row)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 8) }, Swatch)
    InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = 0.7 }, Swatch)

    local Square = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, -84, 0, 120),
        Position = UDim2.fromOffset(22, top + 10),
        BackgroundColor3 = Color3.fromHSV(h, 1, 1),
    }, Row)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 10) }, Square)

    local Light = InstanceUtility.Create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1) }, Square)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 10) }, Light)
    InstanceUtility.Create("UIGradient", { Transparency = NumberSequence.new(0, 1) }, Light)

    local Dark = InstanceUtility.Create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0) }, Square)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 10) }, Dark)
    InstanceUtility.Create("UIGradient", { Transparency = NumberSequence.new(1, 0), Rotation = 90 }, Dark)

    local Dot = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(12, 12),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        ZIndex = 2,
    }, Square)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Dot)
    InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 2 }, Dot)

    local Hue = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(18, 120),
        Position = UDim2.new(1, -40, 0, top + 10),
        BackgroundColor3 = Color3.new(1, 1, 1),
    }, Row)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 9) }, Hue)

    local Keys = {}

    for Index = 0, 6 do
        table.insert(Keys, ColorSequenceKeypoint.new(Index / 6, Color3.fromHSV(Index / 6, 1, 1)))
    end

    InstanceUtility.Create("UIGradient", { Color = ColorSequence.new(Keys), Rotation = 90 }, Hue)

    local Mark = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 6, 0, 4),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
    }, Hue)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Mark)

    Picker.Refresh = function()
        Picker.Value = Color3.fromHSV(h, s, v)
        Swatch.BackgroundColor3 = Picker.Value
        Square.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
        Dot.Position = UDim2.fromScale(s, 1 - v)
        Mark.Position = UDim2.fromScale(0.5, h)

        if Config.Callback then
            task.spawn(Config.Callback, Picker.Value)
        end
    end

    Picker.Set = function(Value: Color3)
        h, s, v = Value:ToHSV()
        Picker.Refresh()
    end

    ControlUtility.Drag(Square, function(x: number, y: number)
        s = x
        v = 1 - y
        Picker.Refresh()
    end)

    ControlUtility.Drag(Hue, function(x: number, y: number)
        h = y
        Picker.Refresh()
    end)

    Picker.Toggle = function(Open: boolean)
        Picker.Open = Open
        InstanceUtility.Tween(Row, 0.4, { Size = UDim2.new(1, 0, 0, Open and top + 144 or top) })
    end

    ControlUtility.Head(Row, top).MouseButton1Click:Connect(function()
        Picker.Toggle(not Picker.Open)
    end)

    Dot.Position = UDim2.fromScale(s, 1 - v)
    Mark.Position = UDim2.fromScale(0.5, h)

    Picker.Row = Row
    ControlUtility.Register(Tab, Config, Picker)

    return Picker
end

ControlUtility.AddLabel = function(Tab: { [string]: any }, Text: string)
    local Label = InstanceUtility.Text(Tab.Container, Text, 13, NightZSettings.Fonts.Medium, NightZSettings.Muted, UDim2.new())

    Label.AutomaticSize = Enum.AutomaticSize.Y
    Label.Size = UDim2.new(1, 0, 0, 0)
    Label.TextWrapped = true

    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 22), PaddingRight = UDim.new(0, 22), PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8) }, Label)

    return Label
end

ControlUtility.AddKeybind = function(Tab: { [string]: any }, Config: { [string]: any })
    local Row = ControlUtility.Row(Tab, Config.Name, Config.Desc)
    local Keybind = { Value = Config.Default, Listening = false }

    local Pill = InstanceUtility.Create("TextLabel", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -22, 0.5, 0),
        Size = UDim2.fromOffset(0, 28),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.9,
        FontFace = NightZSettings.Fonts.Bold,
        Text = "",
        TextSize = 13,
        TextColor3 = NightZSettings.White,
    }, Row)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 8) }, Pill)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }, Pill)

    Keybind.Set = function(Value: Enum.KeyCode?)
        Keybind.Value = Value
        Keybind.Listening = false
        Pill.Text = Value and Value.Name or "None"
    end

    Keybind.Press = function(Input: InputObject, Processed: boolean)
        if Input.UserInputType ~= Enum.UserInputType.Keyboard then return end

        if Keybind.Listening then
            Keybind.Set(Input.KeyCode ~= Enum.KeyCode.Escape and Input.KeyCode or nil)

            return
        end

        if Processed then return end
        if Input.KeyCode ~= Keybind.Value then return end
        if not Config.Callback then return end

        task.spawn(Config.Callback)
    end

    Row.MouseButton1Click:Connect(function()
        Keybind.Listening = true
        Pill.Text = "..."
    end)

    table.insert(Tab.Window.Connections, UserInputService.InputBegan:Connect(Keybind.Press))

    Keybind.Set(Config.Default)
    Keybind.Row = Row
    ControlUtility.Register(Tab, Config, Keybind)

    return Keybind
end

TabUtility.CreateContainer = function(Parent: Instance, Slot: number)
    local Container = InstanceUtility.Create("ScrollingFrame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromScale(Slot, 0),
        Size = UDim2.fromScale(1, 1),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 0,
        ScrollBarImageTransparency = 1,
    }, Parent)

    InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, Container)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 2), PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 12) }, Container)

    return Container
end

TabUtility.Select = function(Tab: { [string]: any }, SubTab: { [string]: any })
    InstanceUtility.Slide(Tab.Slides, { Position = UDim2.fromScale(-SubTab.Slot, 0) })

    for _, Other in ipairs(Tab.SubTabs) do
        InstanceUtility.Slide(Other.Container, { Position = UDim2.new(Other.Slot, 0, 0, Other == SubTab and 0 or NightZSettings.SlideDrop) })
    end

    for _, Other in ipairs(Tab.SubTabs) do
        InstanceUtility.Tween(Other.Pill, 0.25, { BackgroundTransparency = Other == SubTab and 0 or 0.9, BackgroundColor3 = Other == SubTab and Color3.fromRGB(56, 56, 62) or Color3.new(1, 1, 1), TextColor3 = Color3.new(1, 1, 1) })
    end
end

TabUtility.AddSubTab = function(Tab: { [string]: any }, Name: string)
    local Pill = InstanceUtility.Create("TextButton", {
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 40),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.9,
        AutoButtonColor = false,
        FontFace = NightZSettings.Fonts.Bold,
        Text = Name,
        TextSize = 15,
        TextColor3 = Color3.new(1, 1, 1),
    }, Tab.Pills)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Pill)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 22), PaddingRight = UDim.new(0, 22) }, Pill)

    local SubTab = {
        Window = Tab.Window,
        Parent = Tab,
        Pill = Pill,
        Slot = #Tab.SubTabs,
        Container = TabUtility.CreateContainer(Tab.Slides, #Tab.SubTabs),
        AddSection = SectionUtility.AddSection,
        AddToggle = ControlUtility.AddToggle,
        AddButton = ControlUtility.AddButton,
        AddSlider = ControlUtility.AddSlider,
        AddDropdown = ControlUtility.AddDropdown,
        AddInput = ControlUtility.AddInput,
        AddColor = ControlUtility.AddColor,
        AddKeybind = ControlUtility.AddKeybind,
        AddLabel = ControlUtility.AddLabel,
    }

    table.insert(Tab.SubTabs, SubTab)
    Tab.HasSubTabs = true
    Tab.Container.Visible = false
    Tab.Clip.Visible = true

    Pill.MouseButton1Click:Connect(function()
        TabUtility.Select(Tab, SubTab)
    end)

    if #Tab.SubTabs == 1 then
        TabUtility.Select(Tab, SubTab)
    end

    return SubTab
end

TabUtility.AddCard = function(Window: { [string]: any }, Tab: { [string]: any }, Parent: Instance, Wide: boolean)
    local Card = CardUtility.Create(Parent, Wide and UDim2.fromOffset(322, 84) or UDim2.fromOffset(211, 96), UDim2.new())
    local Fonts = NightZSettings.Fonts

    Card.LayoutOrder = Tab.Index

    if Wide then
        CardUtility.Tile(Card, Tab.Icon, UDim2.fromOffset(16, 21))
        InstanceUtility.Text(Card, Tab.Name, 16, Fonts.Bold, NightZSettings.White, UDim2.fromOffset(70, 21))
        InstanceUtility.Text(Card, Tab.Desc, 12, Fonts.Medium, Color3.fromRGB(140, 140, 148), UDim2.fromOffset(70, 43))
        InstanceUtility.Text(Card, string.format("%02d", Tab.Index), 10, Fonts.Bold, Color3.fromRGB(95, 95, 103), UDim2.new(1, -34, 0, 12))
    else
        InstanceUtility.Text(Card, Tab.Name, 23, Fonts.Heavy, NightZSettings.White, UDim2.fromOffset(20, 15))

        local Desc = InstanceUtility.Text(Card, Tab.Desc, 13, Fonts.Medium, Color3.fromRGB(175, 165, 168), UDim2.fromOffset(21, 46))
        Desc.AutomaticSize = Enum.AutomaticSize.None
        Desc.Size = UDim2.fromOffset(112, 40)
        Desc.TextWrapped = true
        Desc.TextYAlignment = Enum.TextYAlignment.Top

        InstanceUtility.Icon(Card, Tab.Icon, 36, UDim2.new(1, -56, 0.5, -18), NightZSettings.Accent)
    end

    Card.MouseButton1Click:Connect(function()
        PageUtility.Show(Window, Tab.PageName)
    end)

    Card.MouseEnter:Connect(function()
        if not Wide then return end
        if Window.Current ~= "Page" then return end

        Window.Hover = Tab.Index
        CameraUtility.Go(Window, { PageUtility.GetPose(Window, "Page") })
    end)

    return Card
end

TabUtility.PaintSide = function(Window: { [string]: any }, Tab: { [string]: any }, Hover: boolean?)
    if not Tab.SideItem then return end

    local Active = Window.Current == Tab.PageName
    local Lit = Active or Hover

    InstanceUtility.Tween(Tab.SideItem, 0.2, {
        BackgroundColor3 = Active and Color3.fromRGB(26, 34, 58) or Color3.new(1, 1, 1),
        BackgroundTransparency = Active and 0.15 or (Hover and 0.93 or 1),
    })

    InstanceUtility.Tween(Tab.SideGlow, 0.2, { Transparency = Active and 0.45 or 1 })
    InstanceUtility.Tween(Tab.SideBar, 0.2, { BackgroundTransparency = Active and 0 or 1 })
    InstanceUtility.Tween(Tab.SideIcon, 0.2, { ImageColor3 = Lit and Color3.new(1, 1, 1) or Color3.fromRGB(150, 148, 162) })
    InstanceUtility.Tween(Tab.SideName, 0.2, { TextColor3 = Lit and Color3.new(1, 1, 1) or Color3.fromRGB(185, 183, 198) })
end

TabUtility.AddSideItem = function(Window: { [string]: any }, Tab: { [string]: any })
    local Fonts = NightZSettings.Fonts

    local Item = InstanceUtility.Create("TextButton", {
        Size = UDim2.new(1, 0, 0, 44),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Text = "",
        LayoutOrder = Tab.Index,
    }, Window.Sidebar)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 10) }, Item)

    Tab.SideGlow = InstanceUtility.Create("UIStroke", { Color = Color3.fromRGB(96, 150, 255), Transparency = 1, Thickness = 1.5 }, Item)

    Tab.SideBar = InstanceUtility.Create("Frame", {
        Position = UDim2.fromOffset(4, 11),
        Size = UDim2.fromOffset(3, 22),
        BackgroundColor3 = Color3.fromRGB(235, 235, 245),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }, Item)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Tab.SideBar)

    Tab.SideIcon = InstanceUtility.Icon(Item, Tab.Icon, 18, UDim2.fromOffset(18, 13), Color3.fromRGB(150, 148, 162))
    Tab.SideName = InstanceUtility.Text(Item, Tab.Name, 14, Fonts.Medium, Color3.fromRGB(185, 183, 198), UDim2.fromOffset(46, 12))

    local Star = InstanceUtility.Create("TextButton", {
        Position = UDim2.new(1, -34, 0, 8),
        Size = UDim2.fromOffset(28, 28),
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Text = "",
    }, Item)

    local Points = {}

    for Index = 1, 2 do
        local Point = InstanceUtility.Create("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(11, 11),
            Rotation = Index == 2 and 45 or 0,
            BackgroundColor3 = Color3.fromRGB(255, 205, 80),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
        }, Star)

        InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 2) }, Point)
        Point.ZIndex = Index
        Points[Index] = {
            Frame = Point,
            Stroke = InstanceUtility.Create("UIStroke", { Color = Color3.fromRGB(150, 148, 162), Thickness = 1.2 }, Point),
        }
    end

    local Starred = false

    Star.MouseButton1Click:Connect(function()
        Starred = not Starred

        for _, Point in ipairs(Points) do
            Point.Frame.BackgroundTransparency = Starred and 0 or 1
            Point.Stroke.Color = Starred and Color3.fromRGB(255, 205, 80) or Color3.fromRGB(150, 148, 162)
        end
    end)

    Tab.SideItem = Item

    Item.MouseEnter:Connect(function()
        TabUtility.PaintSide(Window, Tab, true)
    end)

    Item.MouseLeave:Connect(function()
        TabUtility.PaintSide(Window, Tab, false)
    end)

    Item.MouseButton1Click:Connect(function()
        PageUtility.Show(Window, Tab.PageName)
    end)

    return Item
end

WindowUtility.AddTab = function(Window: { [string]: any }, Config: { [string]: any })
    local Fonts = NightZSettings.Fonts
    local Index = #Window.Tabs + 1
    local PageName = "Tab" .. Index
    local Page = PageUtility.Create(Window, PageName)

    local Tab = {
        Window = Window,
        Name = string.upper(Config.Name),
        Desc = Config.Desc or "",
        Icon = Config.Icon or "settings",
        Index = Index,
        PageName = PageName,
        Page = Page,
        SubTabs = {},
        HasSubTabs = false,
        AddSubTab = TabUtility.AddSubTab,
        AddSection = SectionUtility.AddSection,
        AddToggle = ControlUtility.AddToggle,
        AddButton = ControlUtility.AddButton,
        AddSlider = ControlUtility.AddSlider,
        AddDropdown = ControlUtility.AddDropdown,
        AddInput = ControlUtility.AddInput,
        AddColor = ControlUtility.AddColor,
        AddKeybind = ControlUtility.AddKeybind,
        AddLabel = ControlUtility.AddLabel,
    }

    local Back = InstanceUtility.Create("TextButton", {
        Size = UDim2.fromOffset(44, 44),
        Position = UDim2.fromOffset(268, 132),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.9,
        AutoButtonColor = false,
        Text = "",
    }, Page)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Back)
    InstanceUtility.Icon(Back, "arrow-left", 22, UDim2.fromOffset(11, 11), NightZSettings.White)
    InstanceUtility.Text(Page, "P A G E   /   " .. Tab.Name, 11, Fonts.Bold, Color3.fromRGB(140, 140, 148), UDim2.fromOffset(328, 132))
    InstanceUtility.Text(Page, Tab.Name, 32, Fonts.Heavy, NightZSettings.White, UDim2.fromOffset(326, 146))

    Tab.Pills = InstanceUtility.Create("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(268, 204),
        Size = UDim2.fromOffset(660, 40),
    }, Page)

    InstanceUtility.Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, Tab.Pills)

    Tab.Container = TabUtility.CreateContainer(Page, 0)
    Tab.Container.Position = UDim2.fromOffset(264, 204)
    Tab.Container.Size = UDim2.fromOffset(664, 430)

    Tab.Clip = InstanceUtility.Create("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(264, 262),
        Size = UDim2.fromOffset(664, 372),
        ClipsDescendants = true,
        Visible = false,
    }, Page)

    Tab.Slides = InstanceUtility.Create("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }, Tab.Clip)
    Page.Visible = false

    Back.MouseButton1Click:Connect(function()
        PageUtility.Show(Window, "Page")
    end)

    table.insert(Window.Tabs, Tab)
    Window.TabByPage[PageName] = Tab

    TabUtility.AddCard(Window, Tab, Window.Quick, false)
    TabUtility.AddSideItem(Window, Tab)
    TabUtility.AddCard(Window, Tab, Window.Grid, true)

    return Tab
end

WindowUtility.Dialog = function(Window: { [string]: any }, Config: { [string]: any })
    local Fonts = NightZSettings.Fonts
    local Dialog = {}

    local Shade = InstanceUtility.Create("TextButton", {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.new(0, 0, 0),
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Text = "",
        ZIndex = 40,
    }, Window.Main)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 56) }, Shade)

    local Card = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 1.5),
        Size = UDim2.fromOffset(460, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = NightZSettings.Surface,
    }, Shade)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 26) }, Card)
    InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, Card)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 28), PaddingRight = UDim.new(0, 28), PaddingTop = UDim.new(0, 26), PaddingBottom = UDim.new(0, 24) }, Card)

    local Stroke = InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 1.5 }, Card)

    InstanceUtility.Create("UIGradient", {
        Color = ColorSequence.new(Color3.fromRGB(255, 255, 255)),
        Rotation = 35,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.15),
            NumberSequenceKeypoint.new(0.8, 1),
            NumberSequenceKeypoint.new(1, 1),
        }),
    }, Stroke)

    local title = Config.Title or "YIN HUB"
    InstanceUtility.Text(Card, if string.find(title, "[\128-\255]") then title else string.upper(title), 22, Fonts.Heavy, NightZSettings.White, UDim2.new())

    local Content = InstanceUtility.Text(Card, Config.Content or "", 15, Fonts.Medium, NightZSettings.Muted, UDim2.new())
    Content.AutomaticSize = Enum.AutomaticSize.Y
    Content.Size = UDim2.new(1, 0, 0, 0)
    Content.TextWrapped = true
    Content.LayoutOrder = 1

    local Buttons = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 54),
        BackgroundTransparency = 1,
        LayoutOrder = 2,
    }, Card)

    InstanceUtility.Create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, Buttons)

    Dialog.Close = function()
        InstanceUtility.Slide(Card, { Position = UDim2.fromScale(0.5, 1.5) })
        InstanceUtility.Tween(Shade, 0.5, { BackgroundTransparency = 1 })
        task.delay(0.6, Shade.Destroy, Shade)
    end

    for Order, Info in ipairs(Config.Buttons or { { Name = "OK", Primary = true } }) do
        local Button = InstanceUtility.Create("TextButton", {
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromOffset(0, 42),
            BackgroundColor3 = Info.Primary and NightZSettings.Accent or Color3.new(1, 1, 1),
            BackgroundTransparency = Info.Primary and 0 or 0.9,
            AutoButtonColor = false,
            FontFace = Fonts.Bold,
            Text = Info.Name,
            TextSize = 15,
            TextColor3 = Info.Primary and NightZSettings.OnAccent or NightZSettings.White,
            LayoutOrder = Order,
        }, Buttons)

        InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Button)
        InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 24), PaddingRight = UDim.new(0, 24) }, Button)

        Button.MouseButton1Click:Connect(function()
            Dialog.Close()

            if Info.Callback then
                task.spawn(Info.Callback)
            end
        end)
    end

    InstanceUtility.Tween(Shade, 0.5, { BackgroundTransparency = 0.3 })
    InstanceUtility.Slide(Card, { Position = UDim2.fromScale(0.5, 0.5) })

    return Dialog
end

WindowUtility.Notify = function(Window: { [string]: any }, Config: { [string]: any })
    local Slot = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 82),
        BackgroundTransparency = 1,
    }, Window.Toasts)

    local Card = InstanceUtility.Create("Frame", {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(1.3, 0),
        BackgroundColor3 = NightZSettings.Surface,
    }, Slot)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 20) }, Card)

    local Stroke = InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 1.5 }, Card)

    InstanceUtility.Create("UIGradient", {
        Color = ColorSequence.new(Color3.fromRGB(255, 255, 255)),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.15),
            NumberSequenceKeypoint.new(0.8, 1),
            NumberSequenceKeypoint.new(1, 1),
        }),
    }, Stroke)

    InstanceUtility.Text(Card, string.upper(Config.Title or "YIN HUB"), 16, NightZSettings.Fonts.Heavy, NightZSettings.White, UDim2.fromOffset(20, 16))

    local Content = InstanceUtility.Text(Card, Config.Content or "", 13, NightZSettings.Fonts.Medium, NightZSettings.Muted, UDim2.fromOffset(20, 40))
    Content.AutomaticSize = Enum.AutomaticSize.None
    Content.Size = UDim2.new(1, -40, 0, 32)
    Content.TextWrapped = true
    Content.TextYAlignment = Enum.TextYAlignment.Top
    Content.TextTruncate = Enum.TextTruncate.AtEnd

    InstanceUtility.Slide(Card, { Position = UDim2.new() })

    task.delay(Config.Time or 4, function()
        InstanceUtility.Slide(Card, { Position = UDim2.fromScale(1.3, 0) })
        task.delay(0.8, Slot.Destroy, Slot)
    end)
end

ConfigUtility.Pack = function(Control: { [string]: any })
    local Value = Control.Value

    if typeof(Value) == "Color3" then return { Color = Value:ToHex() } end
    if typeof(Value) == "EnumItem" then return { Key = Value.Name } end

    return Value
end

ConfigUtility.Unpack = function(Value: any)
    if type(Value) ~= "table" then return Value end
    if Value.Color then return Color3.fromHex(Value.Color) end
    if Value.Key then return Enum.KeyCode[Value.Key] end

    return Value
end

ConfigUtility.Save = function(Window: { [string]: any }, Name: string)
    if not writefile then return end

    local out = {}

    for Flag, Control in pairs(Window.Flags) do
        if not Control.NoSave then
            out[Flag] = ConfigUtility.Pack(Control)
        end
    end

    if not isfolder(NightZSettings.Folder) then
        makefolder(NightZSettings.Folder)
    end

    writefile(NightZSettings.Folder .. "/" .. Name .. ".json", HttpService:JSONEncode(out))

    return true
end

ConfigUtility.Load = function(Window: { [string]: any }, Name: string)
    if not readfile then return end
    if not isfile(NightZSettings.Folder .. "/" .. Name .. ".json") then return end

    local ok, data = pcall(HttpService.JSONDecode, HttpService, readfile(NightZSettings.Folder .. "/" .. Name .. ".json"))
    if not ok then return end

    for Flag, Value in pairs(data) do
        if Window.Flags[Flag] and not Window.Flags[Flag].NoSave then
            Window.Flags[Flag].Set(ConfigUtility.Unpack(Value))
        end
    end

    return true
end

WindowUtility.SetOpen = function(Window: { [string]: any }, Open: boolean)
    if false then
        Window.GlassBlur = Instance.new("BlurEffect")
        Window.GlassBlur.Size = 0
        Window.GlassBlur.Parent = game:GetService("Lighting")
        TweenService:Create(Window.GlassBlur, TweenInfo.new(0.45), { Size = 10 }):Play()
    elseif not Open and Window.GlassBlur then
        local Blur = Window.GlassBlur
        Window.GlassBlur = nil
        TweenService:Create(Blur, TweenInfo.new(0.45), { Size = 0 }):Play()
        task.delay(0.5, Blur.Destroy, Blur)
    end

    Window.Open = Open
    Window.Home = if Open then Window.Home or Window.Main.Position else Window.Main.Position
    Window.Main.Visible = true

    local Tween = TweenService:Create(Window.Main, TweenInfo.new(0.45, Enum.EasingStyle.Back, Open and Enum.EasingDirection.Out or Enum.EasingDirection.In), {
        Position = Open and Window.Home or Window.Home + UDim2.fromScale(0, 1.2),
    })

    Window.Sliding = true

    Tween.Completed:Connect(function()
        Window.Sliding = false
        if Window.Open then return end

        Window.Main.Visible = false
    end)

    Tween:Play()
    InstanceUtility.Tween(Window.ToggleStroke, 0.3, { Transparency = Open and 0.2 or 0.6 })
end

-- layered black / white paper-cut waves used as the window background
WindowUtility.BuildWaves = function(Window: { [string]: any })
    local Waves = InstanceUtility.Create("CanvasGroup", {
        Name = "Waves",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        GroupTransparency = 1,
        ZIndex = 1,
    }, Window.Main)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 16) }, Waves)

    -- { centre x, centre y, width, height, rotation, brightness } back to front, dark to light
    local Layers = {
        { 1.05, -0.05, 1.30, 1.45, -18, 70 },
        { 1.03, -0.03, 0.95, 1.05, -26, 125 },
        { 1.01, -0.01, 0.62, 0.70, -20, 185 },
        { 1.00, 0.00, 0.34, 0.38, -28, 245 },
        { -0.05, 1.05, 1.25, 1.40, 16, 70 },
        { -0.03, 1.03, 0.90, 1.00, 24, 125 },
        { -0.01, 1.01, 0.58, 0.64, 18, 185 },
        { 0.00, 1.00, 0.32, 0.36, 26, 245 },
    }

    for Index, Layer in ipairs(Layers) do
        local Light = Layer[6]

        local Blob = InstanceUtility.Create("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(Layer[1], Layer[2]),
            Size = UDim2.fromScale(Layer[3], Layer[4]),
            Rotation = Layer[5],
            BackgroundColor3 = Color3.new(1, 1, 1),
            BorderSizePixel = 0,
            ZIndex = 1,
        }, Waves)

        InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0.5, 0) }, Blob)

        -- bright toward the corner, falling to black away from it
        InstanceUtility.Create("UIGradient", {
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(Light, Light, Light)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(Light * 0.12, Light * 0.12, Light * 0.12)),
            }),
            Rotation = if Index <= 4 then 215 else 35,
        }, Blob)
    end

    Window.Waves = Waves
end

WindowUtility.BuildToggle = function(Window: { [string]: any })
    local Button = InstanceUtility.Create("ImageButton", {
        Name = "Toggle",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 70, 0, 110),
        Size = UDim2.fromOffset(58, 58),
        BackgroundColor3 = NightZSettings.Black,
        AutoButtonColor = false,
        Image = "",
        ZIndex = 10,
    }, Window.Gui)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Button)

    Window.ToggleStroke = InstanceUtility.Create("UIStroke", {
        Color = NightZSettings.Accent,
        Thickness = 1.5,
        Transparency = 0.2,
    }, Button)

    InstanceUtility.Create("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.72, 0.72),
        BackgroundTransparency = 1,
        Image = NightZSettings.Logo,
        ZIndex = 11,
    }, Button)

    local Scale = InstanceUtility.Create("UIScale", { Scale = 1 }, Button)
    local origin
    local start
    local moved = false
    local tracked: InputObject? = nil

    -- keeps the bubble fully inside the screen (edge barrier)
    local Clamp = function(Position: UDim2): UDim2
        local Screen = Window.Gui.AbsoluteSize
        local Half = Button.AbsoluteSize / 2 + Vector2.new(8, 8)

        if Screen.X <= 0 or Screen.Y <= 0 then return Position end

        local x = math.clamp(Position.X.Scale * Screen.X + Position.X.Offset, Half.X, math.max(Half.X, Screen.X - Half.X))
        local y = math.clamp(Position.Y.Scale * Screen.Y + Position.Y.Offset, Half.Y, math.max(Half.Y, Screen.Y - Half.Y))

        return UDim2.fromOffset(x, y)
    end

    Button.InputBegan:Connect(function(Input: InputObject)
        if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then return end

        -- a second finger must not hijack the drag
        if tracked then return end

        tracked = Input
        origin = Input.Position
        start = Button.Position
        moved = false
        InstanceUtility.Tween(Scale, 0.15, { Scale = 0.9 })
    end)

    table.insert(Window.Connections, UserInputService.InputChanged:Connect(function(Input: InputObject)
        if not origin or not tracked then return end

        -- follow only the finger that started on the bubble (mouse moves are fine)
        if Input.UserInputType == Enum.UserInputType.Touch then
            if Input ~= tracked then return end
        elseif Input.UserInputType ~= Enum.UserInputType.MouseMovement then
            return
        end

        local d = Input.Position - origin

        if d.Magnitude > 6 then
            moved = true
        end

        if not moved then return end

        Button.Position = Clamp(UDim2.new(start.X.Scale, start.X.Offset + d.X, start.Y.Scale, start.Y.Offset + d.Y))
    end))

    table.insert(Window.Connections, UserInputService.InputEnded:Connect(function(Input: InputObject)
        if not origin or not tracked then return end
        if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then return end

        -- ignore other fingers lifting
        if Input.UserInputType == Enum.UserInputType.Touch and Input ~= tracked then return end

        origin = nil
        tracked = nil
        InstanceUtility.Tween(Scale, 0.2, { Scale = 1 })

        if moved then
            Button.Position = Clamp(Button.Position)
            return
        end

        WindowUtility.SetOpen(Window, not Window.Open)
    end))

    -- if the screen size changes (rotation, split view) pull the bubble back in
    table.insert(Window.Connections, Window.Gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        Button.Position = Clamp(Button.Position)
    end))

    -- safety net: if it ever ends up off-screen, bring it back
    task.defer(function()
        Button.Position = Clamp(Button.Position)
    end)

    Window.ToggleButton = Button
end

WindowUtility.Fit = function(Window: { [string]: any })
    local Viewport = workspace.CurrentCamera.ViewportSize
    local Size = NightZSettings.Size

    Window.Scale.Scale = math.min(NightZSettings.Scale, (Viewport.X - 24) / Size.X, (Viewport.Y - 24) / Size.Y)
end

WindowUtility.MovePill = function(Window: { [string]: any }, Name: string)
    local Button = Window.NavButtons[Name]
    local s = Window.Scale.Scale

    InstanceUtility.Tween(Window.NavPill, 0.55, {
        Position = UDim2.fromOffset((Button.AbsolutePosition.X - Window.NavList.AbsolutePosition.X) / s, 0),
        Size = UDim2.fromOffset(Button.AbsoluteSize.X / s, 34),
    })
end

WindowUtility.BuildTop = function(Window: { [string]: any }, Config: { [string]: any })
    local Fonts = NightZSettings.Fonts

    local Top = InstanceUtility.Create("Frame", {
        Name = "Top",
        Size = UDim2.new(1, 0, 0, 104),
        BackgroundTransparency = 1,
        ZIndex = 12,
    }, Window.Main)

    InstanceUtility.Create("ImageLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(48, 48),
        Position = UDim2.fromOffset(30, 28),
        Image = NightZSettings.Logo,
    }, Top)

    InstanceUtility.Text(Top, Config.Title or "YIN HUB", 20, Fonts.Heavy, NightZSettings.White, UDim2.fromOffset(92, 31))
    Window.SubOriginal = Config.SubTitle or "P O W E R E D   B Y   Y I N"
    Window.SubLabel = InstanceUtility.Text(Top, Window.SubOriginal, 11, Fonts.Bold, Color3.fromRGB(140, 140, 148), UDim2.fromOffset(93, 56))

    InstanceUtility.Create("Frame", {
        Position = UDim2.new(0, 30, 1, -1),
        Size = UDim2.new(1, -60, 0, 1),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.93,
        BorderSizePixel = 0,
    }, Top)

    local Nav = InstanceUtility.Create("Frame", {
        BackgroundColor3 = Color3.fromRGB(10, 10, 13),
        BackgroundTransparency = 0,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -40, 0, 31),
        Size = UDim2.fromOffset(0, 42),
        AutomaticSize = Enum.AutomaticSize.X,
    }, Top)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Nav)
    InstanceUtility.Create("UIStroke", { Color = Color3.fromRGB(92, 94, 116), Transparency = 0.15, Thickness = 1.5 }, Nav)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4), PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4) }, Nav)

    -- soft glow around the pill
    local Halo = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(1, 12, 1, 12),
        BackgroundTransparency = 1,
        ZIndex = 0,
    }, Nav)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Halo)
    InstanceUtility.Create("UIStroke", { Color = Color3.fromRGB(130, 135, 185), Transparency = 0.88, Thickness = 5 }, Halo)

    Window.NavPill = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(0, 34),
        BackgroundColor3 = Color3.fromRGB(38, 39, 48),
    }, Nav)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 15) }, Window.NavPill)

    Window.NavList = InstanceUtility.Create("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(0, 34),
        AutomaticSize = Enum.AutomaticSize.X,
        ZIndex = 2,
    }, Nav)

    InstanceUtility.Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder }, Window.NavList)

    for Order, Name in ipairs({ "Home", "Page", "About" }) do
        local Button = InstanceUtility.Create("TextButton", {
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromOffset(0, 34),
            BackgroundTransparency = 1,
            AutoButtonColor = false,
            FontFace = Fonts.Bold,
            Text = Name,
            TextSize = 15,
            TextColor3 = Name == "Home" and NightZSettings.White or Color3.fromRGB(186, 184, 204),
            LayoutOrder = Order,
        }, Window.NavList)

        InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 18), PaddingRight = UDim.new(0, 18) }, Button)

        Button.MouseButton1Click:Connect(function()
            PageUtility.Show(Window, Name)
        end)

        Window.NavButtons[Name] = Button
    end

    task.delay(0.2, WindowUtility.MovePill, Window, "Home")

    local origin
    local start

    Top.InputBegan:Connect(function(Input: InputObject)
        if Input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end

        origin = Input.Position
        start = Window.Main.Position
    end)

    Window.DragEnd = UserInputService.InputEnded:Connect(function(Input: InputObject)
        if Input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end

        origin = nil
    end)

    Window.DragMove = UserInputService.InputChanged:Connect(function(Input: InputObject)
        if not origin then return end
        if Input.UserInputType ~= Enum.UserInputType.MouseMovement then return end

        local d = Input.Position - origin
        Window.Main.Position = UDim2.new(start.X.Scale, start.X.Offset + d.X, start.Y.Scale, start.Y.Offset + d.Y)
    end)
end

-- Chat Lives: a button in the top bar that opens a small chat for players running Yin Hub.
-- The transport lives in the main script: it sets Window.ChatSend(text) and calls Window.ChatPush(name, text).
WindowUtility.BuildChat = function(Window: { [string]: any })
    local Fonts = NightZSettings.Fonts
    local Top = Window.Main:FindFirstChild("Top")

    if not Top then return end

    local Unread = 0
    local Muted = false
    local LastSend = 0

    local Button = InstanceUtility.Create("TextButton", {
        Name = "ChatButton",
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -40, 0, 31),
        Size = UDim2.fromOffset(42, 42),
        BackgroundColor3 = Color3.fromRGB(10, 10, 13),
        AutoButtonColor = false,
        Text = "",
        ZIndex = 13,
    }, Top)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Button)
    InstanceUtility.Create("UIStroke", { Color = Color3.fromRGB(92, 94, 116), Transparency = 0.15, Thickness = 1.5 }, Button)

    local Icon = InstanceUtility.Icon(Button, "message-circle", 22, UDim2.fromOffset(10, 10), NightZSettings.White)
    Icon.ZIndex = 14

    local Badge = InstanceUtility.Create("TextLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(1, -2, 0, 4),
        Size = UDim2.fromOffset(18, 18),
        BackgroundColor3 = Color3.fromRGB(226, 60, 60),
        FontFace = Fonts.Bold,
        Text = "0",
        TextSize = 11,
        TextColor3 = Color3.new(1, 1, 1),
        Visible = false,
        ZIndex = 15,
    }, Button)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Badge)

    -- make room: the Home / Page / About pill moves left of the chat button
    for _, Child in ipairs(Top:GetChildren()) do
        if Child:IsA("Frame") and Child.AnchorPoint == Vector2.new(1, 0) and Child.Position.X.Offset == -40 then
            Child.Position = UDim2.new(1, -94, 0, 31)
        end
    end

    local Panel = InstanceUtility.Create("Frame", {
        Name = "ChatPanel",
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -40, 0, 86),
        Size = UDim2.fromOffset(470, 560),
        BackgroundColor3 = Color3.fromRGB(14, 14, 18),
        Visible = false,
        ZIndex = 40,
    }, Window.Main)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 18) }, Panel)
    InstanceUtility.Create("UIStroke", { Color = Color3.fromRGB(92, 94, 116), Transparency = 0.2, Thickness = 1.5 }, Panel)

    local Title = InstanceUtility.Text(Panel, "Chat Lives", 22, Fonts.Heavy, NightZSettings.White, UDim2.fromOffset(20, 14))
    Title.ZIndex = 41
    local Sub = InstanceUtility.Text(Panel, "Only players running Yin Hub see this", 12, Fonts.Medium, Color3.fromRGB(150, 150, 164), UDim2.fromOffset(20, 44))
    Sub.ZIndex = 41

    local Bell = InstanceUtility.Create("TextButton", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -16, 0, 16),
        Size = UDim2.fromOffset(88, 30),
        BackgroundColor3 = Color3.fromRGB(38, 39, 48),
        AutoButtonColor = false,
        FontFace = Fonts.Bold,
        Text = "Alerts On",
        TextSize = 13,
        TextColor3 = NightZSettings.White,
        ZIndex = 41,
    }, Panel)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Bell)

    local List = InstanceUtility.Create("ScrollingFrame", {
        Position = UDim2.fromOffset(14, 78),
        Size = UDim2.new(1, -28, 1, -148),
        BackgroundColor3 = Color3.fromRGB(8, 8, 11),
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(),
        ZIndex = 41,
    }, Panel)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 12) }, List)
    InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, List)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8) }, List)

    local Box = InstanceUtility.Create("TextBox", {
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 14, 1, -14),
        Size = UDim2.new(1, -116, 0, 44),
        BackgroundColor3 = Color3.fromRGB(12, 12, 16),
        FontFace = Fonts.Medium,
        Text = "",
        PlaceholderText = "Message (max 44 letters)",
        PlaceholderColor3 = Color3.fromRGB(140, 140, 156),
        TextColor3 = NightZSettings.White,
        TextSize = 16,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
        ZIndex = 41,
    }, Panel)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Box)
    InstanceUtility.Create("UIStroke", { Color = Color3.fromRGB(92, 94, 116), Transparency = 0.2, Thickness = 1 }, Box)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }, Box)

    local Send = InstanceUtility.Create("TextButton", {
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -14, 1, -14),
        Size = UDim2.fromOffset(88, 44),
        BackgroundColor3 = Color3.fromRGB(226, 226, 232),
        AutoButtonColor = false,
        FontFace = Fonts.Bold,
        Text = "Send",
        TextSize = 16,
        TextColor3 = Color3.fromRGB(12, 12, 16),
        ZIndex = 41,
    }, Panel)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Send)

    local Order = 0

    local function Escape(Text: string): string
        return (string.gsub(string.gsub(string.gsub(Text, "&", "&amp;"), "<", "&lt;"), ">", "&gt;"))
    end

    local function NameColor(Name: string): string
        local Sum = 0

        for i = 1, #Name do Sum += string.byte(Name, i) end

        local Colors = { "#7fd0ff", "#ffb36b", "#9af0a3", "#f59ad0", "#c8a6ff", "#ffe27a" }

        return Colors[Sum % #Colors + 1]
    end

    local function AddLine(Name: string, Text: string, Own: boolean?, UserId: number?, Tag: string?)
        Order += 1

        local Row = InstanceUtility.Create("Frame", {
            Name = "ChatLine",
            Size = UDim2.new(1, 0, 0, 44),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            LayoutOrder = Order,
            ZIndex = 42,
        }, List)

        local Avatar = InstanceUtility.Create("ImageLabel", {
            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.fromOffset(42, 42),
            BackgroundColor3 = Color3.fromRGB(30, 30, 38),
            Image = UserId and string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", UserId) or (NightZSettings.Logo or ""),
            ZIndex = 43,
        }, Row)

        InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Avatar)
        InstanceUtility.Create("UIStroke", { Color = Tag and Color3.fromRGB(255, 207, 74) or (Own and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(92, 94, 116)), Transparency = Tag and 0 or 0.3, Thickness = Tag and 2.5 or 1.5 }, Avatar)

        InstanceUtility.Create("TextLabel", {
            Position = UDim2.fromOffset(52, 0),
            Size = UDim2.new(1, -52, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            FontFace = Fonts.Medium,
            RichText = true,
            Text = string.format("<font color=\"%s\"><b>%s</b></font>%s\n%s", Tag and "#ffcf4a" or (Own and "#ffffff" or NameColor(Name)), Escape(Name), Tag and string.format("  <font color=\"#ffcf4a\"><b>[%s]</b></font>", Escape(Tag)) or "", Escape(Text)),
            TextSize = 15,
            TextColor3 = Color3.fromRGB(214, 214, 224),
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            ZIndex = 43,
        }, Row)

        local Lines = {}

        for _, Child in ipairs(List:GetChildren()) do
            if Child.Name == "ChatLine" then table.insert(Lines, Child) end
        end

        table.sort(Lines, function(a, b) return a.LayoutOrder < b.LayoutOrder end)

        while #Lines > 60 do
            table.remove(Lines, 1):Destroy()
        end

        task.defer(function()
            List.CanvasPosition = Vector2.new(0, 1e6)
        end)
    end

    local function SetUnread(Count: number)
        Unread = Count
        Badge.Visible = Count > 0
        Badge.Text = Count > 9 and "9+" or tostring(Count)
    end

    AddLine("Yin Hub", "Chat Lives is on. Only players running Yin Hub in this server can read it.", false)

    Window.ChatOpen = function(Open: boolean?)
        if Open == nil then Open = not Panel.Visible end

        Panel.Visible = Open

        if Open then SetUnread(0) end
    end

    Window.ChatPush = function(Name: string, Text: string, UserId: number?, Tag: string?)
        AddLine(Name, Text, false, UserId, Tag)

        if Panel.Visible then return end

        SetUnread(Unread + 1)

        if not Muted then
            Window.Notify({ Title = Tag and (Name .. " [" .. Tag .. "]") or Name, Content = string.sub(Text, 1, 80), Time = 4 })
        end
    end

    local function Submit()
        local Text = string.gsub(Box.Text, "^%s+", "")
        Text = string.gsub(Text, "%s+$", "")

        if Text == "" then return end

        if os.clock() - LastSend < 2 then
            AddLine("Yin Hub", "Slow down, wait 2 seconds between messages.", false)
            return
        end

        if not Window.ChatSend then
            AddLine("Yin Hub", "Chat is not ready yet.", false)
            return
        end

        LastSend = os.clock()
        -- chat lines travel as invisible characters and Roblox caps a message at 200 characters
        Text = string.sub(Text, 1, 44)

        while #Text > 0 and not utf8.len(Text) do
            Text = string.sub(Text, 1, -2)
        end

        Box.Text = ""

        local ok, sent = pcall(Window.ChatSend, Text)

        local Self = Window.ChatSelf

        AddLine(Self and Self.Name or "You", Text, true, Players.LocalPlayer.UserId, Self and Self.Tag)

        if not ok or sent == false then
            AddLine("Yin Hub", "Server chat blocked, nobody received that.", false)
        end
    end

    Send.MouseButton1Click:Connect(Submit)

    Box.FocusLost:Connect(function(Enter: boolean)
        if Enter then Submit() end
    end)

    Bell.MouseButton1Click:Connect(function()
        Muted = not Muted
        Bell.Text = Muted and "Alerts Off" or "Alerts On"
        Bell.BackgroundColor3 = Muted and Color3.fromRGB(70, 36, 36) or Color3.fromRGB(38, 39, 48)
    end)

    Button.MouseButton1Click:Connect(function()
        Window.ChatOpen()
    end)

    -- transport: lines travel as invisible characters in the normal server chat, so only players
    -- running Yin Hub can read them. Handled here so the library works with any main script version.
    local TextChatService = game:GetService("TextChatService")
    local Me = Players.LocalPlayer
    local Owners = { [9670879660] = true }
    local OwnerName = "Ashley"
    local ZW = { [0] = 0x200B, 0x200C, 0x200D, 0x2060 }
    local ZWBack = { [0x200B] = 0, [0x200C] = 1, [0x200D] = 2, [0x2060] = 3 }
    local Seen = {}

    if Owners[Me.UserId] then
        Window.ChatSelf = { Name = OwnerName, Tag = "Owner" }
    end

    local function Encode(Text: string): string
        local Out = {}

        for i = 1, #Text do
            local b = string.byte(Text, i)

            for _, d in ipairs({ b // 64, (b // 16) % 4, (b // 4) % 4, b % 4 }) do
                table.insert(Out, utf8.char(ZW[d]))
            end
        end

        return table.concat(Out)
    end

    local function Decode(Text: string): string?
        local Digits = {}

        for _, Code in utf8.codes(Text) do
            local d = ZWBack[Code]

            if d then table.insert(Digits, d) end
        end

        if #Digits < 16 or #Digits % 4 ~= 0 then return nil end

        local Bytes = {}

        for i = 1, #Digits, 4 do
            table.insert(Bytes, string.char(Digits[i] * 64 + Digits[i + 1] * 16 + Digits[i + 2] * 4 + Digits[i + 3]))
        end

        local Plain = table.concat(Bytes)

        if string.sub(Plain, 1, 4) ~= "YIN\1" then return nil end

        return string.sub(Plain, 5)
    end

    local function Receive(UserId: number?, Text: string)
        if not UserId or UserId == Me.UserId then return end

        local Line = Decode(Text)

        if not Line then return end

        if os.clock() - (Seen[UserId] or 0) < 1 then return end

        Seen[UserId] = os.clock()
        Line = string.sub(Line, 1, 44)

        while #Line > 0 and not utf8.len(Line) do
            Line = string.sub(Line, 1, -2)
        end

        if Line == "" then return end

        local Who = Players:GetPlayerByUserId(UserId)

        if Owners[UserId] then
            Window.ChatPush(OwnerName, Line, UserId, "Owner")
        else
            Window.ChatPush(Who and Who.DisplayName or "?", Line, UserId)
        end
    end

    pcall(function()
        TextChatService.MessageReceived:Connect(function(Message)
            Receive(Message.TextSource and Message.TextSource.UserId, Message.Text)
        end)
    end)

    pcall(function()
        if TextChatService.ChatVersion == Enum.ChatVersion.LegacyChatService then
            local function Hook(Player: Player)
                Player.Chatted:Connect(function(Text: string)
                    Receive(Player.UserId, Text)
                end)
            end

            for _, Player in ipairs(Players:GetPlayers()) do Hook(Player) end

            Players.PlayerAdded:Connect(Hook)
        end
    end)

    Window.ChatSend = function(Text: string)
        local Payload = Encode("YIN\1" .. string.sub(tostring(Text), 1, 44))
        local Sent = false

        pcall(function()
            local Channels = TextChatService:FindFirstChild("TextChannels")
            local Channel = Channels and Channels:FindFirstChild("RBXGeneral")

            if Channel then
                Channel:SendAsync(Payload)
                Sent = true
            end
        end)

        if not Sent then
            pcall(function()
                game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer(Payload, "All")
                Sent = true
            end)
        end

        return Sent
    end
end

WindowUtility.BuildStage = function(Window: { [string]: any })
    local Main = Window.Main

    -- White glow built from layered circles (no image asset, so it can't be red)
    Window.GlowImage = InstanceUtility.Create("CanvasGroup", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(480, 380),
        Size = UDim2.fromOffset(1100, 620),
        GroupTransparency = 0.35,
        ZIndex = 1,
    }, Main)

    for i = 0, 15 do
        local Layer = InstanceUtility.Create("Frame", {
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BackgroundTransparency = 0.985,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1 - i * 0.06, 1 - i * 0.06),
        }, Window.GlowImage)

        InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0.5, 0) }, Layer)
    end

    Window.Ghost = InstanceUtility.Create("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(300, 96),
        Position = UDim2.fromOffset(0, NightZSettings.GhostY),
        FontFace = NightZSettings.Fonts.Heavy,
        Text = "YIN",
        TextSize = 96,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextTransparency = 0.74,
        ZIndex = 2,
    }, Main)

    InstanceUtility.Create("UIScale", { Scale = 3.2 }, Window.Ghost)

    Window.Viewport = InstanceUtility.Create("ViewportFrame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Ambient = Color3.new(1, 1, 1),
        LightColor = Color3.new(0, 0, 0),
        LightDirection = Vector3.new(0, -1, 0),
        ZIndex = 3,
    }, Main)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 16) }, Window.Viewport)

    Window.Camera = InstanceUtility.Create("Camera", { FieldOfView = 17 }, Window.Viewport)
    Window.Viewport.CurrentCamera = Window.Camera

    Window.Dim = InstanceUtility.Create("Frame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(4, 4, 5),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 4,
    }, Main)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 16) }, Window.Dim)
end

-- the dictionary for the picked language (English = none)
LanguageUtility.Active = function(Window: { [string]: any })
    if Window.Language == "Tiếng Việt" then return Window.Dictionary end

    return Window.Translations and Window.Translations[Window.Language]
end

LanguageUtility.Translate = function(Window: { [string]: any }, Item: Instance)
    if not Item:IsA("TextLabel") and not Item:IsA("TextButton") then return end

    local Dictionary = LanguageUtility.Active(Window)
    local english = Item:GetAttribute("En")

    if not english then
        english = Item.Text

        -- tag the text if any language knows it, so switching back and forth works
        local Known = (Window.Dictionary or {})[english]

        for _, Other in pairs(Window.Translations or {}) do
            Known = Known or Other[english]
        end

        if not Known then return end

        Item:SetAttribute("En", english)
    end

    local translated = Dictionary and Dictionary[english]
    Item.Text = translated or english
end

LanguageUtility.Say = function(Text: string)
    local Window = LanguageUtility.Window
    local Dictionary = Window and LanguageUtility.Active(Window)

    if not Dictionary then return Text end

    local parts = {}

    for part in string.gmatch(Text, "[^,]+") do
        part = string.gsub(part, "^%s+", "")
        table.insert(parts, Dictionary[part] or part)
    end

    return table.concat(parts, ", ")
end

LanguageUtility.Apply = function(Window: { [string]: any })
    for _, Item in Window.Gui:GetDescendants() do
        LanguageUtility.Translate(Window, Item)
    end

    for Dropdown in LanguageUtility.Dropdowns do
        pcall(Dropdown.Refresh)
    end
end

DeviceUtility.Read = function()
    local ok, kind = pcall(function()
        return HttpService:JSONDecode(readfile(NightZSettings.DevicePath)).Device
    end)

    return if ok and (kind == "Strong" or kind == "Weak") then kind else nil
end

DeviceUtility.Apply = function(Window: { [string]: any }, Kind: string)
    pcall(function()
        if not isfolder("NightZ") then
            makefolder("NightZ")
        end

        writefile(NightZSettings.DevicePath, HttpService:JSONEncode({ Device = Kind }))
    end)

    DeviceUtility.Blur(Window, false)
    Window.Lite = true -- car removed: always use the clean banner
    Window.Banner.Visible = true
    Window.Settled = nil
    Window.Queue = {}

    IntroUtility.Prepare(Window)
    task.spawn(IntroUtility.Play, Window)
end

DeviceUtility.Blur = function(Window: { [string]: any }, On: boolean)
    if On and not Window.SetupBlur then
        Window.SetupBlur = Instance.new("BlurEffect")
        Window.SetupBlur.Size = 0
        Window.SetupBlur.Parent = game:GetService("Lighting")
        TweenService:Create(Window.SetupBlur, TweenInfo.new(0.5), { Size = 14 }):Play()
    elseif not On and Window.SetupBlur then
        local Blur = Window.SetupBlur
        Window.SetupBlur = nil
        TweenService:Create(Blur, TweenInfo.new(0.6), { Size = 0 }):Play()
        task.delay(0.7, Blur.Destroy, Blur)
    end
end

DeviceUtility.Ask = function(Window: { [string]: any }, Config: { [string]: any }, Device: string?)
    if (not Config.Language and Config.OnLanguage) or not Device then
        DeviceUtility.Blur(Window, true)
    end

    if not Config.Language and Config.OnLanguage then
        WindowUtility.Dialog(Window, {
            Title = "LANGUAGE / NGÔN NGỮ",
            Content = "Pick the hub language.\nChọn ngôn ngữ cho hub.",
            Buttons = {
                { Name = "English", Callback = function()
                    Config.Language = "English"
                    pcall(Config.OnLanguage, "English")
                    DeviceUtility.Ask(Window, Config, Device)
                end },
                { Name = "Tiếng Việt", Primary = true, Callback = function()
                    Config.Language = "Tiếng Việt"
                    pcall(Config.OnLanguage, "Tiếng Việt")
                    DeviceUtility.Ask(Window, Config, Device)
                end },
            },
        })

        return
    end

    if Device then
        DeviceUtility.Blur(Window, false)
        task.spawn(IntroUtility.Play, Window)

        return
    end

    local isVietnamese = Config.Language == "Tiếng Việt"

    WindowUtility.Dialog(Window, {
        Title = if isVietnamese then "THIẾT BỊ CỦA BẠN" else "YOUR DEVICE",
        Content = if isVietnamese
            then "Máy mạnh: có siêu xe 3D làm nền giao diện, rất đẹp nhưng nặng.\nMáy yếu / điện thoại: bỏ xe, thay bằng banner nhẹ.\nĐổi lại được trong Settings."
            else "Strong PC: a 3D supercar sits behind the interface, looks great but heavy.\nWeak PC / phone: no car, a light banner instead.\nYou can change this later in Settings.",
        Buttons = {
            { Name = if isVietnamese then "Máy Yếu" else "Weak", Callback = function()
                DeviceUtility.Apply(Window, "Weak")
            end },
            { Name = if isVietnamese then "Máy Mạnh" else "Strong", Primary = true, Callback = function()
                DeviceUtility.Apply(Window, "Strong")
            end },
        },
    })
end

IntroUtility.Prepare = function(Window: { [string]: any })
    Window.Pose = CameraUtility.Copy(NightZSettings.Poses.Intro)
    Window.Goal = NightZSettings.Poses.Intro
    Window.Viewport.Ambient = Color3.new(0, 0, 0)
    Window.Viewport.ImageTransparency = 1
    Window.Main.BackgroundColor3 = Color3.new(0, 0, 0)
    Window.Layout.Position = UDim2.fromScale(0, 1)
    Window.SidePanel.Position = UDim2.fromOffset(30, 118 + 720)
    Window.Main.Top.Position = UDim2.fromOffset(0, -120)
    Window.Ghost.TextTransparency = 1
    Window.GlowImage.GroupTransparency = 1
    Window.Topo.ImageTransparency = 1
    Window.Waves.GroupTransparency = 1
end

IntroUtility.AddCover = function(Window: { [string]: any }, Sign: number)
    local side = if Sign > 0 then 1 else 0

    local Cover = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(side, 0),
        BackgroundColor3 = Color3.new(0, 0, 0),
        BorderSizePixel = 0,
        Position = UDim2.fromScale(side, 0),
        Size = UDim2.fromScale(0.5, 1),
        ZIndex = 4,
    }, Window.Main)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 56) }, Cover)

    TweenService:Create(Cover, TweenInfo.new(NightZSettings.IntroWipe, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        Size = UDim2.fromScale(0.17, 1),
    }):Play()

    task.delay(NightZSettings.IntroWipe, function()
        TweenService:Create(Cover, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Size = UDim2.fromScale(0, 1),
        }):Play()
    end)

    return Cover
end

IntroUtility.Finish = function(Window: { [string]: any })
    InstanceUtility.Slide(Window.Layout, { Position = UDim2.fromScale(-PageUtility.GetSlot(Window.Current), 0) })
    InstanceUtility.Slide(Window.Main.Top, { Position = UDim2.new() })
    InstanceUtility.Slide(Window.SidePanel, { Position = UDim2.fromOffset(30, 118) })
    InstanceUtility.Tween(Window.Main, 1.2, { BackgroundColor3 = Color3.new(1, 1, 1) })
    InstanceUtility.Tween(Window.Ghost, 1.2, { TextTransparency = 0.74 })
    InstanceUtility.Tween(Window.GlowImage, 1.2, { GroupTransparency = 0.35 })
    InstanceUtility.Tween(Window.Topo, 1.2, { ImageTransparency = 1 })
    InstanceUtility.Tween(Window.Waves, 1.2, { GroupTransparency = 0.42 })
end

IntroUtility.Play = function(Window: { [string]: any })
    if not Window.Lite and not Window.Car then
        CarUtility.Load(Window)
    end

    if not Window.Car or Window.Lite then
        IntroUtility.Finish(Window)

        return
    end

    local Covers = { IntroUtility.AddCover(Window, 1), IntroUtility.AddCover(Window, -1) }

    Window.Viewport.ImageTransparency = 0
    task.wait(NightZSettings.IntroWipe + NightZSettings.IntroHold)

    for _, Cover in ipairs(Covers) do
        Cover:Destroy()
    end

    CameraUtility.Go(Window, { NightZSettings.Poses.IntroNear })
    InstanceUtility.Tween(Window.Viewport, NightZSettings.IntroReveal, { Ambient = Color3.new(1, 1, 1) })
    task.wait(NightZSettings.IntroReveal * 0.7)

    CameraUtility.Go(Window, { NightZSettings.Poses.Home })
    task.wait(0.55)

    IntroUtility.Finish(Window)
end

NightZ.CreateWindow = function(Config: { [string]: any })
    local Window = {
        Pages = {},
        Tabs = {},
        TabByPage = {},
        NavButtons = {},
        Flags = {},
        Index = {},
        Connections = {},
        Current = "Home",
        Open = true,
        Hover = 1,
        Queue = {},
        Speed = 1.5,
        Pose = CameraUtility.Copy(NightZSettings.Poses.Home),
        Goal = NightZSettings.Poses.Home,
        AddTab = WindowUtility.AddTab,
        AddRawTab = WindowUtility.AddTab,
    }

    LanguageUtility.Window = Window

    Window.Gui = InstanceUtility.Create("ScreenGui", {
        Name = game:GetService("HttpService"):GenerateGUID(false):gsub("-", ""):sub(1, 12),
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        DisplayOrder = 9999,
    }, InstanceUtility.GetHost(Config.NoGethui))

    Window.Toasts = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -24, 1, -24),
        Size = UDim2.fromOffset(340, 600),
        BackgroundTransparency = 1,
        ZIndex = 5,
    }, Window.Gui)

    InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 10), VerticalAlignment = Enum.VerticalAlignment.Bottom, SortOrder = Enum.SortOrder.LayoutOrder }, Window.Toasts)

    Window.Main = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(NightZSettings.Size.X, NightZSettings.Size.Y),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0,
        ClipsDescendants = true,
    }, Window.Gui)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 16) }, Window.Main)

    -- smooth black to white-grey gradient on the window frame
    InstanceUtility.Create("UIGradient", {
        Rotation = 40,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(58, 58, 64)),
            ColorSequenceKeypoint.new(0.35, Color3.fromRGB(28, 28, 31)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(6, 6, 7)),
        }),
    }, Window.Main)

    local FrameStroke = InstanceUtility.Create("UIStroke", { Color = Color3.fromRGB(255, 255, 255), Transparency = 0, Thickness = 2.2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Window.Main)

    -- white / black line that glides around the window edge
    local FrameLine = InstanceUtility.Create("UIGradient", {
        Rotation = 0,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(0.22, Color3.fromRGB(12, 12, 14)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(0.72, Color3.fromRGB(12, 12, 14)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
        }),
    }, FrameStroke)

    table.insert(Window.Connections, RunService.Heartbeat:Connect(function()
        if Window.Open then
            FrameLine.Rotation = (os.clock() * 60) % 360
        end
    end))

    Window.Scale = InstanceUtility.Create("UIScale", { Scale = NightZSettings.Scale }, Window.Main)
    WindowUtility.Fit(Window)
    table.insert(Window.Connections, workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
        WindowUtility.Fit(Window)
    end))

    Window.Topo = InstanceUtility.Create("ImageLabel", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Image = NightZSettings.Topo,
        ImageColor3 = Color3.fromRGB(255, 255, 255),
        ImageTransparency = 1,
        ScaleType = Enum.ScaleType.Crop,
    }, Window.Main)

    WindowUtility.BuildWaves(Window)
    WindowUtility.BuildStage(Window)
    Window.Layout = InstanceUtility.Create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 5 }, Window.Main)

    PageUtility.BuildHome(Window, Config)
    PageUtility.BuildPage(Window)
    PageUtility.BuildAbout(Window, Config)
    WindowUtility.BuildTop(Window, Config)
    pcall(WindowUtility.BuildChat, Window)

    local device = "Weak" -- car removed: skip the device question
    Window.Lite = true
    Window.Banner.Visible = true

    IntroUtility.Prepare(Window)

    task.defer(DeviceUtility.Ask, Window, Config, device)

    -- Dynamic Island banner: Window.Island(Text, Heading?) opens a black pill at the top centre
    local IslandToken = 0

    Window.Island = function(Text: string, Heading: string?)
        pcall(function()
            IslandToken += 1
            local Token = IslandToken

            local Old = Window.Gui:FindFirstChild("YinIsland")

            if Old then Old:Destroy() end

            local Fonts = NightZSettings.Fonts

            local Island = InstanceUtility.Create("Frame", {
                Name = "YinIsland",
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.new(0.5, 0, 0, 6),
                Size = UDim2.fromOffset(120, 34),
                BackgroundColor3 = Color3.new(0, 0, 0),
                ClipsDescendants = true,
                ZIndex = 50,
            }, Window.Gui)

            InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 17) }, Island)
            InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = 0.85 }, Island)

            InstanceUtility.Create("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(16, 7),
                Size = UDim2.new(1, -32, 0, 14),
                FontFace = Fonts.Bold,
                Text = Heading or "YIN HUB  ·  ANNOUNCEMENT",
                TextSize = 11,
                TextColor3 = Color3.fromRGB(160, 160, 168),
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = 51,
            }, Island)

            InstanceUtility.Create("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(16, 23),
                Size = UDim2.new(1, -32, 0, 22),
                FontFace = Fonts.Bold,
                Text = Text,
                TextSize = 15,
                TextColor3 = Color3.new(1, 1, 1),
                TextWrapped = true,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                ZIndex = 51,
            }, Island)

            for _, Label in ipairs(Island:GetChildren()) do
                if Label:IsA("TextLabel") then
                    Label.TextColor3 = Color3.new(1, 1, 1)

                    InstanceUtility.Create("UIGradient", {
                        Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
                            ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 150, 158)),
                        }),
                    }, Label)
                end
            end

            TweenService:Create(Island, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Size = UDim2.fromOffset(380, 58),
            }):Play()

            task.delay(7, function()
                if Token ~= IslandToken or not Island.Parent then return end

                local Close = TweenService:Create(Island, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    Size = UDim2.fromOffset(120, 34),
                })

                Close:Play()
                Close.Completed:Wait()

                if Token == IslandToken then Island:Destroy() end
            end)
        end)
    end

    -- stats pill: avatar, ping, fps, players (black with white icons)
    do
        local Fonts = NightZSettings.Fonts
        local White = Color3.new(1, 1, 1)

        local Pill = InstanceUtility.Create("Frame", {
            Name = "Stats",
            Active = true,
            Visible = false,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -12, 0, 58),
            Size = UDim2.fromOffset(0, 40),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            BackgroundTransparency = 0.08,
            ZIndex = 20,
        }, Window.Gui)

        InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Pill)
        InstanceUtility.Create("UIStroke", { Color = White, Transparency = 0.88, Thickness = 1 }, Pill)
        InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 16) }, Pill)
        InstanceUtility.Create("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 12),
        }, Pill)

        local Order = 0
        local NextOrder = function()
            Order += 1

            return Order
        end

        -- avatar
        local Avatar = InstanceUtility.Create("ImageLabel", {
            Size = UDim2.fromOffset(26, 26),
            BackgroundColor3 = Color3.fromRGB(34, 34, 37),
            LayoutOrder = NextOrder(),
            ZIndex = 21,
        }, Pill)

        InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Avatar)

        task.spawn(function()
            local ok, Image = pcall(Players.GetUserThumbnailAsync, Players, Players.LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)

            if ok then
                Avatar.Image = Image
            end
        end)

        local AddItem = function(Draw: (Frame) -> (), Suffix: string)
            local Item = InstanceUtility.Create("Frame", {
                Size = UDim2.fromOffset(0, 40),
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                LayoutOrder = NextOrder(),
                ZIndex = 21,
            }, Pill)

            InstanceUtility.Create("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 7),
            }, Item)

            local Icon = InstanceUtility.Create("Frame", { Size = UDim2.fromOffset(16, 16), BackgroundTransparency = 1, LayoutOrder = 1, ZIndex = 21 }, Item)
            Draw(Icon)

            local Value = InstanceUtility.Create("TextLabel", {
                Size = UDim2.fromOffset(0, 40),
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                FontFace = Fonts.Bold,
                Text = "0",
                TextSize = 14,
                TextColor3 = White,
                LayoutOrder = 2,
                ZIndex = 21,
            }, Item)

            InstanceUtility.Create("TextLabel", {
                Size = UDim2.fromOffset(0, 40),
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                FontFace = Fonts.Medium,
                Text = Suffix,
                TextSize = 14,
                TextColor3 = Color3.fromRGB(190, 190, 196),
                LayoutOrder = 3,
                ZIndex = 21,
            }, Item)

            return Value
        end

        local AddDivider = function()
            InstanceUtility.Create("Frame", {
                Size = UDim2.fromOffset(1, 18),
                BackgroundColor3 = White,
                BackgroundTransparency = 0.82,
                BorderSizePixel = 0,
                LayoutOrder = NextOrder(),
                ZIndex = 21,
            }, Pill)
        end

        -- white icons drawn from frames
        local Ping = AddItem(function(Icon: Frame)
            for Index = 1, 3 do
                local Height = 4 + Index * 4
                local Bar = InstanceUtility.Create("Frame", {
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.fromOffset((Index - 1) * 6, 16),
                    Size = UDim2.fromOffset(4, Height),
                    BackgroundColor3 = White,
                    BorderSizePixel = 0,
                    ZIndex = 21,
                }, Icon)

                InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 2) }, Bar)
            end
        end, "ms")

        AddDivider()

        local Fps = AddItem(function(Icon: Frame)
            local Ring = InstanceUtility.Create("Frame", { Size = UDim2.fromOffset(16, 16), BackgroundTransparency = 1, ZIndex = 21 }, Icon)
            InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Ring)
            InstanceUtility.Create("UIStroke", { Color = White, Thickness = 2 }, Ring)

            local Needle = InstanceUtility.Create("Frame", {
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.fromOffset(8, 9),
                Size = UDim2.fromOffset(2, 6),
                BackgroundColor3 = White,
                BorderSizePixel = 0,
                Rotation = 40,
                ZIndex = 21,
            }, Icon)

            InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Needle)
        end, "fps")

        AddDivider()

        local Count = AddItem(function(Icon: Frame)
            local Head = InstanceUtility.Create("Frame", {
                Position = UDim2.fromOffset(4, 0),
                Size = UDim2.fromOffset(8, 8),
                BackgroundColor3 = White,
                BorderSizePixel = 0,
                ZIndex = 21,
            }, Icon)

            InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Head)

            local Body = InstanceUtility.Create("Frame", {
                Position = UDim2.fromOffset(1, 10),
                Size = UDim2.fromOffset(14, 6),
                BackgroundColor3 = White,
                BorderSizePixel = 0,
                ZIndex = 21,
            }, Icon)

            InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 4) }, Body)
        end, "players")

        -- drag the pill anywhere (so it never sits behind a notch or camera cutout)
        local DragOrigin, DragStart

        Pill.InputBegan:Connect(function(Input: InputObject)
            if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then return end

            DragOrigin = Input.Position
            DragStart = Pill.Position
        end)

        table.insert(Window.Connections, UserInputService.InputChanged:Connect(function(Input: InputObject)
            if not DragOrigin then return end
            if Input.UserInputType ~= Enum.UserInputType.MouseMovement and Input.UserInputType ~= Enum.UserInputType.Touch then return end

            local Delta = Input.Position - DragOrigin

            Pill.Position = UDim2.new(DragStart.X.Scale, DragStart.X.Offset + Delta.X, DragStart.Y.Scale, DragStart.Y.Offset + Delta.Y)
        end))

        table.insert(Window.Connections, UserInputService.InputEnded:Connect(function(Input: InputObject)
            if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then return end

            DragOrigin = nil
        end))

        -- Info tab toggle calls this
        Window.SetStats = function(On: boolean)
            Pill.Visible = On == true
        end

        local Frames, Elapsed = 0, 0

        table.insert(Window.Connections, RunService.Heartbeat:Connect(function(dt: number)
            Frames += 1
            Elapsed += dt

            if Elapsed < 0.5 then return end

            if not Pill.Visible then Frames, Elapsed = 0, 0 return end

            Fps.Text = tostring(math.floor(Frames / Elapsed + 0.5))
            Frames, Elapsed = 0, 0

            local Latency = math.floor(Players.LocalPlayer:GetNetworkPing() * 2000)
            Ping.Text = tostring(Latency)
            Count.Text = tostring(#Players:GetPlayers())
        end))
    end


    Window.Step = RunService.Heartbeat:Connect(function(dt: number)
        CameraUtility.Step(Window, dt)
    end)

    Window.SetDevice = function(Kind: string)
        DeviceUtility.Apply(Window, Kind)
    end

    Window.Restart = function()
        Config.Language = nil
        pcall(delfile, NightZSettings.DevicePath)
        IntroUtility.Prepare(Window)
        DeviceUtility.Ask(Window, Config, nil)
    end

    Window.SetLanguage = function(Language: string)
        Window.Language = Language
        LanguageUtility.Apply(Window)
    end

    Window.LanguageHook = Window.Gui.DescendantAdded:Connect(function(Item: Instance)
        if not LanguageUtility.Active(Window) then return end

        task.defer(LanguageUtility.Translate, Window, Item)
    end)

    Window.Key = UserInputService.InputBegan:Connect(function(Input: InputObject, Processed: boolean)
        if Processed then return end
        if Input.KeyCode ~= NightZSettings.ToggleKey then return end

        WindowUtility.SetOpen(Window, not Window.Open)
    end)

    WindowUtility.BuildToggle(Window)

    Window.SetOpen = function(Open: boolean)
        WindowUtility.SetOpen(Window, Open)
    end

    Window.Show = function(Name: string)
        PageUtility.Show(Window, Name)
    end

    Window.Notify = function(Info: { [string]: any })
        WindowUtility.Notify(Window, Info)
    end

    Window.Save = function(Name: string)
        return ConfigUtility.Save(Window, Name)
    end

    Window.Load = function(Name: string)
        return ConfigUtility.Load(Window, Name)
    end

    Window.Dialog = function(Info: { [string]: any })
        return WindowUtility.Dialog(Window, Info)
    end

    Window.Destroy = function()
        if Window.GlassBlur then
            Window.GlassBlur:Destroy()
            Window.GlassBlur = nil
        end

        if Window.SetupBlur then
            Window.SetupBlur:Destroy()
        end

        Window.LanguageHook:Disconnect()
        Window.Step:Disconnect()
        Window.Key:Disconnect()
        Window.DragEnd:Disconnect()
        Window.DragMove:Disconnect()

        for _, Connection in ipairs(Window.Connections) do
            Connection:Disconnect()
        end

        Window.Gui:Destroy()
    end

    return Window
end

return NightZ
