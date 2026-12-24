local Players: Players = game:GetService("Players")
local TweenService: TweenService = game:GetService("TweenService")
local RunService: RunService = game:GetService("RunService")
local UserInputService: UserInputService = game:GetService("UserInputService")
local CoreGui: CoreGui = game:GetService("CoreGui")
local HttpService: HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")

-- Yin Hub UI library: compact black/white glow dashboard (icon rail, search bar, flat rows, white accent)
local NightZSettings = {
    Logo = "rbxassetid://112912821686427",
    Background = "rbxassetid://115220596100552", -- image behind the gradient waves ("" = no image)
    BackgroundOpacity = 0.35,
    Size = Vector2.new(870, 440),
    RailWidth = 208,
    Accent = Color3.fromRGB(244, 244, 248),
    OnAccent = Color3.fromRGB(6, 6, 8),
    Black = Color3.fromRGB(8, 8, 10),
    White = Color3.fromRGB(250, 250, 250),
    Muted = Color3.fromRGB(160, 166, 168),
    Off = Color3.fromRGB(46, 46, 50),
    Glass = Color3.fromRGB(12, 12, 14),
    NoGethui = false,
    Folder = "YinZ",
    ToggleKey = Enum.KeyCode.RightControl,
    SlideTime = 0.45,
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
}

local NightZ = {}
local InstanceUtility = {}
local PageUtility = {}
local TabUtility = {}
local ControlUtility = {}
local SectionUtility = {}
local WindowUtility = {}
local LanguageUtility = { Dropdowns = setmetatable({}, { __mode = "k" }) }
local ConfigUtility = {}
local SearchUtility = {}
local AboutUtility = {}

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

InstanceUtility.Corner = function(Parent: Instance, Radius: number)
    return InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, Radius) }, Parent)
end

InstanceUtility.Stroke = function(Parent: Instance, Color: Color3, Transparency: number, Thickness: number?)
    return InstanceUtility.Create("UIStroke", {
        Color = Color,
        Transparency = Transparency,
        Thickness = Thickness or 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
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

-- hover fade used by rows, rail items and pills
InstanceUtility.Hover = function(Button: GuiObject, Idle: number, Lit: number)
    Button.MouseEnter:Connect(function()
        InstanceUtility.Tween(Button, 0.15, { BackgroundTransparency = Lit })
    end)

    Button.MouseLeave:Connect(function()
        InstanceUtility.Tween(Button, 0.2, { BackgroundTransparency = Idle })
    end)
end

------------------------------------------------------------------ rows and controls

-- keep text from running under the control on the right side of a row
ControlUtility.Limit = function(Label: TextLabel, Height: number, Reserve: number?)
    Label.AutomaticSize = Enum.AutomaticSize.None
    Label.Size = UDim2.new(1, -(Label.Position.X.Offset + (Reserve or 72)), 0, Height)
    Label.TextTruncate = Enum.TextTruncate.AtEnd
end

ControlUtility.Row = function(Tab: { [string]: any }, Name: string, Desc: string?, Icon: string?)
    local h = Desc and 56 or 46
    local x = Icon and 46 or 16
    local White = NightZSettings.White

    local Row = InstanceUtility.Create("TextButton", {
        Size = UDim2.new(1, 0, 0, h),
        BackgroundColor3 = White,
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Text = "",
    }, Tab.Container)

    InstanceUtility.Corner(Row, 10)
    InstanceUtility.Hover(Row, 1, 0.95)

    if Icon then
        InstanceUtility.Icon(Row, Icon, 18, UDim2.fromOffset(16, h / 2 - 9), White)
    end

    local Title = InstanceUtility.Text(Row, Name, 14, NightZSettings.Fonts.Bold, White, UDim2.fromOffset(x, Desc and 9 or h / 2 - 9))
    Title.Name = "Title"
    ControlUtility.Limit(Title, 18)

    if Desc then
        local DescLabel = InstanceUtility.Text(Row, Desc, 11, NightZSettings.Fonts.Medium, NightZSettings.Muted, UDim2.fromOffset(x, 30))
        DescLabel.Name = "Desc"
        ControlUtility.Limit(DescLabel, 14)
    end

    if Tab.ColIdx and Tab.Parent and Tab.Parent.ColEst then
        Tab.Parent.ColEst[Tab.ColIdx] += h + 2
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
    local Row = ControlUtility.Row(Tab, Config.Name, Config.Desc, Config.Icon)
    local Toggle = { Value = Config.Default == true }
    local Accent = NightZSettings.Accent

    local Track = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(44, 24),
        Position = UDim2.new(1, -60, 0.5, -12),
        BackgroundColor3 = NightZSettings.Off,
    }, Row)

    InstanceUtility.Corner(Track, 12)

    local Knob = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(18, 18),
        Position = UDim2.fromOffset(3, 3),
        BackgroundColor3 = Color3.new(1, 1, 1),
    }, Track)

    InstanceUtility.Corner(Knob, 9)

    local Glow = InstanceUtility.Stroke(Track, Color3.new(1, 1, 1), 1, 2)

    Toggle.Set = function(Value: boolean)
        Toggle.Value = Value

        InstanceUtility.Tween(Track, 0.22, { BackgroundColor3 = Value and Accent or NightZSettings.Off })
        InstanceUtility.Tween(Knob, 0.22, { BackgroundColor3 = Value and Color3.fromRGB(10, 10, 12) or Color3.new(1, 1, 1) })
        InstanceUtility.Tween(Glow, 0.22, { Transparency = Value and 0.55 or 1 })
        InstanceUtility.Tween(Knob, 0.22, { Position = UDim2.fromOffset(Value and 23 or 3, 3) })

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
    local Row = ControlUtility.Row(Tab, Config.Name, Config.Desc, Config.Icon)

    local Arrow = InstanceUtility.Icon(Row, "chevron-right", 16, UDim2.new(1, -34, 0.5, -8), NightZSettings.Muted)

    Row.MouseEnter:Connect(function()
        InstanceUtility.Tween(Arrow, 0.15, { ImageColor3 = NightZSettings.Accent })
    end)

    Row.MouseLeave:Connect(function()
        InstanceUtility.Tween(Arrow, 0.2, { ImageColor3 = NightZSettings.Muted })
    end)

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
    local Row = ControlUtility.Row(Tab, Config.Name, Config.Desc, Config.Icon)
    local Min = Config.Min or 0
    local Max = Config.Max or 100
    local Step = Config.Step or 1
    local Slider = { Value = Min }
    local HasDesc = Row:FindFirstChild("Desc") ~= nil
    local RowH = HasDesc and 76 or 58

    Row.Size = UDim2.new(1, 0, 0, RowH)
    Row.Title.Position = UDim2.fromOffset(16, 10)
    ControlUtility.Limit(Row.Title, 18, 84)

    if HasDesc then
        Row.Desc.Position = UDim2.fromOffset(16, 29)
        ControlUtility.Limit(Row.Desc, 14, 16)
    end

    -- value pill, top right
    local Pill = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -14, 0, 8),
        Size = UDim2.fromOffset(52, 22),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.9,
    }, Row)

    InstanceUtility.Corner(Pill, 7)

    local Label = InstanceUtility.Create("TextLabel", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        FontFace = NightZSettings.Fonts.Medium,
        Text = "",
        TextSize = 12,
        TextColor3 = NightZSettings.White,
    }, Pill)

    local Bar = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, -32, 0, 18),
        Position = UDim2.new(0, 16, 1, -26),
        BackgroundTransparency = 1,
    }, Row)

    local Track = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 4),
        Position = UDim2.new(0, 0, 0.5, -2),
        BackgroundColor3 = NightZSettings.Off,
        BorderSizePixel = 0,
    }, Bar)

    InstanceUtility.Corner(Track, 2)

    local Fill = InstanceUtility.Create("Frame", {
        Size = UDim2.fromScale(0, 1),
        BackgroundColor3 = NightZSettings.Accent,
        BorderSizePixel = 0,
    }, Track)

    InstanceUtility.Corner(Fill, 2)

    local Knob = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(16, 16),
        Position = UDim2.new(0, -8, 0.5, -8),
        BackgroundColor3 = Color3.new(1, 1, 1),
    }, Track)

    InstanceUtility.Corner(Knob, 8)
    InstanceUtility.Stroke(Knob, Color3.fromRGB(8, 8, 10), 0, 2.5)
    InstanceUtility.Stroke(Fill, Color3.new(1, 1, 1), 0.6, 2)

    Slider.Set = function(Value: number)
        local v = math.clamp(Min + math.floor((Value - Min) / Step + 0.5) * Step, Min, Max)
        local alpha = (v - Min) / (Max - Min)

        Label.Text = string.format("%." .. (Config.Decimals or 0) .. "f", v) .. (Config.Suffix or "")
        InstanceUtility.Tween(Fill, 0.12, { Size = UDim2.fromScale(alpha, 1) })
        InstanceUtility.Tween(Knob, 0.12, { Position = UDim2.new(alpha, -8, 0.5, -8) })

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
    local Row = ControlUtility.Row(Tab, Config.Name, Config.Desc, Config.Icon)
    local Values = Config.Values or {}
    local Dropdown = { Value = Config.Default, Multi = Config.Multi == true, Open = false, Options = {} }
    local top = Row.Size.Y.Offset
    ControlUtility.Limit(Row.Title, 18, 176)
    if Row:FindFirstChild("Desc") then ControlUtility.Limit(Row.Desc, 14, 176) end

    if Dropdown.Multi then
        Dropdown.Value = {}
    end

    Row.ClipsDescendants = true

    local Box = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -16, 0, top / 2),
        Size = UDim2.fromOffset(150, 30),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.92,
    }, Row)

    InstanceUtility.Corner(Box, 8)
    InstanceUtility.Stroke(Box, Color3.new(1, 1, 1), 0.88, 1)

    local Label = InstanceUtility.Text(Box, "", 13, NightZSettings.Fonts.Medium, NightZSettings.White, UDim2.fromOffset(12, 6))
    Label.AutomaticSize = Enum.AutomaticSize.None
    Label.Size = UDim2.new(1, -38, 0, 18)
    Label.TextTruncate = Enum.TextTruncate.AtEnd

    local Arrow = InstanceUtility.Icon(Box, "chevron-right", 14, UDim2.new(1, -24, 0.5, -7), NightZSettings.White)
    Arrow.Rotation = 90

    local List = InstanceUtility.Create("ScrollingFrame", {
        Size = UDim2.new(1, -24, 0, math.min(#Values, 6) * 36),
        CanvasSize = UDim2.fromOffset(0, #Values * 36),
        BorderSizePixel = 0,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = NightZSettings.Accent,
        Position = UDim2.fromOffset(12, top + 2),
        BackgroundTransparency = 1,
    }, Row)

    InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, List)

    Dropdown.Refresh = function()
        Label:SetAttribute("En", nil)
        Label.Text = LanguageUtility.Say(ControlUtility.GetChoice(Dropdown, Values))
        LanguageUtility.Dropdowns[Dropdown] = true

        for Name, Option in pairs(Dropdown.Options) do
            local on = Dropdown.Multi and Dropdown.Picked[Name] or Dropdown.Value == Name

            InstanceUtility.Tween(Option, 0.2, { BackgroundTransparency = on and 0.78 or 1, TextColor3 = on and NightZSettings.White or NightZSettings.Muted })
        end
    end

    Dropdown.Toggle = function(Open: boolean)
        Dropdown.Open = Open

        InstanceUtility.Tween(Row, 0.3, { Size = UDim2.new(1, 0, 0, Open and top + math.min(#Values, 6) * 36 + 10 or top) })
        InstanceUtility.Tween(Arrow, 0.3, { Rotation = Open and 270 or 90 })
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

        InstanceUtility.Corner(Option, 8)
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
    local Row = ControlUtility.Row(Tab, Config.Name, Config.Desc, Config.Icon)
    local Input = { Value = Config.Default or "" }

    local Box = InstanceUtility.Create("TextBox", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -16, 0.5, 0),
        Size = UDim2.fromOffset(170, 30),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.92,
        FontFace = NightZSettings.Fonts.Medium,
        Text = Input.Value,
        PlaceholderText = Config.Placeholder or "Type here",
        PlaceholderColor3 = Color3.fromRGB(120, 126, 128),
        TextSize = 13,
        TextColor3 = NightZSettings.White,
        ClearTextOnFocus = false,
        ClipsDescendants = true,
    }, Row)

    InstanceUtility.Corner(Box, 8)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, Box)

    local Stroke = InstanceUtility.Stroke(Box, Color3.new(1, 1, 1), 0.88, 1)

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
        InstanceUtility.Tween(Stroke, 0.2, { Color = NightZSettings.Accent, Transparency = 0.1 })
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
    local Row = ControlUtility.Row(Tab, Config.Name, Config.Desc, Config.Icon)
    local Picker = { Value = Config.Default or NightZSettings.Accent, Open = false }
    local top = Row.Size.Y.Offset
    ControlUtility.Limit(Row.Title, 18, 196)
    if Row:FindFirstChild("Desc") then ControlUtility.Limit(Row.Desc, 14, 196) end
    local h, s, v = Picker.Value:ToHSV()

    Row.ClipsDescendants = true

    local Swatch = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(44, 24),
        Position = UDim2.new(1, -60, 0, top / 2 - 12),
        BackgroundColor3 = Picker.Value,
    }, Row)

    InstanceUtility.Corner(Swatch, 8)
    InstanceUtility.Stroke(Swatch, Color3.new(1, 1, 1), 0.7, 1)

    local Square = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, -84, 0, 120),
        Position = UDim2.fromOffset(16, top + 8),
        BackgroundColor3 = Color3.fromHSV(h, 1, 1),
    }, Row)

    InstanceUtility.Corner(Square, 10)

    local Light = InstanceUtility.Create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1) }, Square)

    InstanceUtility.Corner(Light, 10)
    InstanceUtility.Create("UIGradient", { Transparency = NumberSequence.new(0, 1) }, Light)

    local Dark = InstanceUtility.Create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0) }, Square)

    InstanceUtility.Corner(Dark, 10)
    InstanceUtility.Create("UIGradient", { Transparency = NumberSequence.new(1, 0), Rotation = 90 }, Dark)

    local Dot = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(12, 12),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        ZIndex = 2,
    }, Square)

    InstanceUtility.Corner(Dot, 6)
    InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 2 }, Dot)

    local Hue = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(18, 120),
        Position = UDim2.new(1, -40, 0, top + 8),
        BackgroundColor3 = Color3.new(1, 1, 1),
    }, Row)

    InstanceUtility.Corner(Hue, 9)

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

    InstanceUtility.Corner(Mark, 2)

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
        InstanceUtility.Tween(Row, 0.3, { Size = UDim2.new(1, 0, 0, Open and top + 140 or top) })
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

    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16), PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6) }, Label)

    return Label
