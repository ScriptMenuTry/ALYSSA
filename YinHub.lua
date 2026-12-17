local Players: Players = game:GetService("Players")
local TweenService: TweenService = game:GetService("TweenService")
local RunService: RunService = game:GetService("RunService")
local UserInputService: UserInputService = game:GetService("UserInputService")
local CoreGui: CoreGui = game:GetService("CoreGui")
local InsertService: InsertService = game:GetService("InsertService")
local HttpService: HttpService = game:GetService("HttpService")

local NightZSettings = {
    Logo = "rbxassetid://88323059557178",
    Glow = "rbxassetid://127417757716538",
    Topo = "rbxassetid://112912821686427",
    DevicePath = "YinZ/Device.json",
    Size = Vector2.new(960, 660),
    Accent = Color3.fromRGB(255, 255, 255),
    AccentDeep = Color3.fromRGB(38, 38, 42),
    OnAccent = Color3.fromRGB(10, 10, 12),
    Surface = Color3.fromRGB(27, 27, 30),
    Black = Color3.fromRGB(19, 19, 21),
    White = Color3.fromRGB(250, 250, 250),
    Muted = Color3.fromRGB(255, 232, 234),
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
    Dim = { Home = 1, Page = 1, Tab = 1, About = 1 },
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
            ColorSequenceKeypoint.new(0, Color3.fromRGB(212, 30, 46)),
            ColorSequenceKeypoint.new(0.55, Color3.fromRGB(230, 80, 94)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(244, 146, 158)),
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

-- selected tab = solid black pill with a white outline, the rest stay glassy
PageUtility.PaintItem = function(Window: { [string]: any }, Tab: { [string]: any }, Hover: boolean, Current: string?)
    local Active = (Current or Window.Current) == Tab.PageName
    local Item = Tab.SideItem
    local Red = Color3.fromRGB(226, 32, 46)

    Tab.SideActive = Active

    if Active then
        -- selected: smooth red gradient pill, white round icon with a red icon
        Tab.SideGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 84, 96)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(168, 8, 24)),
        })
        InstanceUtility.Tween(Item, 0.25, { Size = UDim2.fromOffset(164, 52), BackgroundTransparency = 0 })
        InstanceUtility.Tween(Tab.SideStroke, 0.25, { Color = Color3.new(1, 1, 1), Transparency = 0.1 })
        InstanceUtility.Tween(Tab.SideGlow, 0.25, { BackgroundColor3 = Color3.new(1, 1, 1) })
        InstanceUtility.Tween(Tab.SideIcon, 0.25, { ImageColor3 = Red })
        InstanceUtility.Tween(Tab.SideName, 0.25, { TextColor3 = Color3.new(1, 1, 1), Position = UDim2.new(0, 46, 0.5, -9) })
        InstanceUtility.Tween(Tab.SideNumber, 0.25, { TextColor3 = Color3.fromRGB(255, 220, 222), Position = UDim2.new(1, -14, 0.5, -9) })
        Tab.SideSub.TextTransparency = 0.05
    else
        -- idle: white pill fading to soft red, red icon
        Tab.SideGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(1, Hover and Color3.fromRGB(255, 200, 204) or Color3.fromRGB(255, 226, 228)),
        })
        InstanceUtility.Tween(Item, 0.25, { Size = UDim2.fromOffset(164, 40), BackgroundTransparency = Hover and 0 or 0.08 })
        InstanceUtility.Tween(Tab.SideStroke, 0.25, { Color = Red, Transparency = Hover and 0.45 or 0.7 })
        InstanceUtility.Tween(Tab.SideGlow, 0.25, { BackgroundColor3 = Color3.fromRGB(255, 232, 233) })
        InstanceUtility.Tween(Tab.SideIcon, 0.25, { ImageColor3 = Color3.fromRGB(222, 32, 46) })
        InstanceUtility.Tween(Tab.SideName, 0.25, { TextColor3 = Color3.fromRGB(58, 26, 30), Position = UDim2.new(0, 46, 0.5, 0) })
        InstanceUtility.Tween(Tab.SideNumber, 0.25, { TextColor3 = Color3.fromRGB(176, 120, 124), Position = UDim2.new(1, -14, 0.5, 0) })
        Tab.SideSub.TextTransparency = 1
    end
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
        InstanceUtility.Tween(Button, 0.3, { TextColor3 = Key == Section and NightZSettings.White or Color3.fromRGB(58, 26, 30) })
    end

    for _, Tab in ipairs(Window.Tabs) do
        if Tab.SideItem then
            PageUtility.PaintItem(Window, Tab, false, Name)
        end
    end

    InstanceUtility.Slide(Window.SidePanel, { Position = Name == "About" and UDim2.fromOffset(0, 720) or UDim2.new() })
    Window.Dock.Visible = Name ~= "About"
    Window.YouTubeDock.Visible = Name ~= "About"
    PageUtility.Center(Window, Name)

    WindowUtility.MovePill(Window, Section)