end

ControlUtility.AddKeybind = function(Tab: { [string]: any }, Config: { [string]: any })
    local Row = ControlUtility.Row(Tab, Config.Name, Config.Desc, Config.Icon)
    local Keybind = { Value = Config.Default, Listening = false }

    local Pill = InstanceUtility.Create("TextLabel", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -16, 0.5, 0),
        Size = UDim2.fromOffset(0, 28),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.9,
        FontFace = NightZSettings.Fonts.Bold,
        Text = "",
        TextSize = 13,
        TextColor3 = NightZSettings.White,
    }, Row)

    InstanceUtility.Corner(Pill, 8)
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

------------------------------------------------------------------ sections and tabs

local Methods = function(Target: { [string]: any })
    Target.AddToggle = ControlUtility.AddToggle
    Target.AddButton = ControlUtility.AddButton
    Target.AddSlider = ControlUtility.AddSlider
    Target.AddDropdown = ControlUtility.AddDropdown
    Target.AddInput = ControlUtility.AddInput
    Target.AddColor = ControlUtility.AddColor
    Target.AddKeybind = ControlUtility.AddKeybind
    Target.AddLabel = ControlUtility.AddLabel

    return Target
end

SectionUtility.AddSection = function(Tab: { [string]: any }, Config: { [string]: any })
    local Fonts = NightZSettings.Fonts

    Tab.SectionCount = (Tab.SectionCount or 0) + 1
    Tab.ColEst = Tab.ColEst or { 0, 0 }

    -- put the card in the shorter of the two columns
    local Cols = Tab.Container:FindFirstChild("Cols")
    local Idx = Tab.ColEst[1] <= Tab.ColEst[2] and 1 or 2
    local Parent = Cols and Cols:FindFirstChild(Idx == 1 and "ColA" or "ColB") or Tab.Container

    Tab.ColEst[Idx] += Config.Desc and Config.Desc ~= "" and 62 or 46

    local Card = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.94,
        LayoutOrder = Tab.SectionCount,
    }, Parent)

    InstanceUtility.Corner(Card, 16)
    InstanceUtility.Stroke(Card, Color3.new(1, 1, 1), 0.9, 1)
    InstanceUtility.Create("UIGradient", {
        Rotation = 90,
        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0.5) }),
    }, Card)
    InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, Card)
    InstanceUtility.Create("UIPadding", { PaddingBottom = UDim.new(0, 6) }, Card)

    local HasDesc = Config.Desc and Config.Desc ~= ""

    local Head = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 0, 0, HasDesc and 50 or 36),
        BackgroundTransparency = 1,
    }, Card)

    local Name = InstanceUtility.Text(Head, Config.Name, 14, Fonts.Bold, NightZSettings.White, UDim2.fromOffset(16, 10))
    ControlUtility.Limit(Name, 18, 16)

    if HasDesc then
        local Desc = InstanceUtility.Text(Head, Config.Desc, 11, Fonts.Medium, Color3.fromRGB(140, 140, 148), UDim2.fromOffset(16, 29))
        ControlUtility.Limit(Desc, 14, 16)
    end

    InstanceUtility.Create("Frame", {
        Position = UDim2.new(0, 14, 1, -1),
        Size = UDim2.new(1, -28, 0, 1),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.92,
        BorderSizePixel = 0,
    }, Head)

    local Body = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        LayoutOrder = 1,
    }, Card)

    InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, Body)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) }, Body)

    return Methods({
        Window = Tab.Window,
        Parent = Tab,
        Title = Config.Name,
        Container = Body,
        Compact = true,
        ColIdx = Idx,
    })
end

TabUtility.CreateContainer = function(Parent: Instance, Slot: number)
    local Container = InstanceUtility.Create("ScrollingFrame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromScale(Slot, 0),
        Size = UDim2.fromScale(1, 1),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = NightZSettings.Accent,
        ScrollBarImageTransparency = 0.4,
    }, Parent)

    InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, Container)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 8), PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 14) }, Container)

    -- two columns of section cards (direct controls on the tab sit above them)
    local Cols = InstanceUtility.Create("Frame", {
        Name = "Cols",
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        LayoutOrder = 1000000,
    }, Container)

    InstanceUtility.Create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Top,
    }, Cols)

    for Order, Name in ipairs({ "ColA", "ColB" }) do
        local Col = InstanceUtility.Create("Frame", {
            Name = Name,
            Size = UDim2.new(0.5, -5, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            LayoutOrder = Order,
        }, Cols)

        InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, Col)
    end

    return Container
end

TabUtility.PaintPill = function(Pill: TextButton, On: boolean)
    InstanceUtility.Tween(Pill, 0.2, {
        BackgroundColor3 = On and Color3.fromRGB(58, 58, 62) or Color3.new(1, 1, 1),
        BackgroundTransparency = On and 0 or 1,
        TextColor3 = On and NightZSettings.White or NightZSettings.Muted,
    })
end

TabUtility.Select = function(Tab: { [string]: any }, SubTab: { [string]: any })
    InstanceUtility.Slide(Tab.Slides, { Position = UDim2.fromScale(-SubTab.Slot, 0) })

    for _, Other in ipairs(Tab.SubTabs) do
        InstanceUtility.Slide(Other.Container, { Position = UDim2.new(Other.Slot, 0, 0, Other == SubTab and 0 or 24) })
        TabUtility.PaintPill(Other.Pill, Other == SubTab)
    end
end

TabUtility.AddSubTab = function(Tab: { [string]: any }, Name: string)
    local Pill = InstanceUtility.Create("TextButton", {
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 28),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        FontFace = NightZSettings.Fonts.Bold,
        Text = Name,
        TextSize = 13,
        TextColor3 = NightZSettings.Muted,
    }, Tab.Pills)

    InstanceUtility.Corner(Pill, 14)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16) }, Pill)

    local SubTab = Methods({
        Window = Tab.Window,
        Parent = Tab,
        Pill = Pill,
        Slot = #Tab.SubTabs,
        Container = TabUtility.CreateContainer(Tab.Slides, #Tab.SubTabs),
        AddSection = SectionUtility.AddSection,
    })

    table.insert(Tab.SubTabs, SubTab)
    Tab.HasSubTabs = true
    Tab.Container.Visible = false
    Tab.Pills.Visible = true
    Tab.Clip.Visible = true

    Pill.MouseEnter:Connect(function()
        if Tab.Active ~= SubTab then
            InstanceUtility.Tween(Pill, 0.15, { BackgroundTransparency = 0.9 })
        end
    end)

    Pill.MouseLeave:Connect(function()
        if Tab.Active ~= SubTab then
            InstanceUtility.Tween(Pill, 0.2, { BackgroundTransparency = 1 })
        end
    end)

    Pill.MouseButton1Click:Connect(function()
        Tab.Active = SubTab
        TabUtility.Select(Tab, SubTab)
    end)

    if #Tab.SubTabs == 1 then
        Tab.Active = SubTab
        TabUtility.Select(Tab, SubTab)
    end

    return SubTab
end

-- tab list card: icon tile, title, description, chevron
TabUtility.PaintSide = function(Window: { [string]: any }, Tab: { [string]: any }, Hover: boolean?)
    if not Tab.SideItem then return end

    local Active = Window.Current == Tab.PageName

    InstanceUtility.Tween(Tab.SideItem, 0.2, { BackgroundTransparency = Active and 0.84 or (Hover and 0.91 or 0.95) })
    InstanceUtility.Tween(Tab.SideStroke, 0.2, { Transparency = Active and 0.2 or (Hover and 0.8 or 0.93) })
    InstanceUtility.Tween(Tab.SideTile, 0.2, { BackgroundTransparency = Active and 0.72 or 0.92 })
    InstanceUtility.Tween(Tab.SideGlow, 0.2, { Transparency = Active and 0.35 or (Hover and 0.7 or 1) })
    InstanceUtility.Tween(Tab.SideIcon, 0.2, { ImageColor3 = (Active or Hover) and Color3.new(1, 1, 1) or Color3.fromRGB(200, 200, 205) })
    InstanceUtility.Tween(Tab.SideName, 0.2, { TextColor3 = (Active or Hover) and Color3.new(1, 1, 1) or Color3.fromRGB(225, 225, 230) })
    InstanceUtility.Tween(Tab.SideArrow, 0.2, { ImageTransparency = Active and 0 or 0.6 })
end

TabUtility.AddSideItem = function(Window: { [string]: any }, Tab: { [string]: any })
    local Item = InstanceUtility.Create("TextButton", {
        Size = UDim2.new(1, -4, 0, 56),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.95,
        AutoButtonColor = false,
        Text = "",
        LayoutOrder = Tab.Index,
    }, Window.Rail)

    InstanceUtility.Corner(Item, 14)
    Tab.SideStroke = InstanceUtility.Stroke(Item, Color3.new(1, 1, 1), 0.93, 1.2)

    Tab.SideTile = InstanceUtility.Create("Frame", {
        Position = UDim2.fromOffset(9, 10),
        Size = UDim2.fromOffset(36, 36),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.92,
    }, Item)

    InstanceUtility.Corner(Tab.SideTile, 10)

    Tab.SideGlow = InstanceUtility.Stroke(Tab.SideTile, Color3.new(1, 1, 1), 1, 1.5)
    Tab.SideIcon = InstanceUtility.Icon(Tab.SideTile, Tab.Icon, 20, UDim2.fromOffset(8, 8), Color3.fromRGB(200, 200, 205))

    if Tab.SideIcon.Image == "" then
        Tab.SideIcon.Image = NightZSettings.Icons["settings"]
    end

    local HasDesc = Tab.Desc ~= nil and Tab.Desc ~= ""

    Tab.SideName = InstanceUtility.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(55, HasDesc and 10 or 0),
        Size = UDim2.new(1, -80, 0, HasDesc and 18 or 56),
        FontFace = NightZSettings.Fonts.Bold,
        Text = Tab.Label,
        TextSize = 14,
        TextColor3 = Color3.fromRGB(225, 225, 230),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, Item)

    if HasDesc then
        InstanceUtility.Create("TextLabel", {
            Name = "Sub",
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(55, 29),
            Size = UDim2.new(1, -80, 0, 14),
            FontFace = NightZSettings.Fonts.Medium,
            Text = Tab.Desc,
            TextSize = 11,
            TextColor3 = Color3.fromRGB(140, 140, 148),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }, Item)
    end

    Tab.SideArrow = InstanceUtility.Icon(Item, "chevron-right", 12, UDim2.new(1, -22, 0.5, -6), Color3.new(1, 1, 1))
    Tab.SideArrow.ImageTransparency = 0.6

    Tab.SideItem = Item

    if Window.TabCount then
        Window.TabCount.Text = tostring(#Window.Tabs)
    end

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

PageUtility.Create = function(Window: { [string]: any }, Name: string)
    local Page = InstanceUtility.Create("Frame", {
        Name = Name,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Visible = false,
    }, Window.Content)

    Window.Pages[Name] = Page

    return Page
end

PageUtility.Show = function(Window: { [string]: any }, Name: string)
    if Name == "Home" or Name == "Page" then
        Name = Window.Tabs[1] and Window.Tabs[1].PageName or "About"
    end

    if Window.Current == Name then return end

    local New = Window.Pages[Name]
    if not New then return end

    local Old = Window.Pages[Window.Current]

    if Old then
        Old.Visible = false
    end

    Window.Current = Name
    New.Visible = true
    New.Position = UDim2.fromOffset(0, 10)
    InstanceUtility.Slide(New, { Position = UDim2.new() })

    for _, Tab in ipairs(Window.Tabs) do
        TabUtility.PaintSide(Window, Tab, false)
    end

    if Window.PaintNav then Window.PaintNav() end
    InstanceUtility.Tween(Window.AboutItem, 0.2, { BackgroundTransparency = Name == "About" and 0.84 or 0.95 })
    InstanceUtility.Tween(Window.AboutStroke, 0.2, { Transparency = Name == "About" and 0.2 or 0.93 })
end

WindowUtility.AddTab = function(Window: { [string]: any }, Config: { [string]: any })
    local Index = #Window.Tabs + 1
    local PageName = "Tab" .. Index
    local Page = PageUtility.Create(Window, PageName)

    local Tab = Methods({
        Window = Window,
        Name = string.upper(Config.Name),
        Label = Config.Name,
        Desc = Config.Desc or "",
        Icon = Config.Icon or "settings",
        Index = Index,
        PageName = PageName,
        Page = Page,
        SubTabs = {},
        HasSubTabs = false,
        AddSubTab = TabUtility.AddSubTab,
        AddSection = SectionUtility.AddSection,
    })

    Tab.Pills = InstanceUtility.Create("Frame", {
        Position = UDim2.fromOffset(2, 0),
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 34),
        BackgroundColor3 = Color3.fromRGB(16, 16, 18),
        BackgroundTransparency = 0.05,
        Visible = false,
    }, Page)

    InstanceUtility.Corner(Tab.Pills, 17)
    InstanceUtility.Stroke(Tab.Pills, Color3.new(1, 1, 1), 0.9, 1)
    InstanceUtility.Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center }, Tab.Pills)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 3), PaddingRight = UDim.new(0, 3) }, Tab.Pills)

    Tab.Container = TabUtility.CreateContainer(Page, 0)

    Tab.Clip = InstanceUtility.Create("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 38),
        Size = UDim2.new(1, 0, 1, -38),
        ClipsDescendants = true,
        Visible = false,
    }, Page)

    Tab.Slides = InstanceUtility.Create("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }, Tab.Clip)

    table.insert(Window.Tabs, Tab)
    Window.TabByPage[PageName] = Tab

    TabUtility.AddSideItem(Window, Tab)

    if not Window.Current then
        PageUtility.Show(Window, PageName)
    end

    return Tab
end

------------------------------------------------------------------ search

SearchUtility.GetPath = function(Holder: { [string]: any })
    local Path = {}
    local Node = Holder

    while Node do
        local Label = Node.Title or (Node.Pill and Node.Pill.Text) or (Node.PageName and Node.Label)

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

    Window.SearchBox.Text = ""
    PageUtility.Show(Window, Node.PageName)

    if SubTab then
        Node.Active = SubTab
        TabUtility.Select(Node, SubTab)
    end

    task.delay(0.5, function()
        local Container = SubTab and SubTab.Container or Node.Container
        local y = (Entry.Row.AbsolutePosition.Y - Container.AbsolutePosition.Y) / Window.Scale.Scale

        Container.CanvasPosition = Vector2.new(0, math.max(0, Container.CanvasPosition.Y + y - 60))
        Entry.Row.BackgroundColor3 = NightZSettings.Accent
        Entry.Row.BackgroundTransparency = 0.6
        InstanceUtility.Tween(Entry.Row, 1.6, { BackgroundTransparency = 1 })

        task.delay(1.7, function()
            Entry.Row.BackgroundColor3 = Color3.new(1, 1, 1)
        end)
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
        Size = UDim2.new(1, 0, 0, 50),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Text = "",
        LayoutOrder = Order,
    }, Window.Results)

    InstanceUtility.Corner(Result, 10)
    InstanceUtility.Hover(Result, 1, 0.94)
    InstanceUtility.Text(Result, Title and Title.Text or "", 14, NightZSettings.Fonts.Bold, NightZSettings.White, UDim2.fromOffset(16, 8))
    InstanceUtility.Text(Result, SearchUtility.GetPath(Entry.Holder), 11, NightZSettings.Fonts.Medium, NightZSettings.Accent, UDim2.fromOffset(16, 28))
    InstanceUtility.Icon(Result, "chevron-right", 16, UDim2.new(1, -34, 0.5, -8), NightZSettings.Muted)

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
    Window.Content.Visible = true

    if Window.Pages[Window.Current] then
        Window.Pages[Window.Current].Visible = Query == ""
    end

    if Query == "" then return end

    local found = 0

    for _, Entry in ipairs(Window.Index) do
        if found < 40 and Entry.Row.Parent and SearchUtility.Match(Entry, Query) then
            found += 1
            SearchUtility.AddResult(Window, Entry, found)
        end
    end