end

PageUtility.BuildHome = function(Window: { [string]: any }, Config: { [string]: any })
    local Page = PageUtility.Create(Window, "Home")
    local Fonts = NightZSettings.Fonts

    -- hidden strip kept so every tab can still add its quick card
    Window.Quick = InstanceUtility.Create("ScrollingFrame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromOffset(10, 10),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.X,
        Visible = false,
    }, Page)

    InstanceUtility.Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, Window.Quick)

    -- main panel on the left: YINZ heading, greeting and what the hub does
    local Center = CardUtility.Create(Page, UDim2.fromOffset(664, 470), UDim2.fromOffset(262, 112))
    Center.Active = false
    Window.HomeCard = Center

    Center:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(0, 26)

    local Mark = InstanceUtility.Create("ImageLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(56, 56),
        Position = UDim2.fromOffset(32, 30),
        Image = NightZSettings.Logo,
    }, Center)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 14) }, Mark)

    InstanceUtility.Text(Center, "YINZ", 54, Fonts.Heavy, NightZSettings.White, UDim2.fromOffset(104, 22))
    InstanceUtility.Text(Center, "what up, " .. (Players.LocalPlayer and Players.LocalPlayer.DisplayName or "player"), 17, Fonts.Medium, Color3.fromRGB(205, 205, 210), UDim2.fromOffset(106, 82))

    InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, -64, 0, 1),
        Position = UDim2.fromOffset(32, 132),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.88,
        BorderSizePixel = 0,
    }, Center)

    InstanceUtility.Text(Center, "F E A T U R E S", 11, Fonts.Bold, Color3.new(1, 1, 1), UDim2.fromOffset(34, 150))

    local Grid = InstanceUtility.Create("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(32, 178),
        Size = UDim2.new(1, -64, 0, 240),
    }, Center)

    InstanceUtility.Create("UIGridLayout", { CellSize = UDim2.fromOffset(190, 52), CellPadding = UDim2.fromOffset(12, 12), SortOrder = Enum.SortOrder.LayoutOrder }, Grid)

    for Order, Label in ipairs({ "Auto Farm", "Boss & Server Hop", "Fruit Finder", "Raid & Dungeon", "Sea Events", "Race V4 & Quests", "ESP", "Stats & Items", "Teleport" }) do
        local Chip = InstanceUtility.Create("TextLabel", {
            BackgroundColor3 = Color3.new(1, 1, 1),
            BackgroundTransparency = 0.93,
            FontFace = Fonts.Bold,
            Text = Label,
            TextSize = 14,
            TextColor3 = NightZSettings.White,
            LayoutOrder = Order,
        }, Grid)

        InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 12) }, Chip)
        InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = 0.92 }, Chip)
    end

    InstanceUtility.Text(Center, "B L O X   F R U I T S   ·   S E A   1 - 3   ·   Pick a tab on the right", 10, Fonts.Bold, Color3.new(1, 1, 1), UDim2.fromOffset(34, 438))

    -- one curved tab rail on the right
    local Holder = InstanceUtility.Create("Frame", {
        Name = "Rails",
        Position = UDim2.new(),
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        ZIndex = 6,
    }, Window.Main)

    Window.SidePanel = Holder
    Window.Sidebar = Holder
    Window.Rails = {}

    Window.Rails.Right = InstanceUtility.Create("Frame", {
        Name = "Right",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(0, 104),
        Size = UDim2.fromOffset(200, 500),
        ClipsDescendants = true,
        Active = true,
        ZIndex = 6,
    }, Holder)

    Window.RailOffset = 0
    Window.RailTarget = 0
    Window.RailDrag = nil

    -- plain tab list; a white dot sits beside the selected tab
    local Rail = Window.Rails.Right
    local Step = 46
    local View = 500

    local Dot = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(14, 124),
        Size = UDim2.fromOffset(10, 10),
        BackgroundColor3 = Color3.fromRGB(226, 32, 46),
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 7,
    }, Holder)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Dot)
    InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = 0.2, Thickness = 2 }, Dot)
    Window.RailDot = Dot

    local function Limit(Value: number): number
        return math.clamp(Value, 0, math.max(0, #Window.Tabs * Step + 8 - View))
    end

    Window.RailLimit = Limit

    -- mouse wheel scrolls the list
    Rail.MouseWheelForward:Connect(function()
        Window.RailTarget = Limit(Window.RailTarget - Step)
    end)

    Rail.MouseWheelBackward:Connect(function()
        Window.RailTarget = Limit(Window.RailTarget + Step)
    end)

    -- drag (mouse or finger) on the list when there are more tabs than fit
    Window.RailGrab = function(Input: InputObject)
        if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
            Window.RailDrag = { Y = Input.Position.Y, Start = Window.RailOffset, Moved = false, Input = Input }
        end
    end

    Rail.InputBegan:Connect(Window.RailGrab)

    local Live = Window.Connections or {}

    table.insert(Live, UserInputService.InputChanged:Connect(function(Input: InputObject)
        local Drag = Window.RailDrag

        if Drag and (Input.UserInputType == Enum.UserInputType.MouseMovement or Input == Drag.Input) then
            local Delta = Input.Position.Y - Drag.Y

            if math.abs(Delta) > 6 then
                Drag.Moved = true
            end

            if Drag.Moved then
                Window.RailOffset = Limit(Drag.Start - Delta)
                Window.RailTarget = Window.RailOffset
                PageUtility.Wheel(Window)
            end
        end
    end))

    table.insert(Live, UserInputService.InputEnded:Connect(function(Input: InputObject)
        local Drag = Window.RailDrag

        if Drag and (Input.UserInputType == Enum.UserInputType.MouseButton1 or Input == Drag.Input) then
            Window.RailDrag = nil
            Window.RailMoved = Drag.Moved

            task.delay(0.15, function()
                Window.RailMoved = false
            end)
        end
    end))

    -- ease toward the target scroll position
    table.insert(Live, RunService.RenderStepped:Connect(function(Delta: number)
        if Window.RailDrag and Window.RailDrag.Moved then return end

        local Gap = Window.RailTarget - Window.RailOffset

        if math.abs(Gap) > 0.05 then
            Window.RailOffset += Gap * math.min(1, Delta * 14)
            PageUtility.Wheel(Window)
        end
    end))

    PageUtility.BuildBanner(Window, Page)
    Window.Banner.Visible = false
end

-- put every tab on the left or right rail and bend each rail into an arc
PageUtility.Relayout = function(Window: { [string]: any })
    for Order, Tab in ipairs(Window.Tabs) do
        Tab.SideItem.Parent = Window.Rails.Right
        Tab.Order = Order

        if not Tab.RailHooked then
            Tab.RailHooked = true
            Tab.SideItem.InputBegan:Connect(Window.RailGrab)
        end
    end

    PageUtility.Wheel(Window)
end

-- lay the tabs out in a straight column and keep the dot beside the selected one
PageUtility.Wheel = function(Window: { [string]: any })
    local Active

    for _, Tab in ipairs(Window.Tabs) do
        local Item = Tab.SideItem

        if Item and Tab.Order then
            local Centre = 24 + (Tab.Order - 1) * 46 - Window.RailOffset

            Item.Position = UDim2.fromOffset(30, Centre)
            Item.Visible = Centre > -26 and Centre < 526

            if Window.Current == Tab.PageName then
                Active = Centre
            end
        end
    end

    if Window.RailDot then
        Window.RailDot.Visible = Active ~= nil and Active > 0 and Active < 500
        Window.RailDot.Position = UDim2.fromOffset(14, 104 + (Active or 0))
    end
end

-- scroll so the chosen tab is in view
PageUtility.Center = function(Window: { [string]: any }, Name: string)
    local Tab = Window.TabByPage[Name]

    if Tab and Tab.Order then
        local Top = (Tab.Order - 1) * 46

        if Top < Window.RailOffset or Top > Window.RailOffset + 420 then
            Window.RailTarget = Window.RailLimit(Top - 200)
        end
    end

    PageUtility.Wheel(Window)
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
    Window.SearchBox = InstanceUtility.Create("TextBox", {
        Position = UDim2.fromOffset(586, 128),
        Size = UDim2.fromOffset(340, 40),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0,
        FontFace = NightZSettings.Fonts.Medium,
        PlaceholderText = "Search any feature...",
        PlaceholderColor3 = Color3.fromRGB(170, 120, 124),
        Text = "",
        TextSize = 14,
        TextColor3 = Color3.fromRGB(58, 26, 30),
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
    }, Page)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 10) }, Window.SearchBox)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 46), PaddingRight = UDim.new(0, 18) }, Window.SearchBox)
    InstanceUtility.Create("UIStroke", { Color = Color3.fromRGB(226, 32, 46), Transparency = 0.6, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Window.SearchBox)
    InstanceUtility.Icon(Window.SearchBox, "eye", 16, UDim2.new(0, -30, 0.5, -8), Color3.fromRGB(226, 32, 46))

    Window.Results = InstanceUtility.Create("ScrollingFrame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(260, 196),
        Size = UDim2.fromOffset(668, 400),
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

    InstanceUtility.Text(Page, "A L L   T A B S", 11, Fonts.Bold, Color3.fromRGB(150, 60, 68), UDim2.fromOffset(270, 112))
    InstanceUtility.Text(Page, "Page", 32, Fonts.Heavy, Color3.fromRGB(40, 14, 18), UDim2.fromOffset(268, 128))

    Window.Grid = InstanceUtility.Create("ScrollingFrame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(260, 196),
        Size = UDim2.fromOffset(668, 400),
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
    InstanceUtility.Text(Card, Label, 11, NightZSettings.Fonts.Bold, Color3.new(1, 1, 1), UDim2.fromOffset(70, 17))
    InstanceUtility.Text(Card, Value, 17, NightZSettings.Fonts.Bold, NightZSettings.White, UDim2.fromOffset(70, 37))

    if Link then
        local Hint = InstanceUtility.Text(Card, "COPY", 10, NightZSettings.Fonts.Bold, Color3.new(1, 1, 1), UDim2.new(1, -18, 0, 18))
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
    InstanceUtility.Text(Card, if Lifetime then "Lifetime access" else "Expires in " .. left .. " days", 13, Fonts.Medium, Color3.new(1, 1, 1), UDim2.fromOffset(20, 84))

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
    local Discord = Config.Discord or "https://discord.gg/sng3d3xYG"
    if not string.find(Discord, "^https?://") then
        Discord = "https://" .. Discord
    end

    PageUtility.AddInfo(Window, Page, 408, "user", "C R E A T O R", Config.Creator or "Alya  ·  @SecretisAylaPH")
    PageUtility.AddInfo(Window, Page, 494, "message-circle", "D I S C O R D", (string.gsub(Discord, "^https?://", "")), Discord)

    -- big YouTube card on the left of the About page
    local Channel = CardUtility.Create(Page, UDim2.fromOffset(456, 508), UDim2.fromOffset(30, 118))

    local Avatar = InstanceUtility.Create("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 44),
        Size = UDim2.fromOffset(104, 104),
        BackgroundColor3 = Color3.fromRGB(34, 34, 37),
        Image = NightZSettings.Logo,
    }, Channel)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Avatar)
    InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = 0.8, Thickness = 1.5 }, Avatar)

    local function Center(Text: string, Size: number, Font: Font, Color: Color3, y: number)
        local Label = InstanceUtility.Text(Channel, Text, Size, Font, Color, UDim2.new(0.5, 0, 0, y))
        Label.AnchorPoint = Vector2.new(0.5, 0)

        return Label
    end

    Center("Y O U T U B E   C H A N N E L", 11, Fonts.Bold, Color3.fromRGB(140, 140, 148), 172)
    Center(string.upper(Config.CreatorName or "Alya"), 36, Fonts.Heavy, NightZSettings.White, 194)
    Center("@SecretisAylaPH", 16, Fonts.Medium, Color3.fromRGB(170, 170, 178), 244)

    InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 290),
        Size = UDim2.new(1, -56, 0, 1),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.94,
        BorderSizePixel = 0,
    }, Channel)

    local Blurb = Center("Scripts, tutorials and Yinz Hub updates. Subscribe to support the project.", 14, Fonts.Medium, Color3.fromRGB(150, 150, 158), 312)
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

    local Desc = InstanceUtility.Text(Head, Config.Desc or "", 12, Fonts.Medium, Color3.new(1, 1, 1), UDim2.fromOffset(22, 33))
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
    InstanceUtility.Text(Row, Name, Tab.Compact and 14 or 16, Tab.Compact and NightZSettings.Fonts.Medium or NightZSettings.Fonts.Bold, Tab.Compact and Color3.new(1, 1, 1) or NightZSettings.White, UDim2.fromOffset(22, y)).Name = "Title"

    if Desc then
        InstanceUtility.Text(Row, Desc, 12, NightZSettings.Fonts.Medium, Color3.fromRGB(255, 220, 224), UDim2.fromOffset(22, y + 21))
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
        BackgroundColor3 = Color3.new(1, 1, 1),
    }, Row)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Track)

    local Knob = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(16, 16),
        Position = UDim2.fromOffset(3, 3),
        BackgroundColor3 = Color3.fromRGB(236, 150, 158),
    }, Track)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Knob)

    Toggle.Set = function(Value: boolean)
        Toggle.Value = Value

        InstanceUtility.Tween(Track, 0.25, { BackgroundColor3 = Value and Color3.fromRGB(255, 214, 218) or Color3.new(1, 1, 1) })
        InstanceUtility.Tween(Knob, 0.25, { Position = UDim2.fromOffset(Value and 21 or 3, 3), BackgroundColor3 = Value and Color3.fromRGB(226, 32, 46) or Color3.fromRGB(236, 150, 158) })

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

    local Label = InstanceUtility.Text(Row, "", 13, NightZSettings.Fonts.Medium, Color3.fromRGB(226, 32, 46), UDim2.new(1, -22, 0, top / 2 - 12))
    Label.AnchorPoint = Vector2.new(1, 0)
    Label.BackgroundTransparency = 0
    Label.BackgroundColor3 = Color3.new(1, 1, 1)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 6) }, Label)
    InstanceUtility.Create("UIStroke", { Color = Color3.fromRGB(226, 32, 46), Transparency = 0.6 }, Label)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9), PaddingTop = UDim.new(0, 3), PaddingBottom = UDim.new(0, 3) }, Label)

    local Bar = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, -44, 0, 22),
        Position = UDim2.fromOffset(22, top - 10),
        BackgroundTransparency = 1,
    }, Row)

    local Track = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 4),
        Position = UDim2.new(0, 0, 0.5, -2),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
    }, Bar)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Track)

    local Fill = InstanceUtility.Create("Frame", {
        Size = UDim2.fromScale(0, 1),
        BackgroundColor3 = Color3.fromRGB(120, 6, 22),
        BorderSizePixel = 0,
    }, Track)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Fill)

    local Knob = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(14, 14),
        Position = UDim2.new(0, -7, 0.5, -7),
        BackgroundColor3 = Color3.fromRGB(226, 32, 46),
    }, Track)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Knob)
    InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 2 }, Knob)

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
        local On = Other == SubTab

        -- selected sub tab: smooth red gradient; the rest: white with soft pink
        Other.PillGradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, On and Color3.fromRGB(246, 84, 96) or Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(1, On and Color3.fromRGB(176, 10, 28) or Color3.fromRGB(255, 226, 228)),
        })
        InstanceUtility.Tween(Other.Pill, 0.25, { BackgroundTransparency = On and 0 or 0.1, TextColor3 = On and Color3.new(1, 1, 1) or Color3.fromRGB(58, 26, 30) })
    end