end

------------------------------------------------------------------ about page

AboutUtility.Build = function(Window: { [string]: any }, Config: { [string]: any })
    local Page = PageUtility.Create(Window, "About")
    local Fonts = NightZSettings.Fonts
    local Subscription = Config.Subscription or {}
    local now = os.time()
    local started = Subscription.Started or now
    local expires = Subscription.Expires or now
    local left = math.max(0, math.ceil((expires - now) / 86400))
    local Lifetime = Subscription.Expires == nil
    local used = if Lifetime then 1 else math.clamp((now - started) / math.max(1, expires - started), 0, 1)

    InstanceUtility.Text(Page, "OWNER", 11, Fonts.Bold, NightZSettings.Accent, UDim2.fromOffset(16, 8))

    local Owner = InstanceUtility.Text(Page, Config.Owner or "Yin Hub", 30, Fonts.Heavy, NightZSettings.White, UDim2.fromOffset(16, 24))
    Owner.AutomaticSize = Enum.AutomaticSize.None
    Owner.Size = UDim2.fromOffset(420, 38)
    Owner.TextTruncate = Enum.TextTruncate.AtEnd

    local Version = InstanceUtility.Create("TextLabel", {
        Position = UDim2.fromOffset(16, 66),
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 22),
        BackgroundColor3 = NightZSettings.Accent,
        BackgroundTransparency = 0.8,
        FontFace = Fonts.Bold,
        Text = Config.Version or "",
        TextSize = 12,
        TextColor3 = NightZSettings.Accent,
    }, Page)

    InstanceUtility.Corner(Version, 11)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }, Version)
    Version.Visible = Version.Text ~= ""

    local About = InstanceUtility.Text(Page, Config.About or "", 13, Fonts.Medium, NightZSettings.Muted, UDim2.fromOffset(16, 100))
    About.AutomaticSize = Enum.AutomaticSize.Y
    About.Size = UDim2.fromOffset(380, 0)
    About.TextWrapped = true

    -- subscription card
    local Card = InstanceUtility.Create("Frame", {
        Position = UDim2.new(1, -226, 0, 8),
        Size = UDim2.fromOffset(210, 126),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.94,
    }, Page)

    InstanceUtility.Corner(Card, 12)
    InstanceUtility.Stroke(Card, Color3.new(1, 1, 1), 0.9, 1)
    InstanceUtility.Text(Card, "SUBSCRIPTION", 10, Fonts.Bold, NightZSettings.Accent, UDim2.fromOffset(16, 14))
    InstanceUtility.Text(Card, Subscription.Plan or "Premium", 20, Fonts.Heavy, NightZSettings.White, UDim2.fromOffset(16, 30))
    InstanceUtility.Text(Card, if Lifetime then "Lifetime access" else "Expires in " .. left .. " days", 12, Fonts.Medium, NightZSettings.Muted, UDim2.fromOffset(16, 62))
    InstanceUtility.Text(Card, Subscription.Status or "ACTIVE", 11, Fonts.Bold, NightZSettings.White, UDim2.fromOffset(16, 84))

    local Track = InstanceUtility.Create("Frame", {
        Position = UDim2.fromOffset(16, 106),
        Size = UDim2.new(1, -32, 0, 4),
        BackgroundColor3 = NightZSettings.Off,
        BorderSizePixel = 0,
    }, Card)

    InstanceUtility.Corner(Track, 2)
    InstanceUtility.Corner(InstanceUtility.Create("Frame", { Size = UDim2.fromScale(used, 1), BackgroundColor3 = NightZSettings.Accent, BorderSizePixel = 0 }, Track), 2)

    -- social pills (copy link)
    local YouTube = Config.YouTube or "https://www.youtube.com/@SecretisAylaPH"
    local TikTok = Config.TikTok or "https://www.tiktok.com/@cunanan.carl067?_r=1&_t=ZS-9CNK22M83Zi"
    local Discord = Config.Discord or "https://discord.gg/rkraCFBn4G"

    if not string.find(Discord, "^https?://") then
        Discord = "https://" .. Discord
    end

    InstanceUtility.Text(Page, "COMMUNITY", 11, Fonts.Bold, NightZSettings.Accent, UDim2.fromOffset(16, 168))

    local function Box(Parent: Instance, Color: Color3, Pos: UDim2, Size: UDim2, Round: boolean?, Rot: number?)
        local F = InstanceUtility.Create("Frame", { Position = Pos, Size = Size, BackgroundColor3 = Color, BorderSizePixel = 0, Rotation = Rot or 0 }, Parent)

        if Round then
            InstanceUtility.Corner(F, 99)
        end

        return F
    end

    local function Pill(Index: number, Name: string, Link: string, Draw: (Frame) -> ())
        local Button = InstanceUtility.Create("TextButton", {
            Position = UDim2.fromOffset(16 + (Index - 1) * 136, 190),
            Size = UDim2.fromOffset(126, 42),
            BackgroundColor3 = Color3.new(1, 1, 1),
            BackgroundTransparency = 0.94,
            AutoButtonColor = false,
            Text = "",
        }, Page)

        InstanceUtility.Corner(Button, 21)
        InstanceUtility.Stroke(Button, Color3.new(1, 1, 1), 0.9, 1)
        InstanceUtility.Hover(Button, 0.94, 0.88)

        local Holder = InstanceUtility.Create("Frame", { Position = UDim2.fromOffset(16, 10), Size = UDim2.fromOffset(22, 22), BackgroundTransparency = 1 }, Button)
        Draw(Holder)
        InstanceUtility.Text(Button, Name, 14, Fonts.Bold, NightZSettings.White, UDim2.fromOffset(48, 12))

        Button.MouseButton1Click:Connect(function()
            local ok = pcall(function()
                (setclipboard or toclipboard)(Link)
            end)

            WindowUtility.Notify(Window, { Title = Name, Content = ok and "Link copied" or Link })
        end)
    end

    Pill(1, "YouTube", YouTube, function(Holder)
        local Red = Box(Holder, Color3.fromRGB(255, 0, 0), UDim2.fromOffset(0, 3), UDim2.fromOffset(22, 16))
        InstanceUtility.Corner(Red, 5)
        Box(Red, Color3.new(1, 1, 1), UDim2.fromOffset(7, 4), UDim2.fromOffset(8, 8), false, 45)
        Box(Red, Color3.fromRGB(255, 0, 0), UDim2.fromOffset(2, 0), UDim2.fromOffset(7, 16))
    end)

    Pill(2, "TikTok", TikTok, function(Holder)
        for _, Layer in ipairs({
            { Color3.fromRGB(37, 244, 238), -1.5, 1 },
            { Color3.fromRGB(254, 44, 85), 1.5, -1 },
            { Color3.new(1, 1, 1), 0, 0 },
        }) do
            local dx, dy = Layer[2], Layer[3]
            Box(Holder, Layer[1], UDim2.fromOffset(11 + dx, 2 + dy), UDim2.fromOffset(3, 13), false)
            Box(Holder, Layer[1], UDim2.fromOffset(5 + dx, 12 + dy), UDim2.fromOffset(8, 8), true)
            Box(Holder, Layer[1], UDim2.fromOffset(13 + dx, 2 + dy), UDim2.fromOffset(6, 3), false)
        end
    end)

    Pill(3, "Discord", Discord, function(Holder)
        InstanceUtility.Icon(Holder, "message-circle", 22, UDim2.fromOffset(0, 0), Color3.fromRGB(110, 124, 255))
    end)

    InstanceUtility.Text(Page, "CREATOR", 11, Fonts.Bold, NightZSettings.Accent, UDim2.fromOffset(16, 252))
    InstanceUtility.Text(Page, Config.Creator or "Alya  ·  @SecretisAylaPH", 15, Fonts.Bold, NightZSettings.White, UDim2.fromOffset(16, 270))
end