end

TabUtility.AddSubTab = function(Tab: { [string]: any }, Name: string)
    local Pill = InstanceUtility.Create("TextButton", {
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 40),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.1,
        AutoButtonColor = false,
        FontFace = NightZSettings.Fonts.Bold,
        Text = Name,
        TextSize = 15,
        TextColor3 = Color3.fromRGB(58, 26, 30),
    }, Tab.Pills)

    local PillGradient = InstanceUtility.Create("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 226, 228)),
        }),
        Rotation = 0,
    }, Pill)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Pill)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 22), PaddingRight = UDim.new(0, 22) }, Pill)

    local SubTab = {
        Window = Tab.Window,
        Parent = Tab,
        Pill = Pill,
        PillGradient = PillGradient,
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
        InstanceUtility.Text(Card, Tab.Desc, 12, Fonts.Medium, Color3.new(1, 1, 1), UDim2.fromOffset(70, 43))
        InstanceUtility.Text(Card, string.format("%02d", Tab.Index), 10, Fonts.Bold, Color3.new(1, 1, 1), UDim2.new(1, -34, 0, 12))
    else
        InstanceUtility.Text(Card, Tab.Name, 23, Fonts.Heavy, NightZSettings.White, UDim2.fromOffset(20, 15))

        local Desc = InstanceUtility.Text(Card, Tab.Desc, 13, Fonts.Medium, Color3.new(1, 1, 1), UDim2.fromOffset(21, 46))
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

TabUtility.AddSideItem = function(Window: { [string]: any }, Tab: { [string]: any })
    local Fonts = NightZSettings.Fonts

    local Item = InstanceUtility.Create("TextButton", {
        AnchorPoint = Vector2.new(0, 0.5),
        Size = UDim2.fromOffset(164, 40),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.08,
        AutoButtonColor = false,
        ClipsDescendants = true,
        Text = "",
        LayoutOrder = Tab.Index,
    }, Window.Sidebar)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Item)
    Tab.SideStroke = InstanceUtility.Create("UIStroke", { Color = Color3.fromRGB(230, 30, 42), Transparency = 0.7, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Item)

    Tab.SideGrad = InstanceUtility.Create("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 226, 228)),
        }),
        Rotation = 0,
    }, Item)

    -- round icon disc (turns pink when the tab is selected)
    local Glow = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 7, 0.5, 0),
        Size = UDim2.fromOffset(32, 32),
        BackgroundColor3 = Color3.fromRGB(255, 232, 233),
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
    }, Item)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Glow)
    Tab.SideGlowRing = InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = 1, Thickness = 1 }, Glow)
    Tab.SideGlow = Glow

    local Icon = InstanceUtility.Icon(Item, Tab.Icon, 18, UDim2.fromOffset(14, 0), Color3.fromRGB(222, 32, 46))
    Icon.AnchorPoint = Vector2.new(0, 0.5)
    Icon.Position = UDim2.new(0, 14, 0.5, 0)

    local Name = InstanceUtility.Text(Item, Tab.Name, 14, Fonts.Bold, Color3.fromRGB(58, 26, 30), UDim2.fromOffset(46, 0))
    Name.AutomaticSize = Enum.AutomaticSize.None
    Name.AnchorPoint = Vector2.new(0, 0.5)
    Name.Position = UDim2.new(0, 46, 0.5, 0)
    Name.Size = UDim2.fromOffset(92, 18)
    Name.TextScaled = true
    Name.TextXAlignment = Enum.TextXAlignment.Left
    InstanceUtility.Create("UITextSizeConstraint", { MaxTextSize = 14, MinTextSize = 9 }, Name)

    -- order number (1, 2, 3 ...)
    local Number = InstanceUtility.Text(Item, tostring(Tab.Index or ""), 10, Fonts.Bold, Color3.fromRGB(176, 120, 124), UDim2.fromOffset(0, 0))
    Number.AutomaticSize = Enum.AutomaticSize.None
    Number.AnchorPoint = Vector2.new(1, 0.5)
    Number.Position = UDim2.new(1, -14, 0.5, 0)
    Number.Size = UDim2.fromOffset(14, 14)
    Number.TextXAlignment = Enum.TextXAlignment.Right
    Tab.SideNumber = Number

    -- short description, only shown on the selected tab
    local Sub = InstanceUtility.Text(Item, Tab.Desc or "", 11, Fonts.Medium, Color3.fromRGB(255, 226, 228), UDim2.fromOffset(46, 0))
    Sub.AutomaticSize = Enum.AutomaticSize.None
    Sub.AnchorPoint = Vector2.new(0, 0.5)
    Sub.Position = UDim2.new(0, 46, 0.5, 9)
    Sub.Size = UDim2.fromOffset(106, 14)
    Sub.TextXAlignment = Enum.TextXAlignment.Left
    Sub.TextTruncate = Enum.TextTruncate.AtEnd
    Sub.TextTransparency = 1
    Tab.SideSub = Sub

    Tab.SideItem = Item

    Tab.SideIcon = Icon
    Tab.SideName = Name

    Item.MouseEnter:Connect(function()
        PageUtility.PaintItem(Window, Tab, true)
    end)

    Item.MouseLeave:Connect(function()
        PageUtility.PaintItem(Window, Tab, false)
    end)

    Item.MouseButton1Click:Connect(function()
        if Window.RailMoved then return end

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
        Position = UDim2.fromOffset(266, 112),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.9,
        AutoButtonColor = false,
        Text = "",
    }, Page)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Back)
    InstanceUtility.Icon(Back, "arrow-left", 22, UDim2.fromOffset(11, 11), NightZSettings.White)
    InstanceUtility.Text(Page, "P A G E   /   " .. Tab.Name, 11, Fonts.Bold, Color3.fromRGB(150, 60, 68), UDim2.fromOffset(326, 112))
    InstanceUtility.Text(Page, Tab.Name, 32, Fonts.Heavy, Color3.fromRGB(40, 14, 18), UDim2.fromOffset(324, 126))

    Tab.Pills = InstanceUtility.Create("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(266, 184),
        Size = UDim2.fromOffset(660, 40),
    }, Page)

    InstanceUtility.Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, Tab.Pills)

    Tab.Container = TabUtility.CreateContainer(Page, 0)
    Tab.Container.Position = UDim2.fromOffset(262, 184)
    Tab.Container.Size = UDim2.fromOffset(664, 412)

    Tab.Clip = InstanceUtility.Create("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(262, 242),
        Size = UDim2.fromOffset(664, 354),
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
    PageUtility.Relayout(Window)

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

    local title = Config.Title or "YIN Z"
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

    InstanceUtility.Text(Card, string.upper(Config.Title or "YIN Z"), 16, NightZSettings.Fonts.Heavy, NightZSettings.White, UDim2.fromOffset(20, 16))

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

    -- smooth white to pink to red wash
    local Base = InstanceUtility.Create("Frame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
        ZIndex = 1,
    }, Waves)

    InstanceUtility.Create("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(0.35, Color3.fromRGB(253, 232, 234)),
            ColorSequenceKeypoint.new(0.7, Color3.fromRGB(240, 140, 152)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(222, 38, 54)),
        }),
        Rotation = 12,
    }, Base)

    -- layered translucent waves crossing each other
    local Layers = {
        { 0.15, 0.20, 900, 300, -24, true, 0.80 }, { 0.40, 0.55, 940, 320, 20, false, 0.84 },
        { 0.70, 0.25, 860, 280, -18, false, 0.82 }, { 0.30, 0.90, 900, 300, -26, true, 0.82 },
        { 0.85, 0.70, 820, 300, 22, true, 0.78 }, { 0.55, 0.05, 780, 240, 18, true, 0.84 },
        { 1.00, 0.40, 700, 260, -30, false, 0.80 },
    }

    for _, Layer in ipairs(Layers) do
        local Wave = InstanceUtility.Create("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(Layer[1], Layer[2]),
            Size = UDim2.fromOffset(Layer[3], Layer[4]),
            Rotation = Layer[5],
            BackgroundColor3 = if Layer[6] then Color3.new(1, 1, 1) else Color3.fromRGB(230, 60, 76),
            BackgroundTransparency = Layer[7],
            BorderSizePixel = 0,
            ZIndex = 1,
        }, Waves)

        InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0.5, 0) }, Wave)

        InstanceUtility.Create("UIGradient", {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.2),
                NumberSequenceKeypoint.new(1, 0.9),
            }),
            Rotation = 90,
        }, Wave)
    end

    Window.Waves = Waves
end

WindowUtility.BuildToggle = function(Window: { [string]: any })
    local Button = InstanceUtility.Create("ImageButton", {
        Name = "Toggle",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 70, 0, 110),
        Size = UDim2.fromOffset(58, 58),
        BackgroundColor3 = Color3.new(1, 1, 1),
        AutoButtonColor = false,
        Image = "",
        ZIndex = 10,
    }, Window.Gui)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Button)

    Window.ToggleStroke = InstanceUtility.Create("UIStroke", {
        Color = Color3.new(1, 1, 1),
        Thickness = 3,
        Transparency = 0,
    }, Button)

    -- red smooth gradient line that keeps running around the bubble
    local Ring = InstanceUtility.Create("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(0.3, Color3.fromRGB(255, 120, 132)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(226, 32, 46)),
            ColorSequenceKeypoint.new(0.7, Color3.fromRGB(255, 120, 132)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
        }),
    }, Window.ToggleStroke)

    table.insert(Window.Connections, RunService.RenderStepped:Connect(function(Delta: number)
        Ring.Rotation = (Ring.Rotation + Delta * 160) % 360
    end))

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
        ZIndex = 6,
    }, Window.Main)

    InstanceUtility.Create("ImageLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(34, 34),
        Position = UDim2.fromOffset(748, 24),
        Image = NightZSettings.Logo,
    }, Top)

    InstanceUtility.Text(Top, Config.Title or "YINZ HUB", 15, Fonts.Heavy, Color3.fromRGB(40, 14, 18), UDim2.fromOffset(790, 22))
    InstanceUtility.Text(Top, Config.SubTitle or "Z  S E R I E S", 9, Fonts.Bold, Color3.fromRGB(150, 60, 68), UDim2.fromOffset(791, 44))

    local Nav = InstanceUtility.Create("Frame", {
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0,
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.fromOffset(30, 26),
        Size = UDim2.fromOffset(0, 42),
        AutomaticSize = Enum.AutomaticSize.X,
    }, Top)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 10) }, Nav)
    InstanceUtility.Create("UIStroke", { Color = Color3.fromRGB(226, 32, 46), Transparency = 0.6 }, Nav)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4), PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4) }, Nav)

    Window.NavPill = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(0, 34),
        BackgroundColor3 = Color3.fromRGB(226, 32, 46),
    }, Nav)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 8) }, Window.NavPill)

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
            TextColor3 = Name == "Home" and NightZSettings.White or Color3.fromRGB(58, 26, 30),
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