------------------------------------------------------------------ dialog and toasts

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

    local Card = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 1.5),
        Size = UDim2.fromOffset(380, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Color3.fromRGB(30, 34, 36),
        ZIndex = 41,
    }, Shade)

    InstanceUtility.Corner(Card, 16)
    InstanceUtility.Stroke(Card, Color3.new(1, 1, 1), 0.86, 1)
    InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, Card)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 22), PaddingRight = UDim.new(0, 22), PaddingTop = UDim.new(0, 20), PaddingBottom = UDim.new(0, 18) }, Card)

    local title = Config.Title or "YIN HUB"
    local Heading = InstanceUtility.Text(Card, if string.find(title, "[\128-\255]") then title else string.upper(title), 17, Fonts.Heavy, NightZSettings.White, UDim2.new())
    Heading.ZIndex = 42

    local Content = InstanceUtility.Text(Card, Config.Content or "", 13, Fonts.Medium, NightZSettings.Muted, UDim2.new())
    Content.AutomaticSize = Enum.AutomaticSize.Y
    Content.Size = UDim2.new(1, 0, 0, 0)
    Content.TextWrapped = true
    Content.LayoutOrder = 1
    Content.ZIndex = 42

    local Buttons = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 44),
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        ZIndex = 42,
    }, Card)

    InstanceUtility.Create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, Buttons)

    Dialog.Close = function()
        InstanceUtility.Slide(Card, { Position = UDim2.fromScale(0.5, 1.5) })
        InstanceUtility.Tween(Shade, 0.4, { BackgroundTransparency = 1 })
        task.delay(0.5, Shade.Destroy, Shade)
    end

    for Order, Info in ipairs(Config.Buttons or { { Name = "OK", Primary = true } }) do
        local Button = InstanceUtility.Create("TextButton", {
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromOffset(0, 36),
            BackgroundColor3 = Info.Primary and NightZSettings.Accent or Color3.new(1, 1, 1),
            BackgroundTransparency = Info.Primary and 0 or 0.9,
            AutoButtonColor = false,
            FontFace = Fonts.Bold,
            Text = Info.Name,
            TextSize = 14,
            TextColor3 = Info.Primary and NightZSettings.OnAccent or NightZSettings.White,
            LayoutOrder = Order,
            ZIndex = 43,
        }, Buttons)

        InstanceUtility.Corner(Button, 18)
        InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 20), PaddingRight = UDim.new(0, 20) }, Button)

        Button.MouseButton1Click:Connect(function()
            Dialog.Close()

            if Info.Callback then
                task.spawn(Info.Callback)
            end
        end)
    end

    InstanceUtility.Tween(Shade, 0.4, { BackgroundTransparency = 0.45 })
    InstanceUtility.Slide(Card, { Position = UDim2.fromScale(0.5, 0.5) })

    return Dialog
end

WindowUtility.Notify = function(Window: { [string]: any }, Config: { [string]: any })
    local Slot = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 66),
        BackgroundTransparency = 1,
    }, Window.Toasts)

    local Card = InstanceUtility.Create("TextButton", {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(1.3, 0),
        BackgroundColor3 = Color3.fromRGB(28, 32, 34),
        BackgroundTransparency = 0.04,
        AutoButtonColor = false,
        Text = "",
    }, Slot)

    InstanceUtility.Corner(Card, 12)
    InstanceUtility.Stroke(Card, Color3.new(1, 1, 1), 0.86, 1)

    InstanceUtility.Corner(InstanceUtility.Create("Frame", {
        Position = UDim2.fromOffset(10, 14),
        Size = UDim2.fromOffset(3, 38),
        BackgroundColor3 = NightZSettings.Accent,
        BorderSizePixel = 0,
    }, Card), 2)

    InstanceUtility.Text(Card, string.upper(Config.Title or "YIN HUB"), 13, NightZSettings.Fonts.Heavy, NightZSettings.White, UDim2.fromOffset(26, 10))

    local Content = InstanceUtility.Text(Card, Config.Content or "", 12, NightZSettings.Fonts.Medium, NightZSettings.Muted, UDim2.fromOffset(26, 30))
    Content.AutomaticSize = Enum.AutomaticSize.None
    Content.Size = UDim2.new(1, -40, 0, 28)
    Content.TextWrapped = true
    Content.TextYAlignment = Enum.TextYAlignment.Top
    Content.TextTruncate = Enum.TextTruncate.AtEnd

    local Gone = false
    local Dismiss = function()
        if Gone then return end
        Gone = true
        InstanceUtility.Slide(Card, { Position = UDim2.fromScale(1.3, 0) })
        task.delay(0.8, Slot.Destroy, Slot)
    end

    Card.MouseButton1Click:Connect(Dismiss)
    InstanceUtility.Slide(Card, { Position = UDim2.new() })
    task.delay(Config.Time or 4, Dismiss)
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


------------------------------------------------------------------ window open / close

WindowUtility.SetOpen = function(Window: { [string]: any }, Open: boolean)
    Window.Open = Open
    Window.Home = if Open then Window.Home or Window.Main.Position else Window.Main.Position
    Window.Main.Visible = true

    local Tween = TweenService:Create(Window.Main, TweenInfo.new(0.4, Enum.EasingStyle.Back, Open and Enum.EasingDirection.Out or Enum.EasingDirection.In), {
        Position = Open and Window.Home or Window.Home + UDim2.fromScale(0, 1.2),
    })

    Window.Sliding = true

    Tween.Completed:Connect(function()
        Window.Sliding = false
        if Window.Open then return end

        Window.Main.Visible = false
    end)

    Tween:Play()

    -- frosted glass: blur the game behind the hub while it is open
    if Window.Blur then
        TweenService:Create(Window.Blur, TweenInfo.new(0.4), { Size = Open and 8 or 0 }):Play()
    end

    InstanceUtility.Tween(Window.ToggleStroke, 0.3, { Transparency = Open and 0.2 or 0.6 })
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

    Window.Scale.Scale = math.min(1, (Viewport.X - 24) / Size.X, (Viewport.Y - 24) / Size.Y) * (Window.Zoom or 1)
end

-- the dictionary for the picked language (English = none)
LanguageUtility.Active = function(Window: { [string]: any })
    if Window.Language == "Tiếng Việt" then return Window.Dictionary or {} end

    return Window.Translations and Window.Translations[Window.Language]
end

-- language codes for the automatic translator (fills every string the built-in dictionaries do not have)
LanguageUtility.Codes = {
    ["Tiếng Việt"] = "vi",
    ["Bahasa Indonesia"] = "id",
    ["Filipino"] = "tl",
    ["Русский"] = "ru",
    ["Português"] = "pt",
    ["ไทย"] = "th",
    ["中文"] = "zh-CN",
    ["日本語"] = "ja",
}

LanguageUtility.Auto = {}                                      -- [Language] = { english = translated }
LanguageUtility.Waiting = {}                                   -- [Language] = { english = { [Item] = true } }
LanguageUtility.Queue = { High = {}, Low = {} }                -- strings still to translate
LanguageUtility.Queued = {}                                    -- [Language][english] = true
LanguageUtility.Failed = {}

LanguageUtility.Enabled = function()
    local Env = (getgenv and getgenv()) or _G

    return not Env.YinNoAutoTranslate
end

LanguageUtility.Eligible = function(Text: string)
    if #Text < 2 or #Text > 140 then return false end
    if string.find(Text, "[\n<]") then return false end

    -- never translate the brand or the player's own names
    local Me = game:GetService("Players").LocalPlayer

    if string.lower(Text) == "yin hub" or Text == Me.Name or Text == Me.DisplayName then return false end
    if not string.find(Text, "%a") and not string.find(Text, "[\128-\255]") then return false end

    return true
end

LanguageUtility.CacheFile = function(Code: string)
    return "YinHub_Lang_" .. Code .. ".json"
end

LanguageUtility.LoadCache = function(Language: string)
    if LanguageUtility.Auto[Language] then return end

    LanguageUtility.Auto[Language] = {}

    local Code = LanguageUtility.Codes[Language]

    if not Code or not isfile or not readfile then return end

    pcall(function()
        local File = LanguageUtility.CacheFile(Code)

        if isfile(File) then
            for English, Translated in pairs(game:GetService("HttpService"):JSONDecode(readfile(File))) do
                LanguageUtility.Auto[Language][English] = Translated
            end
        end
    end)
end

LanguageUtility.SaveCache = function(Language: string)
    local Code = LanguageUtility.Codes[Language]

    if not Code or not writefile then return end

    pcall(function()
        writefile(LanguageUtility.CacheFile(Code), game:GetService("HttpService"):JSONEncode(LanguageUtility.Auto[Language]))
    end)
end

LanguageUtility.Lookup = function(Window: { [string]: any }, English: string)
    local Dictionary = LanguageUtility.Active(Window)
    local Known = Dictionary and Dictionary[English]

    if Known then return Known end

    local Auto = LanguageUtility.Auto[Window.Language]

    return Auto and Auto[English]
end

LanguageUtility.Request = function(Code: string, Text: string)
    local Http = (syn and syn.request) or http_request or request or (fluxus and fluxus.request)
    local Body = "client=gtx&sl=en&tl=" .. Code .. "&dt=t&q=" .. game:GetService("HttpService"):UrlEncode(Text)
    local Raw

    if Http then
        local Ok, Result = pcall(Http, {
            Url = "https://translate.googleapis.com/translate_a/single",
            Method = "POST",
            Headers = { ["Content-Type"] = "application/x-www-form-urlencoded" },
            Body = Body,
        })

        Raw = Ok and Result and Result.StatusCode == 200 and Result.Body or nil
    else
        local Ok, Result = pcall(game.HttpGet, game, "https://translate.googleapis.com/translate_a/single?" .. Body)

        Raw = Ok and Result or nil
    end

    if not Raw then return nil end

    local Ok, Data = pcall(game:GetService("HttpService").JSONDecode, game:GetService("HttpService"), Raw)

    if not Ok or type(Data) ~= "table" or type(Data[1]) ~= "table" then return nil end

    local Out = {}

    for _, Segment in ipairs(Data[1]) do
        if type(Segment) == "table" and type(Segment[1]) == "string" then
            table.insert(Out, Segment[1])
        end
    end

    return table.concat(Out)
end

-- translate a batch (one string per line); returns { english = translated } or nil
LanguageUtility.Batch = function(Code: string, List: { string })
    local Result = {}
    local Joined = table.concat(List, "\n")
    local Out = LanguageUtility.Request(Code, Joined)

    if Out then
        local Lines = string.split(Out, "\n")

        if Lines[#Lines] == "" and #Lines == #List + 1 then table.remove(Lines) end

        if #Lines == #List then
            for Index, English in ipairs(List) do
                if Lines[Index] ~= "" then Result[English] = Lines[Index] end
            end

            return Result
        end
    end

    -- line count drifted: fall back to one request per string
    for _, English in ipairs(List) do
        local One = LanguageUtility.Request(Code, English)

        if One and One ~= "" then Result[English] = (string.gsub(One, "\n", " ")) end
        task.wait(0.15)
    end

    return next(Result) and Result or nil
end

LanguageUtility.Pump = function(Window: { [string]: any })
    if LanguageUtility.Pumping then return end

    LanguageUtility.Pumping = true

    task.spawn(function()
        while Window.Gui and Window.Gui.Parent do
            local Language = Window.Language
            local Code = LanguageUtility.Codes[Language]
            local List, Chars = {}, 0

            if not Code then break end

            for _, Name in ipairs({ "High", "Low" }) do
                local Queue = LanguageUtility.Queue[Name]

                while #Queue > 0 and #List < 30 and Chars < 1200 do
                    local Entry = table.remove(Queue, 1)

                    if Entry.Language == Language then
                        table.insert(List, Entry.English)
                        Chars += #Entry.English + 1
                    end
                end

                if #List >= 30 or Chars >= 1200 then break end
            end

            if #List == 0 then break end

            local Done = LanguageUtility.Batch(Code, List)
            local Auto = LanguageUtility.Auto[Language]

            for _, English in ipairs(List) do
                local Translated = Done and Done[English]

                if LanguageUtility.Queued[Language] then LanguageUtility.Queued[Language][English] = nil end

                if Translated then
                    Auto[English] = Translated

                    local Waiting = LanguageUtility.Waiting[Language] and LanguageUtility.Waiting[Language][English]

                    if Waiting then
                        LanguageUtility.Waiting[Language][English] = nil

                        for Item in pairs(Waiting) do
                            if Item.Parent and Window.Language == Language then
                                LanguageUtility.Translate(Window, Item)
                            end
                        end
                    end
                end
            end

            if not Done then
                task.wait(8)
            else
                task.wait(0.2)
            end
        end

        LanguageUtility.SaveCache(Window.Language)
        LanguageUtility.Pumping = false

        -- the language may have changed while we were busy
        if Window.Gui and Window.Gui.Parent and (#LanguageUtility.Queue.High > 0 or #LanguageUtility.Queue.Low > 0) then
            LanguageUtility.Pump(Window)
        end
    end)
end

LanguageUtility.Want = function(Window: { [string]: any }, Item: Instance, English: string)
    local Language = Window.Language

    if not LanguageUtility.Codes[Language] or not LanguageUtility.Enabled() then return end

    LanguageUtility.Waiting[Language] = LanguageUtility.Waiting[Language] or {}

    local Waiting = LanguageUtility.Waiting[Language]

    Waiting[English] = Waiting[English] or setmetatable({}, { __mode = "k" })
    Waiting[English][Item] = true

    LanguageUtility.Queued[Language] = LanguageUtility.Queued[Language] or {}

    if LanguageUtility.Queued[Language][English] then return end

    LanguageUtility.Queued[Language][English] = true

    local Visible = Item:IsA("GuiObject") and Item.Visible and Item.AbsoluteSize.X > 0

    table.insert(LanguageUtility.Queue[Visible and "High" or "Low"], { Language = Language, English = English })
    LanguageUtility.Pump(Window)
end

LanguageUtility.Translate = function(Window: { [string]: any }, Item: Instance)
    if not Item:IsA("TextLabel") and not Item:IsA("TextButton") then return end

    local Dictionary = LanguageUtility.Active(Window)
    local english = Item:GetAttribute("En")
    local last = Item:GetAttribute("Tr")

    -- the script changed the text after we translated it: treat the new text as the English one
    if english and Item.Text ~= english and Item.Text ~= last then
        english = nil
        Item:SetAttribute("En", nil)
        Item:SetAttribute("Tr", nil)
    end

    if not Dictionary then
        -- English: put back what we changed
        if english then
            Item.Text = english
            Item:SetAttribute("En", nil)
            Item:SetAttribute("Tr", nil)
        end

        return
    end

    if not english then
        english = Item.Text

        if not LanguageUtility.Eligible(english) then return end

        Item:SetAttribute("En", english)
    end

    local translated = LanguageUtility.Lookup(Window, english)

    if translated then
        Item.Text = translated
        Item:SetAttribute("Tr", translated)
    else
        Item.Text = english
        Item:SetAttribute("Tr", english)
        LanguageUtility.Want(Window, Item, english)
    end
end

LanguageUtility.Say = function(Text: string)
    local Window = LanguageUtility.Window
    local Dictionary = Window and LanguageUtility.Active(Window)

    if not Dictionary then return Text end

    local parts = {}

    for part in string.gmatch(Text, "[^,]+") do
        part = string.gsub(part, "^%s+", "")
        table.insert(parts, LanguageUtility.Lookup(Window, part) or part)
    end

    return table.concat(parts, ", ")
end

LanguageUtility.Apply = function(Window: { [string]: any })
    LanguageUtility.LoadCache(Window.Language)

    -- visible text first, so the open tab translates before the rest
    local Rest = {}

    for _, Item in Window.Gui:GetDescendants() do
        if (Item:IsA("TextLabel") or Item:IsA("TextButton")) and Item:IsA("GuiObject") and Item.Visible and Item.AbsoluteSize.X > 0 then
            LanguageUtility.Translate(Window, Item)
        else
            table.insert(Rest, Item)
        end
    end

    for _, Item in ipairs(Rest) do
        LanguageUtility.Translate(Window, Item)
    end

    for Dropdown in LanguageUtility.Dropdowns do
        pcall(Dropdown.Refresh)
    end
end


------------------------------------------------------------------ window open / close

WindowUtility.SetOpen = function(Window: { [string]: any }, Open: boolean)
    Window.Open = Open
    Window.Home = if Open then Window.Home or Window.Main.Position else Window.Main.Position
    Window.Main.Visible = true

    local Tween = TweenService:Create(Window.Main, TweenInfo.new(0.4, Enum.EasingStyle.Back, Open and Enum.EasingDirection.Out or Enum.EasingDirection.In), {
        Position = Open and Window.Home or Window.Home + UDim2.fromScale(0, 1.2),
    })

    Window.Sliding = true

    Tween.Completed:Connect(function()
        Window.Sliding = false
        if Window.Open then return end

        Window.Main.Visible = false
    end)

    Tween:Play()

    -- frosted glass: blur the game behind the hub while it is open
    if Window.Blur then
        TweenService:Create(Window.Blur, TweenInfo.new(0.4), { Size = Open and 8 or 0 }):Play()
    end

    InstanceUtility.Tween(Window.ToggleStroke, 0.3, { Transparency = Open and 0.2 or 0.6 })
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

    Window.Scale.Scale = math.min(1, (Viewport.X - 24) / Size.X, (Viewport.Y - 24) / Size.Y) * (Window.Zoom or 1)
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


------------------------------------------------------------------ window

NightZ.CreateWindow = function(Config: { [string]: any })
    local Fonts = NightZSettings.Fonts
    local White = NightZSettings.White

    local Window = {
        Pages = {},
        Tabs = {},
        TabByPage = {},
        Flags = {},
        Index = {},
        Connections = {},
        Open = true,
        Lite = true,
        Language = Config.Language,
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
        Position = UDim2.new(1, -20, 1, -20),
        Size = UDim2.fromOffset(300, 600),
        BackgroundTransparency = 1,
        ZIndex = 5,
    }, Window.Gui)

    InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 8), VerticalAlignment = Enum.VerticalAlignment.Bottom, SortOrder = Enum.SortOrder.LayoutOrder }, Window.Toasts)

    -- main glass panel
    Window.Main = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(NightZSettings.Size.X, NightZSettings.Size.Y),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.03,
        ClipsDescendants = true,
    }, Window.Gui)

    InstanceUtility.Corner(Window.Main, 20)
    InstanceUtility.Create("UIGradient", {
        Rotation = 90,
        Color = ColorSequence.new(Color3.fromRGB(9, 9, 11), Color3.fromRGB(0, 0, 0)),
    }, Window.Main)

    -- glowing border: a soft white sweep that slowly orbits the panel
    local EdgeStroke = InstanceUtility.Stroke(Window.Main, Color3.new(1, 1, 1), 0.35, 1.6)
    local EdgeGradient = InstanceUtility.Create("UIGradient", {
        Color = ColorSequence.new(Color3.new(1, 1, 1)),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.1),
            NumberSequenceKeypoint.new(0.3, 0.85),
            NumberSequenceKeypoint.new(0.6, 1),
            NumberSequenceKeypoint.new(0.85, 0.7),
            NumberSequenceKeypoint.new(1, 0.1),
        }),
    }, EdgeStroke)

    table.insert(Window.Connections, RunService.Heartbeat:Connect(function()
        EdgeGradient.Rotation = (os.clock() * 40) % 360
    end))

    -- smooth white curve (crescent) glowing in from the bottom-right, behind all content
    local BgImage = Config.Background
    if BgImage == nil then BgImage = NightZSettings.Background end

    if type(BgImage) == "number" then BgImage = "rbxassetid://" .. BgImage end

    if BgImage and BgImage ~= "" then
        local Picture = InstanceUtility.Create("ImageLabel", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Image = BgImage,
            ScaleType = Enum.ScaleType.Crop,
            ImageTransparency = 1 - (Config.BackgroundOpacity or NightZSettings.BackgroundOpacity),
            ZIndex = 0,
        }, Window.Main)

        InstanceUtility.Corner(Picture, 20)

        InstanceUtility.Create("UIGradient", {
            Rotation = 90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.35),
                NumberSequenceKeypoint.new(1, 0),
            }),
        }, Picture)
    end

    local Swoosh = InstanceUtility.Create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 0 }, Window.Main)

    local Arc = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.86, 0, 1.02, 0),
        Size = UDim2.fromOffset(760, 420),
        Rotation = -24,
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
    }, Swoosh)

    InstanceUtility.Corner(Arc, 210)
    InstanceUtility.Create("UIGradient", {
        Rotation = 0,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.45, 0.96),
            NumberSequenceKeypoint.new(1, 0.8),
        }),
    }, Arc)

    local Cut = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.76, 0, 0.9, 0),
        Size = UDim2.fromOffset(760, 420),
        Rotation = -24,
        BackgroundColor3 = Color3.fromRGB(3, 3, 4),
        BorderSizePixel = 0,
    }, Swoosh)

    InstanceUtility.Corner(Cut, 210)

    -- thin bright rim along the curve
    local Rim = InstanceUtility.Stroke(Cut, Color3.new(1, 1, 1), 0.55, 1.5)
    InstanceUtility.Create("UIGradient", {
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.55, 0.9),
            NumberSequenceKeypoint.new(1, 0.15),
        }),
    }, Rim)

    -- slow drifting white gradient waves
    local Waves = {}

    for Index, Info in ipairs({
        { Y = 0.78, Rot = -18, H = 200, Fade = 0.9, Speed = 0.35 },
        { Y = 0.95, Rot = -26, H = 260, Fade = 0.84, Speed = 0.25 },
        { Y = 0.2, Rot = 14, H = 150, Fade = 0.95, Speed = 0.3 },
    }) do
        local Wave = InstanceUtility.Create("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.6, Info.Y),
            Size = UDim2.fromOffset(1100, Info.H),
            Rotation = Info.Rot,
            BackgroundColor3 = Color3.new(1, 1, 1),
            BorderSizePixel = 0,
        }, Swoosh)

        InstanceUtility.Corner(Wave, Info.H / 2)
        InstanceUtility.Create("UIGradient", {
            Rotation = 0,
            Color = ColorSequence.new(Color3.fromRGB(120, 120, 128), Color3.new(1, 1, 1)),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.55, 0.985),
                NumberSequenceKeypoint.new(1, Info.Fade),
            }),
        }, Wave)

        Waves[Index] = { Frame = Wave, Info = Info }
    end

    table.insert(Window.Connections, RunService.Heartbeat:Connect(function()
        local t = os.clock()

        for Index, Item in ipairs(Waves) do
            Item.Frame.Position = UDim2.new(0.6 + math.sin(t * Item.Info.Speed + Index) * 0.06, 0, Item.Info.Y + math.sin(t * Item.Info.Speed * 1.3 + Index * 2) * 0.05, 0)
            Item.Frame.Rotation = Item.Info.Rot + math.sin(t * Item.Info.Speed * 0.8 + Index) * 4
        end
    end))

    Window.Scale = InstanceUtility.Create("UIScale", { Scale = 1 }, Window.Main)
    WindowUtility.Fit(Window)
    table.insert(Window.Connections, workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
        WindowUtility.Fit(Window)
    end))

    Window.Home = Window.Main.Position

    -- blur behind the glass (the gui itself stays sharp)
    if Config.Blur ~= false then
        local ok, Blur = pcall(Instance.new, "BlurEffect")

        if ok then
            Blur.Size = 0
            Blur.Parent = Lighting
            Window.Blur = Blur
            TweenService:Create(Blur, TweenInfo.new(0.5), { Size = 8 }):Play()
        end
    end

    -- left tab list panel
    local RW = NightZSettings.RailWidth

    local Rail = InstanceUtility.Create("Frame", {
        Position = UDim2.fromOffset(10, 10),
        Size = UDim2.fromOffset(RW, 420),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.96,
    }, Window.Main)

    InstanceUtility.Corner(Rail, 18)
    InstanceUtility.Stroke(Rail, Color3.new(1, 1, 1), 0.88, 1)

    local Logo = InstanceUtility.Create("ImageLabel", {
        Position = UDim2.fromOffset(14, 11),
        Size = UDim2.fromOffset(28, 28),
        BackgroundTransparency = 1,
        Image = NightZSettings.Logo,
    }, Rail)

    InstanceUtility.Corner(Logo, 7)

    local TabsTitle = InstanceUtility.Text(Rail, "YIN HUB", 13, Fonts.Heavy, Color3.fromRGB(240, 240, 245), UDim2.fromOffset(50, 16))

    local Badge = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -14, 0, 12),
        Size = UDim2.fromOffset(30, 26),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.88,
    }, Rail)

    InstanceUtility.Corner(Badge, 13)

    Window.TabCount = InstanceUtility.Create("TextLabel", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        FontFace = Fonts.Bold,
        Text = "0",
        TextSize = 12,
        TextColor3 = White,
    }, Badge)

    InstanceUtility.Create("Frame", {
        Position = UDim2.fromOffset(14, 48),
        Size = UDim2.new(1, -28, 0, 1),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.9,
        BorderSizePixel = 0,
    }, Rail)

    Window.Rail = InstanceUtility.Create("ScrollingFrame", {
        Position = UDim2.fromOffset(8, 56),
        Size = UDim2.new(1, -16, 0, 292),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = Color3.new(1, 1, 1),
        ScrollBarImageTransparency = 0.6,
    }, Rail)

    InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, Window.Rail)

    -- About button pinned to the bottom (player avatar)
    Window.AboutItem = InstanceUtility.Create("TextButton", {
        Position = UDim2.new(0, 8, 1, -60),
        Size = UDim2.new(1, -16, 0, 52),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.95,
        AutoButtonColor = false,
        Text = "",
    }, Rail)

    InstanceUtility.Corner(Window.AboutItem, 14)
    Window.AboutStroke = InstanceUtility.Stroke(Window.AboutItem, Color3.new(1, 1, 1), 0.93, 1.2)

    local Me = Players.LocalPlayer
    local Avatar = InstanceUtility.Create("ImageLabel", {
        Position = UDim2.fromOffset(9, 9),
        Size = UDim2.fromOffset(34, 34),
        BackgroundColor3 = Color3.fromRGB(40, 40, 44),
        Image = "",
    }, Window.AboutItem)

    InstanceUtility.Corner(Avatar, 17)

    task.spawn(function()
        local ok, Image = pcall(Players.GetUserThumbnailAsync, Players, Me.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)

        if ok and Avatar.Parent then
            Avatar.Image = Image
        end
    end)

    InstanceUtility.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(55, 8),
        Size = UDim2.new(1, -80, 0, 18),
        FontFace = Fonts.Bold,
        Text = "About",
        TextSize = 14,
        TextColor3 = Color3.fromRGB(225, 225, 230),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, Window.AboutItem)

    InstanceUtility.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(55, 27),
        Size = UDim2.new(1, -80, 0, 14),
        FontFace = Fonts.Medium,
        Text = Me.DisplayName,
        TextSize = 11,
        TextColor3 = Color3.fromRGB(140, 140, 148),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, Window.AboutItem)

    local AboutArrow = InstanceUtility.Icon(Window.AboutItem, "chevron-right", 12, UDim2.new(1, -22, 0.5, -6), Color3.new(1, 1, 1))
    AboutArrow.ImageTransparency = 0.6

    Window.AboutItem.MouseEnter:Connect(function()
        if Window.Current ~= "About" then
            InstanceUtility.Tween(Window.AboutItem, 0.2, { BackgroundTransparency = 0.91 })
        end
    end)

    Window.AboutItem.MouseLeave:Connect(function()
        if Window.Current ~= "About" then
            InstanceUtility.Tween(Window.AboutItem, 0.2, { BackgroundTransparency = 0.95 })
        end
    end)

    Window.AboutItem.MouseButton1Click:Connect(function()
        PageUtility.Show(Window, "About")
    end)

    -- top bar: search, minimize, close
    Window.SearchBox = InstanceUtility.Create("TextBox", {
        Position = UDim2.fromOffset(RW + 22, 13),
        Size = UDim2.fromOffset(372, 36),
        BackgroundColor3 = Color3.fromRGB(22, 22, 24),
        BackgroundTransparency = 0.04,
        FontFace = Fonts.Medium,
        PlaceholderText = "Search...",
        PlaceholderColor3 = Color3.fromRGB(150, 150, 156),
        Text = "",
        TextSize = 14,
        TextColor3 = White,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
    }, Window.Main)

    InstanceUtility.Corner(Window.SearchBox, 18)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 40), PaddingRight = UDim.new(0, 40) }, Window.SearchBox)

    local SearchStroke = InstanceUtility.Stroke(Window.SearchBox, Color3.new(1, 1, 1), 0.9, 1)

    Window.SearchBox.Focused:Connect(function()
        InstanceUtility.Tween(SearchStroke, 0.2, { Color = NightZSettings.Accent, Transparency = 0.2 })
    end)

    Window.SearchBox.FocusLost:Connect(function()
        InstanceUtility.Tween(SearchStroke, 0.2, { Color = Color3.new(1, 1, 1), Transparency = 0.9 })
    end)

    -- magnifier drawn from frames (no icon asset needed)
    local Lens = InstanceUtility.Create("Frame", {
        Position = UDim2.fromOffset(-28, 11),
        Size = UDim2.fromOffset(11, 11),
        BackgroundTransparency = 1,
    }, Window.SearchBox)

    InstanceUtility.Corner(Lens, 6)
    InstanceUtility.Create("UIStroke", { Color = Color3.fromRGB(215, 215, 220), Thickness = 1.6 }, Lens)

    InstanceUtility.Create("Frame", {
        Position = UDim2.fromOffset(-16, 23),
        Size = UDim2.fromOffset(1.6, 6),
        Rotation = -45,
        BackgroundColor3 = Color3.fromRGB(215, 215, 220),
        BorderSizePixel = 0,
    }, Window.SearchBox)

    local Hint = InstanceUtility.Text(Window.SearchBox, "/", 14, Fonts.Bold, Color3.fromRGB(170, 176, 178), UDim2.new(1, 24, 0.5, -9))
    Hint.AnchorPoint = Vector2.new(1, 0)

    -- navigation pill: Home / About
    local Nav = InstanceUtility.Create("Frame", {
        Position = UDim2.fromOffset(RW + 404, 13),
        Size = UDim2.fromOffset(134, 36),
        BackgroundColor3 = Color3.fromRGB(22, 22, 24),
        BackgroundTransparency = 0.04,
    }, Window.Main)

    InstanceUtility.Corner(Nav, 18)
    InstanceUtility.Stroke(Nav, Color3.new(1, 1, 1), 0.9, 1)

    local NavItems = {}

    local function NavItem(Name: string, X: number, DrawIcon: (Frame, Color3) -> ())
        local Item = InstanceUtility.Create("TextButton", {
            Position = UDim2.fromOffset(X, 3),
            Size = UDim2.fromOffset(40, 30),
            BackgroundColor3 = Color3.fromRGB(60, 60, 64),
            BackgroundTransparency = 1,
            AutoButtonColor = false,
            Text = "",
            ClipsDescendants = true,
        }, Nav)

        InstanceUtility.Corner(Item, 15)

        local Icon = InstanceUtility.Create("Frame", {
            Position = UDim2.fromOffset(11, 6),
            Size = UDim2.fromOffset(18, 18),
            BackgroundTransparency = 1,
        }, Item)

        local Label = InstanceUtility.Create("TextLabel", {
            Position = UDim2.fromOffset(33, 0),
            Size = UDim2.new(1, -33, 1, 0),
            BackgroundTransparency = 1,
            FontFace = NightZSettings.Fonts.Bold,
            Text = Name,
            TextSize = 13,
            TextColor3 = White,
            TextTransparency = 1,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, Item)

        DrawIcon(Icon, White)
        NavItems[Name] = { Item = Item, Label = Label, X = X, Icon = Icon }

        Item.MouseButton1Click:Connect(function()
            if Name == "About" then
                PageUtility.Show(Window, "About")
            else
                PageUtility.Show(Window, Window.Tabs[1] and Window.Tabs[1].PageName or "About")
            end
        end)
    end

    local function Line(Parent: Frame, X: number, Y: number, W: number, H: number, Rot: number, Color: Color3)
        InstanceUtility.Create("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(X, Y),
            Size = UDim2.fromOffset(W, H),
            Rotation = Rot,
            BackgroundColor3 = Color,
            BorderSizePixel = 0,
        }, Parent)
    end

    -- house icon drawn from frames
    NavItem("Home", 3, function(Icon, Color)
        Line(Icon, 5.2, 6.2, 9, 1.8, -42, Color)
        Line(Icon, 12.8, 6.2, 9, 1.8, 42, Color)

        local Body = InstanceUtility.Create("Frame", {
            Position = UDim2.fromOffset(3.5, 8),
            Size = UDim2.fromOffset(11, 8),
            BackgroundTransparency = 1,
        }, Icon)

        InstanceUtility.Create("UIStroke", { Color = Color, Thickness = 1.6, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Body)
    end)

    NavItem("About", 45, function(Icon, Color)
        Icon.Size = UDim2.fromOffset(18, 18)

        local Head = InstanceUtility.Create("Frame", {
            Position = UDim2.fromOffset(5.5, 1),
            Size = UDim2.fromOffset(7, 7),
            BackgroundTransparency = 1,
        }, Icon)

        InstanceUtility.Corner(Head, 4)
        InstanceUtility.Create("UIStroke", { Color = Color, Thickness = 1.6 }, Head)

        local Shoulders = InstanceUtility.Create("Frame", {
            Position = UDim2.fromOffset(2.5, 10),
            Size = UDim2.fromOffset(13, 7),
            BackgroundTransparency = 1,
        }, Icon)

        InstanceUtility.Corner(Shoulders, 6)
        InstanceUtility.Create("UIStroke", { Color = Color, Thickness = 1.6 }, Shoulders)
    end)

    Window.PaintNav = function()
        local Selected = Window.Current == "About" and "About" or "Home"
        local X = 3

        for _, Name in ipairs({ "Home", "About" }) do
            local Entry = NavItems[Name]
            local On = Name == Selected
            local W = On and 86 or 40

            InstanceUtility.Tween(Entry.Item, 0.25, {
                Position = UDim2.fromOffset(X, 3),
                Size = UDim2.fromOffset(W, 30),
                BackgroundTransparency = On and 0 or 1,
            })
            InstanceUtility.Tween(Entry.Label, 0.25, { TextTransparency = On and 0 or 1 })
            X += W + 2
        end
    end

    Window.PaintNav()

    -- window controls: red = close, yellow = minimize, green = shrink / grow
    local function Dot(X: number, Color: Color3, Glyph: string, Click: () -> ())
        local Button = InstanceUtility.Create("TextButton", {
            Position = UDim2.fromOffset(X, 23),
            Size = UDim2.fromOffset(16, 16),
            BackgroundColor3 = Color,
            AutoButtonColor = false,
            Text = "",
        }, Window.Main)

        InstanceUtility.Corner(Button, 8)
        InstanceUtility.Stroke(Button, Color3.new(0, 0, 0), 0.75, 1)

        local Mark = InstanceUtility.Create("TextLabel", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            FontFace = NightZSettings.Fonts.Heavy,
            Text = Glyph,
            TextSize = 12,
            TextColor3 = Color3.fromRGB(40, 20, 20),
            TextTransparency = 1,
        }, Button)

        Button.MouseEnter:Connect(function()
            InstanceUtility.Tween(Mark, 0.12, { TextTransparency = 0.1 })
        end)

        Button.MouseLeave:Connect(function()
            InstanceUtility.Tween(Mark, 0.12, { TextTransparency = 1 })
        end)

        Button.MouseButton1Click:Connect(Click)
    end

    local DX = RW + 568

    Dot(DX, Color3.fromRGB(255, 95, 87), "×", function()
        Window.Dialog({
            Title = "CLOSE YIN HUB",
            Content = "This closes the hub completely.\nRun the script again to reopen it.",
            Buttons = {
                { Name = "Cancel" },
                { Name = "Close", Primary = true, Callback = function()
                    Window.Destroy()
                end },
            },
        })
    end)

    Dot(DX + 26, Color3.fromRGB(254, 188, 46), "–", function()
        WindowUtility.SetOpen(Window, false)
    end)

    Dot(DX + 52, Color3.fromRGB(40, 200, 64), "+", function()
        Window.Zoom = if Window.Zoom == 0.8 then 1 else 0.8
        WindowUtility.Fit(Window)
    end)

    -- content area
    Window.Content = InstanceUtility.Create("Frame", {
        Position = UDim2.fromOffset(RW + 22, 62),
        Size = UDim2.fromOffset(630, 368),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
    }, Window.Main)

    Window.Results = InstanceUtility.Create("ScrollingFrame", {
        Position = UDim2.fromOffset(RW + 22, 62),
        Size = UDim2.fromOffset(630, 368),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = NightZSettings.Accent,
        Visible = false,
        ZIndex = 3,
    }, Window.Main)

    InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, Window.Results)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 8), PaddingBottom = UDim.new(0, 12) }, Window.Results)

    Window.SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
        SearchUtility.Refresh(Window)
    end)

    -- press / to jump to the search box
    table.insert(Window.Connections, UserInputService.InputBegan:Connect(function(Input: InputObject, Processed: boolean)
        if Processed or Input.KeyCode ~= Enum.KeyCode.Slash then return end
        if not Window.Open then return end

        task.defer(function()
            Window.SearchBox.Text = ""
            Window.SearchBox:CaptureFocus()
        end)
    end))

    AboutUtility.Build(Window, Config)

    -- drag the window by the logo, the empty top strip or the rail
    local DragOrigin, DragStart

    local function DragZone(Zone: GuiObject)
        Zone.InputBegan:Connect(function(Input: InputObject)
            if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then return end

            DragOrigin = Input.Position
            DragStart = Window.Main.Position
        end)
    end

    DragZone(Rail)
    DragZone(InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 10),
        BackgroundTransparency = 1,
    }, Window.Main))

    Window.DragEnd = UserInputService.InputEnded:Connect(function(Input: InputObject)
        if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then return end

        DragOrigin = nil
    end)

    Window.DragMove = UserInputService.InputChanged:Connect(function(Input: InputObject)
        if not DragOrigin then return end
        if Input.UserInputType ~= Enum.UserInputType.MouseMovement and Input.UserInputType ~= Enum.UserInputType.Touch then return end

        local d = Input.Position - DragOrigin
        Window.Main.Position = UDim2.new(DragStart.X.Scale, DragStart.X.Offset + d.X, DragStart.Y.Scale, DragStart.Y.Offset + d.Y)
        Window.Home = Window.Main.Position
    end)

    -- entrance animation
    Window.Main.Position = Window.Home + UDim2.fromScale(0, 0.15)
    TweenService:Create(Window.Main, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = Window.Home }):Play()

    -- language question on first start (same flow as before)
    local function AskLanguage()
        if Config.Language or not Config.OnLanguage then return end

        WindowUtility.Dialog(Window, {
            Title = "LANGUAGE / NGÔN NGỮ",
            Content = "Pick the hub language.\nChọn ngôn ngữ cho hub.",
            Buttons = {
                { Name = "English", Callback = function()
                    Config.Language = "English"
                    pcall(Config.OnLanguage, "English")
                end },
                { Name = "Tiếng Việt", Primary = true, Callback = function()
                    Config.Language = "Tiếng Việt"
                    pcall(Config.OnLanguage, "Tiếng Việt")
                end },
            },
        })
    end

    task.defer(AskLanguage)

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


    Window.SetDevice = function(Kind: string)
        Window.Device = Kind
    end

    Window.Restart = function()
        Config.Language = nil
        AskLanguage()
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
        if Window.Blur then
            Window.Blur:Destroy()
            Window.Blur = nil
        end

        Window.LanguageHook:Disconnect()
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