WindowUtility.BuildDock = function(Window: { [string]: any }, Config: { [string]: any })
    local Fonts = NightZSettings.Fonts
    local Link = Config.Discord or "https://discord.gg/sng3d3xYG"

    if not string.find(Link, "^https?://") then
        Link = "https://" .. Link
    end

    local Dock = InstanceUtility.Create("TextButton", {
        Name = "Dock",
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 22, 1, -14),
        Size = UDim2.fromOffset(160, 40),
        BackgroundColor3 = Color3.new(1, 1, 1),
        AutoButtonColor = false,
        Text = "",
        ZIndex = 8,
    }, Window.Main)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Dock)

    local Stroke = InstanceUtility.Create("UIStroke", { Color = Color3.fromRGB(226, 32, 46), Transparency = 0.6, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Dock)

    local Label = InstanceUtility.Text(Dock, "DISCORD", 13, Fonts.Heavy, Color3.fromRGB(58, 26, 30), UDim2.fromOffset(22, 11))
    Label.ZIndex = 9

    local Tile = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -8, 0.5, 0),
        Size = UDim2.fromOffset(26, 26),
        BackgroundColor3 = Color3.fromRGB(226, 32, 46),
        ZIndex = 9,
    }, Dock)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 8) }, Tile)

    local Glyph = InstanceUtility.Icon(Tile, "message-circle", 16, UDim2.fromOffset(5, 5), Color3.new(1, 1, 1))
    Glyph.ZIndex = 10

    Dock.MouseEnter:Connect(function()
        InstanceUtility.Tween(Stroke, 0.2, { Transparency = 0.15 })
    end)

    Dock.MouseLeave:Connect(function()
        InstanceUtility.Tween(Stroke, 0.2, { Transparency = 0.6 })
    end)

    Dock.MouseButton1Click:Connect(function()
        local ok = pcall(function()
            (setclipboard or toclipboard)(Link)
        end)

        WindowUtility.Notify(Window, { Title = "Discord", Content = ok and "Invite link copied" or Link })
    end)

    Window.Dock = Dock

    -- YouTube pill right next to Discord
    local Channel = Config.YouTube or "https://www.youtube.com/@SecretisAylaPH"

    local Tube = InstanceUtility.Create("TextButton", {
        Name = "YouTubeDock",
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 194, 1, -14),
        Size = UDim2.fromOffset(160, 40),
        BackgroundColor3 = Color3.new(1, 1, 1),
        AutoButtonColor = false,
        Text = "",
        ZIndex = 8,
    }, Window.Main)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Tube)

    local TubeStroke = InstanceUtility.Create("UIStroke", { Color = Color3.fromRGB(226, 32, 46), Transparency = 0.6, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Tube)

    InstanceUtility.Text(Tube, "YOUTUBE", 13, Fonts.Heavy, Color3.fromRGB(58, 26, 30), UDim2.fromOffset(22, 11)).ZIndex = 9

    local TubeTile = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -8, 0.5, 0),
        Size = UDim2.fromOffset(26, 26),
        BackgroundColor3 = Color3.fromRGB(226, 32, 46),
        ZIndex = 9,
    }, Tube)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 8) }, TubeTile)
    InstanceUtility.Icon(TubeTile, "play", 14, UDim2.fromOffset(6, 6), Color3.new(1, 1, 1)).ZIndex = 10

    Tube.MouseEnter:Connect(function()
        InstanceUtility.Tween(TubeStroke, 0.2, { Transparency = 0.15 })
    end)

    Tube.MouseLeave:Connect(function()
        InstanceUtility.Tween(TubeStroke, 0.2, { Transparency = 0.6 })
    end)

    Tube.MouseButton1Click:Connect(function()
        local ok = pcall(function()
            (setclipboard or toclipboard)(Channel)
        end)

        WindowUtility.Notify(Window, { Title = "YouTube", Content = ok and "Channel link copied" or Channel })
    end)

    Window.YouTubeDock = Tube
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
        Text = "YINZ",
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
    Window.Banner.Visible = false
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
    Window.SidePanel.Position = UDim2.fromOffset(0, 720)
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
    InstanceUtility.Slide(Window.SidePanel, { Position = UDim2.new() })
    InstanceUtility.Tween(Window.Main, 1.2, { BackgroundColor3 = Color3.new(1, 1, 1) })
    InstanceUtility.Tween(Window.Ghost, 1.2, { TextTransparency = 0.74 })
    InstanceUtility.Tween(Window.GlowImage, 1.2, { GroupTransparency = 0.35 })
    InstanceUtility.Tween(Window.Topo, 1.2, { ImageTransparency = 1 })
    InstanceUtility.Tween(Window.Waves, 1.2, { GroupTransparency = 0 })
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

    local FrameStroke = InstanceUtility.Create("UIStroke", { Color = Color3.fromRGB(255, 255, 255), Transparency = 0, Thickness = 1.2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Window.Main)

    -- lit edge: bright at the top-left, fading to dark at the bottom-right
    InstanceUtility.Create("UIGradient", {
        Rotation = 40,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.55),
            NumberSequenceKeypoint.new(0.5, 0.9),
            NumberSequenceKeypoint.new(1, 0.96),
        }),
    }, FrameStroke)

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
    WindowUtility.BuildDock(Window, Config)

    local device = "Weak" -- car removed: skip the device question
    Window.Lite = true
    Window.Banner.Visible = false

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
                Text = Heading or "YINZ HUB  ·  ANNOUNCEMENT",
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
