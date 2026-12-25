--!nonstrict
--[[
	Zen UI Library  v1.1.0
	Luxury monochrome dashboard: black canvas, graphite cards, silver/white accents.

	Layout (original, not derived from any reference layout):
	  * Large header card  : main icon tile, wordmark, live stat chips, profile + status
	  * Floating dock      : detached pill navigation at the bottom, active tab expands its label
	  * Asymmetric lanes   : three uneven lanes (40 / 33 / 27 %), cards flow into the shortest lane
	  * Expandable cards   : every section is a collapsible card with an animated body

	API (same entry points as the YinHub library, so existing scripts port with one line):
	  local ZenUI = loadstring(...)()            -- or require
	  local Window  = ZenUI.CreateWindow{ Title, Subtitle, Version, Status, Size, ToggleKey, Folder,
	                                         Icon, Discord, Profile, Parent, NoGethui }
	  local Tab     = Window:AddTab{ Name, Icon, Desc }
	  local Card    = Tab:AddSection{ Name, Desc, Open, Lane }
	  Card:AddToggle / AddButton / AddSlider / AddDropdown / AddInput / AddColor / AddKeybind / AddLabel
	  (the same Add* methods also work directly on a Tab; they go into an auto-created card)
	  Window.Notify{ Title, Content, Time }      Window.Dialog{ Title, Content, Buttons }
	  Window.Save(name)  Window.Load(name)       Window.SetOpen(bool)   Window.SetStatus(text, color)
	  Window.Destroy()   Window.Flags[flag]

	Not carried over from the YinHub library: search bar, sub-tabs, auto-translation, About page.
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local Stats = game:GetService("Stats")

------------------------------------------------------------------ theme

local Theme = {
	-- supplied by you in the request
	MainIcon = "rbxassetid://131370453317519",
	Discord = "https://discord.gg/NWxthVA4EA",

	Title = "ZEN HUB",
	Subtitle = "Luxury control suite",
	Version = "v1.1.0",
	Size = Vector2.new(1000, 620),
	ToggleKey = Enum.KeyCode.RightControl,
	Folder = "ZenUI",

	Black = Color3.fromRGB(0, 0, 0),
	Graphite = Color3.fromRGB(16, 16, 18),
	GraphiteHigh = Color3.fromRGB(26, 26, 29),
	White = Color3.fromRGB(246, 246, 248),
	Silver = Color3.fromRGB(165, 168, 176),
	Dim = Color3.fromRGB(104, 106, 114),
	Off = Color3.fromRGB(40, 40, 44),
	OnAccent = Color3.fromRGB(8, 8, 10),
	Online = Color3.fromRGB(235, 235, 240),

	-- width share of the three lanes (asymmetric on purpose)
	Lanes = { 0.40, 0.33, 0.27 },

	-- font families are the engine built-ins; mutate the fields (do not replace the table)
	Fonts = {
		Display = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.ExtraBold),
		Bold = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold),
		Medium = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Medium),
		Mono = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Medium),
	},

	-- icon ids copied from the Icons table of the uploaded YinHub__15_.lua (source: your file)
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
		["user"] = "rbxassetid://111882894665866",
		-- the two below are not in the YinHub__15_ ids I copied, so they are left unset on purpose
	},
}

local ZenUI = { Theme = Theme, Version = "1.1.0" }

------------------------------------------------------------------ instance helpers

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
	local Playing = TweenService:Create(Object, Info, Goal)

	Playing:Play()

	return Playing
end

local function Corner(Parent, Radius)
	return New("UICorner", { CornerRadius = UDim.new(0, Radius) }, Parent)
end

local function Stroke(Parent, Color, Transparency, Thickness)
	return New("UIStroke", {
		Color = Color,
		Transparency = Transparency,
		Thickness = Thickness or 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	}, Parent)
end

local function Pad(Parent, Left, Top, Right, Bottom)
	return New("UIPadding", {
		PaddingLeft = UDim.new(0, Left),
		PaddingTop = UDim.new(0, Top),
		PaddingRight = UDim.new(0, Right),
		PaddingBottom = UDim.new(0, Bottom),
	}, Parent)
end

local function List(Parent, Padding, Horizontal)
	return New("UIListLayout", {
		Padding = UDim.new(0, Padding or 0),
		SortOrder = Enum.SortOrder.LayoutOrder,
		FillDirection = Horizontal and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical,
	}, Parent)
end

local function Text(Parent, Content, Size, Face, Color, Position)
	return New("TextLabel", {
		BackgroundTransparency = 1,
		AutomaticSize = Enum.AutomaticSize.XY,
		Position = Position or UDim2.new(),
		FontFace = Face,
		Text = Content,
		TextSize = Size,
		TextColor3 = Color,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, Parent)
end

-- pin a label to a fixed width so long text truncates instead of running under controls
local function Limit(Label, Reserve, Height)
	Label.AutomaticSize = Enum.AutomaticSize.None
	Label.Size = UDim2.new(1, -(Label.Position.X.Offset + Reserve), 0, Height)
	Label.TextTruncate = Enum.TextTruncate.AtEnd
end

local function Spaced(Content)
	local Out = {}

	for Char in string.gmatch(Content, utf8.charpattern) do
		table.insert(Out, Char)
	end

	return table.concat(Out, "\u{2009}")
end

local function ResolveIcon(Icon)
	if type(Icon) == "number" then
		return "rbxassetid://" .. Icon
	end

	if type(Icon) == "string" then
		if Theme.Icons[Icon] then return Theme.Icons[Icon] end
		if string.find(Icon, "rbxasset") or string.find(Icon, "http") then return Icon end
		if tonumber(Icon) then return "rbxassetid://" .. Icon end
	end

	return nil
end

local function IsPress(Input)
	return Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch
end

local function IsMove(Input)
	return Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch
end

local function GetHost(Config)
	if Config.Parent then return Config.Parent end

	if not Config.NoGethui and typeof(gethui) == "function" then
		local Ok, Host = pcall(gethui)
		if Ok and Host then return Host end
	end

	local Ok = pcall(function()
		return CoreGui.Name
	end)

	if Ok then return CoreGui end

	return Players.LocalPlayer:WaitForChild("PlayerGui")
end

-- a small "v" drawn from two bars, so no icon asset is needed
local function Chevron(Parent, Position, Color)
	local Holder = New("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = Position,
		Size = UDim2.fromOffset(12, 12),
		BackgroundTransparency = 1,
	}, Parent)

	New("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(3.6, 5.2),
		Size = UDim2.fromOffset(6.5, 1.6),
		Rotation = 45,
		BackgroundColor3 = Color,
		BorderSizePixel = 0,
	}, Holder)

	New("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(8.4, 5.2),
		Size = UDim2.fromOffset(6.5, 1.6),
		Rotation = -45,
		BackgroundColor3 = Color,
		BorderSizePixel = 0,
	}, Holder)

	return Holder
end

------------------------------------------------------------------ rows

local Controls = {}

-- estimated height bookkeeping so new cards land in the shortest lane
local function Bump(Section, Amount)
	local Est = Section.Tab.Est
	Est[Section.Lane] = Est[Section.Lane] + Amount
end

local function MakeRow(Section, Name, Desc, Height, Reserve)
	local Fonts = Theme.Fonts
	local HasDesc = Desc ~= nil and Desc ~= ""

	local Row = New("TextButton", {
		Name = "Row",
		Size = UDim2.new(1, 0, 0, Height),
		BackgroundColor3 = Theme.White,
		BackgroundTransparency = 1,
		AutoButtonColor = false,
		Text = "",
	}, Section.Content)

	Corner(Row, 11)

	Row.MouseEnter:Connect(function()
		Tween(Row, 0.15, { BackgroundTransparency = 0.955 })
	end)

	Row.MouseLeave:Connect(function()
		Tween(Row, 0.2, { BackgroundTransparency = 1 })
	end)

	local Title = Text(Row, Name or "", 13, Fonts.Bold, Theme.White, UDim2.fromOffset(12, HasDesc and 8 or 11))
	Title.Name = "Title"
	Limit(Title, Reserve or 64, 18)

	if HasDesc then
		local DescLabel = Text(Row, Desc, 11, Fonts.Medium, Theme.Silver, UDim2.fromOffset(12, 27))
		DescLabel.Name = "Desc"
		Limit(DescLabel, Reserve or 64, 14)
	end

	Bump(Section, Height + 2)

	return Row
end

local function Register(Section, Config, Control)
	Control.SetName = function(Content)
		Control.Row.Title.Text = Content
	end

	Control.Destroy = function()
		Control.Row:Destroy()
	end

	if Config.Flag then
		Control.Default = Config.Default
		Section.Window.Flags[Config.Flag] = Control
	end

	return Control
end

local function HasDesc(Config)
	return Config.Desc ~= nil and Config.Desc ~= ""
end

------------------------------------------------------------------ toggle

function Controls.AddToggle(Section, Config)
	local Row = MakeRow(Section, Config.Name, Config.Desc, HasDesc(Config) and 52 or 40, 64)
	local Toggle = { Value = false, Row = Row }

	local Track = New("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -12, 0.5, 0),
		Size = UDim2.fromOffset(40, 22),
		BackgroundColor3 = Theme.Off,
	}, Row)

	Corner(Track, 11)

	-- one stroke does both jobs: a hairline rim when off, a soft glow when on
	local Rim = Stroke(Track, Theme.White, 0.9, 1)

	local Knob = New("Frame", {
		Position = UDim2.fromOffset(3, 3),
		Size = UDim2.fromOffset(16, 16),
		BackgroundColor3 = Theme.Silver,
	}, Track)

	Corner(Knob, 8)

	Toggle.Set = function(Value)
		Value = Value == true
		Toggle.Value = Value

		Tween(Track, 0.25, { BackgroundColor3 = Value and Theme.White or Theme.Off })
		Tween(Knob, 0.25, {
			Position = UDim2.fromOffset(Value and 21 or 3, 3),
			BackgroundColor3 = Value and Theme.OnAccent or Theme.Silver,
		})
		Tween(Rim, 0.25, {
			Transparency = Value and 0.7 or 0.9,
			Thickness = Value and 3 or 1,
		})

		if Config.Callback then
			task.spawn(Config.Callback, Value)
		end
	end

	Row.MouseButton1Click:Connect(function()
		Toggle.Set(not Toggle.Value)
	end)

	if Config.Default == true then
		Toggle.Set(true)
	end

	return Register(Section, Config, Toggle)
end

------------------------------------------------------------------ button

function Controls.AddButton(Section, Config)
	local Row = MakeRow(Section, Config.Name, Config.Desc, HasDesc(Config) and 52 or 40, 84)
	local Button = { Row = Row }

	local Capsule = New("TextLabel", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -12, 0.5, 0),
		Size = UDim2.new(0, 0, 0, 24),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = Theme.White,
		BackgroundTransparency = 0.93,
		FontFace = Theme.Fonts.Mono,
		Text = string.upper(Config.ButtonText or "Run"),
		TextSize = 10,
		TextColor3 = Theme.White,
	}, Row)

	Corner(Capsule, 12)
	Stroke(Capsule, Theme.White, 0.85, 1)
	Pad(Capsule, 12, 0, 12, 0)

	Row.MouseEnter:Connect(function()
		Tween(Capsule, 0.18, { BackgroundTransparency = 0, TextColor3 = Theme.OnAccent })
	end)

	Row.MouseLeave:Connect(function()
		Tween(Capsule, 0.22, { BackgroundTransparency = 0.93, TextColor3 = Theme.White })
	end)

	Row.MouseButton1Click:Connect(function()
		if Config.Callback then
			task.spawn(Config.Callback)
		end
	end)

	Button.Fire = function()
		if Config.Callback then
			task.spawn(Config.Callback)
		end
	end

	return Register(Section, {}, Button)
end

------------------------------------------------------------------ slider

function Controls.AddSlider(Section, Config)
	local Window = Section.Window
	local Min = Config.Min or 0
	local Max = Config.Max or 100
	local Step = Config.Step or 1

	if Max <= Min then Max = Min + 1 end
	if Step <= 0 then Step = 1 end

	local Height = HasDesc(Config) and 70 or 54
	local Row = MakeRow(Section, Config.Name, Config.Desc, Height, 84)
	local Slider = { Value = Min, Row = Row }

	local Decimals = Config.Decimals
	if Decimals == nil then
		local Fraction = string.match(tostring(Step), "%.(%d+)")
		Decimals = Fraction and #Fraction or 0
	end

	local Readout = Text(Row, "", 12, Theme.Fonts.Mono, Theme.White, UDim2.new(1, -12, 0, 9))
	Readout.AnchorPoint = Vector2.new(1, 0)
	Readout.TextXAlignment = Enum.TextXAlignment.Right

	local Bar = New("Frame", {
		Position = UDim2.new(0, 12, 0, Height - 26),
		Size = UDim2.new(1, -24, 0, 18),
		BackgroundTransparency = 1,
	}, Row)

	local Track = New("Frame", {
		Position = UDim2.new(0, 0, 0.5, -1),
		Size = UDim2.new(1, 0, 0, 3),
		BackgroundColor3 = Theme.Off,
		BorderSizePixel = 0,
	}, Bar)

	Corner(Track, 2)

	local Fill = New("Frame", {
		Size = UDim2.fromScale(0, 1),
		BackgroundColor3 = Theme.White,
		BorderSizePixel = 0,
	}, Track)

	Corner(Fill, 2)
	Stroke(Fill, Theme.White, 0.75, 2)

	local Knob = New("Frame", {
		Position = UDim2.new(0, -6, 0.5, -6),
		Size = UDim2.fromOffset(12, 12),
		BackgroundColor3 = Theme.White,
	}, Track)

	Corner(Knob, 6)
	Stroke(Knob, Theme.Black, 0, 2)

	Slider.Set = function(Value)
		local Snapped = Min + math.floor((Value - Min) / Step + 0.5) * Step
		local Clamped = math.clamp(Snapped, Min, Max)
		local Alpha = (Clamped - Min) / (Max - Min)

		Readout.Text = string.format("%." .. Decimals .. "f", Clamped) .. (Config.Suffix or "")
		Tween(Fill, 0.1, { Size = UDim2.fromScale(Alpha, 1) })
		Tween(Knob, 0.1, { Position = UDim2.new(Alpha, -6, 0.5, -6) })

		if Clamped == Slider.Value then return end

		Slider.Value = Clamped

		if Config.Callback then
			task.spawn(Config.Callback, Clamped)
		end
	end

	Bar.InputBegan:Connect(function(Input)
		if not IsPress(Input) then return end

		local function Move(Position)
			local Width = Track.AbsoluteSize.X
			if Width <= 0 then return end

			Slider.Set(Min + (Max - Min) * math.clamp((Position.X - Track.AbsolutePosition.X) / Width, 0, 1))
		end

		Move(Input.Position)
		Window.BeginDrag(Move)
	end)

	Slider.Set(Config.Default or Min)

	return Register(Section, Config, Slider)
end

------------------------------------------------------------------ dropdown

function Controls.AddDropdown(Section, Config)
	local Values = Config.Values or {}
	local Multi = Config.Multi == true
	local TitleHeight = HasDesc(Config) and 46 or 30
	local Base = TitleHeight + 32 + 10
	local Row = MakeRow(Section, Config.Name, Config.Desc, Base, 12)
	local Dropdown = { Value = nil, Row = Row, Open = false, Multi = Multi, Picked = {}, Options = {} }

	Row.ClipsDescendants = true

	local Box = New("TextButton", {
		Position = UDim2.fromOffset(12, TitleHeight),
		Size = UDim2.new(1, -24, 0, 32),
		BackgroundColor3 = Theme.GraphiteHigh,
		AutoButtonColor = false,
		Text = "",
	}, Row)

	Corner(Box, 9)
	local BoxStroke = Stroke(Box, Theme.White, 0.9, 1)

	local Label = Text(Box, "", 12, Theme.Fonts.Medium, Theme.White, UDim2.fromOffset(12, 0))
	Label.AutomaticSize = Enum.AutomaticSize.None
	Label.Size = UDim2.new(1, -40, 1, 0)
	Label.TextTruncate = Enum.TextTruncate.AtEnd

	local Arrow = Chevron(Box, UDim2.new(1, -20, 0.5, 0), Theme.Silver)

	local Listing = New("ScrollingFrame", {
		Position = UDim2.fromOffset(12, TitleHeight + 38),
		Size = UDim2.new(1, -24, 0, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 2,
		ScrollBarImageColor3 = Theme.Silver,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
	}, Row)

	List(Listing, 2)

	local function VisibleHeight()
		return math.min(#Values, 6) * 30
	end

	local function Choice()
		if Multi then
			if #Dropdown.Value == 0 then return "None" end
			return table.concat(Dropdown.Value, ", ")
		end

		return Dropdown.Value ~= nil and tostring(Dropdown.Value) or "None"
	end

	local function Repaint()
		Label.Text = Choice()

		for Name, Option in pairs(Dropdown.Options) do
			local On
			if Multi then On = Dropdown.Picked[Name] == true else On = Dropdown.Value == Name end

			Tween(Option, 0.18, {
				BackgroundTransparency = On and 0.88 or 1,
				TextColor3 = On and Theme.White or Theme.Silver,
			})
		end
	end

	local function Collapse(Open)
		Dropdown.Open = Open

		Tween(Row, 0.3, { Size = UDim2.new(1, 0, 0, Open and (Base + VisibleHeight() + 6) or Base) })
		Tween(Arrow, 0.25, { Rotation = Open and 180 or 0 })
		Tween(BoxStroke, 0.25, { Transparency = Open and 0.55 or 0.9 })
		Listing.Size = UDim2.new(1, -24, 0, VisibleHeight())
	end

	Dropdown.Set = function(Value)
		if Multi then
			Dropdown.Picked = {}

			for Key, Entry in pairs(Value or {}) do
				if type(Key) == "number" then
					Dropdown.Picked[Entry] = true -- array form: { "A", "B" }
				elseif Entry == true then
					Dropdown.Picked[Key] = true -- map form: { A = true }
				end
			end

			Dropdown.Value = {}

			for _, Name in ipairs(Values) do
				if Dropdown.Picked[Name] then
					table.insert(Dropdown.Value, Name)
				end
			end
		else
			Dropdown.Value = Value
		end

		Repaint()

		if Config.Callback then
			task.spawn(Config.Callback, Dropdown.Value)
		end
	end

	local function Pick(Name)
		if Multi then
			local Next = {}

			for _, Existing in ipairs(Dropdown.Value) do
				if Existing ~= Name then table.insert(Next, Existing) end
			end

			if not Dropdown.Picked[Name] then table.insert(Next, Name) end

			Dropdown.Set(Next)
		else
			Dropdown.Set(Name)
			Collapse(false)
		end
	end

	local function Build()
		for _, Option in pairs(Dropdown.Options) do
			Option:Destroy()
		end

		Dropdown.Options = {}

		for Order, Name in ipairs(Values) do
			local Option = New("TextButton", {
				Size = UDim2.new(1, 0, 0, 28),
				BackgroundColor3 = Theme.White,
				BackgroundTransparency = 1,
				AutoButtonColor = false,
				FontFace = Theme.Fonts.Medium,
				Text = Name,
				TextSize = 12,
				TextColor3 = Theme.Silver,
				TextXAlignment = Enum.TextXAlignment.Left,
				LayoutOrder = Order,
			}, Listing)

			Corner(Option, 8)
			Pad(Option, 12, 0, 8, 0)

			Option.MouseButton1Click:Connect(function()
				Pick(Name)
			end)

			Dropdown.Options[Name] = Option
		end
	end

	Dropdown.SetValues = function(NewValues)
		Values = NewValues or {}
		Build()

		if Multi then
			local Kept = {}

			for _, Name in ipairs(Values) do
				if Dropdown.Picked[Name] then table.insert(Kept, Name) end
			end

			Dropdown.Picked = {}
			for _, Name in ipairs(Kept) do Dropdown.Picked[Name] = true end
			Dropdown.Value = Kept
		elseif Dropdown.Value ~= nil and not table.find(Values, Dropdown.Value) then
			Dropdown.Value = nil
		end

		Repaint()

		if Dropdown.Open then Collapse(true) end
	end

	Box.MouseButton1Click:Connect(function()
		Collapse(not Dropdown.Open)
	end)

	Build()

	if Multi then
		Dropdown.Value = {}
		Dropdown.Set(Config.Default or {})
	elseif Config.Default ~= nil then
		Dropdown.Set(Config.Default)
	else
		Repaint()
	end

	return Register(Section, Config, Dropdown)
end

------------------------------------------------------------------ input

function Controls.AddInput(Section, Config)
	local TitleHeight = HasDesc(Config) and 46 or 30
	local Row = MakeRow(Section, Config.Name, Config.Desc, TitleHeight + 32 + 10, 12)
	local Input = { Value = Config.Default or "", Row = Row }

	local Box = New("TextBox", {
		Position = UDim2.fromOffset(12, TitleHeight),
		Size = UDim2.new(1, -24, 0, 32),
		BackgroundColor3 = Theme.GraphiteHigh,
		FontFace = Theme.Fonts.Medium,
		Text = Input.Value,
		PlaceholderText = Config.Placeholder or "Type here",
		PlaceholderColor3 = Theme.Dim,
		TextColor3 = Theme.White,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
		ClipsDescendants = true,
	}, Row)

	Corner(Box, 9)
	Pad(Box, 12, 0, 12, 0)

	local BoxStroke = Stroke(Box, Theme.White, 0.9, 1)

	Input.Set = function(Value)
		Value = tostring(Value)
		Input.Value = Value
		Box.Text = Value

		if Config.Callback then
			task.spawn(Config.Callback, Config.Numeric and tonumber(Value) or Value)
		end
	end

	Box.Focused:Connect(function()
		Tween(BoxStroke, 0.2, { Transparency = 0.5 })
	end)

	Box.FocusLost:Connect(function()
		Tween(BoxStroke, 0.25, { Transparency = 0.9 })

		if Config.Numeric and not tonumber(Box.Text) then
			Box.Text = Input.Value
			return
		end

		Input.Set(Box.Text)
	end)

	return Register(Section, Config, Input)
end

------------------------------------------------------------------ color picker

function Controls.AddColor(Section, Config)
	local Window = Section.Window
	local Header = HasDesc(Config) and 52 or 40
	local PanelHeight = 112
	local Row = MakeRow(Section, Config.Name, Config.Desc, Header, 64)
	local Picker = { Value = Config.Default or Theme.White, Row = Row, Open = false }
	local Hue, Sat, Val = (Config.Default or Theme.White):ToHSV()

	Row.ClipsDescendants = true

	local Swatch = New("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -12, 0, Header / 2),
		Size = UDim2.fromOffset(36, 20),
		BackgroundColor3 = Picker.Value,
		AutoButtonColor = false,
		Text = "",
	}, Row)

	Corner(Swatch, 7)
	Stroke(Swatch, Theme.White, 0.55, 1)

	local Panel = New("Frame", {
		Position = UDim2.fromOffset(12, Header),
		Size = UDim2.new(1, -24, 0, PanelHeight),
		BackgroundTransparency = 1,
	}, Row)

	local SV = New("Frame", {
		Size = UDim2.new(1, 0, 0, 90),
		BackgroundColor3 = Color3.fromHSV(Hue, 1, 1),
		BorderSizePixel = 0,
	}, Panel)

	Corner(SV, 8)

	local WhiteLayer = New("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
	}, SV)

	Corner(WhiteLayer, 8)
	New("UIGradient", {
		Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }),
	}, WhiteLayer)

	local BlackLayer = New("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BorderSizePixel = 0,
	}, SV)

	Corner(BlackLayer, 8)
	New("UIGradient", {
		Rotation = 90,
		Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) }),
	}, BlackLayer)

	local Marker = New("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(12, 12),
		BackgroundTransparency = 1,
	}, SV)

	Corner(Marker, 6)
	Stroke(Marker, Color3.new(1, 1, 1), 0, 2)

	local HueBar = New("Frame", {
		Position = UDim2.fromOffset(0, 98),
		Size = UDim2.new(1, 0, 0, 10),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
	}, Panel)

	Corner(HueBar, 5)
	New("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
			ColorSequenceKeypoint.new(1 / 6, Color3.fromRGB(255, 255, 0)),
			ColorSequenceKeypoint.new(2 / 6, Color3.fromRGB(0, 255, 0)),
			ColorSequenceKeypoint.new(3 / 6, Color3.fromRGB(0, 255, 255)),
			ColorSequenceKeypoint.new(4 / 6, Color3.fromRGB(0, 0, 255)),
			ColorSequenceKeypoint.new(5 / 6, Color3.fromRGB(255, 0, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)),
		}),
	}, HueBar)

	local HueMarker = New("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(6, 14),
		BackgroundColor3 = Color3.new(1, 1, 1),
	}, HueBar)

	Corner(HueMarker, 3)
	Stroke(HueMarker, Theme.Black, 0, 1.5)

	local function Paint()
		Picker.Value = Color3.fromHSV(Hue, Sat, Val)
		Swatch.BackgroundColor3 = Picker.Value
		SV.BackgroundColor3 = Color3.fromHSV(Hue, 1, 1)
		Marker.Position = UDim2.fromScale(Sat, 1 - Val)
		HueMarker.Position = UDim2.fromScale(Hue, 0.5)
	end

	local function Fire()
		if Config.Callback then
			task.spawn(Config.Callback, Picker.Value)
		end
	end

	Picker.Set = function(Color)
		Hue, Sat, Val = Color:ToHSV()
		Paint()
		Fire()
	end

	SV.InputBegan:Connect(function(Input)
		if not IsPress(Input) then return end

		local function Move(Position)
			if SV.AbsoluteSize.X <= 0 or SV.AbsoluteSize.Y <= 0 then return end

			Sat = math.clamp((Position.X - SV.AbsolutePosition.X) / SV.AbsoluteSize.X, 0, 1)
			Val = 1 - math.clamp((Position.Y - SV.AbsolutePosition.Y) / SV.AbsoluteSize.Y, 0, 1)
			Paint()
			Fire()
		end

		Move(Input.Position)
		Window.BeginDrag(Move)
	end)

	HueBar.InputBegan:Connect(function(Input)
		if not IsPress(Input) then return end

		local function Move(Position)
			if HueBar.AbsoluteSize.X <= 0 then return end

			Hue = math.clamp((Position.X - HueBar.AbsolutePosition.X) / HueBar.AbsoluteSize.X, 0, 0.999)
			Paint()
			Fire()
		end

		Move(Input.Position)
		Window.BeginDrag(Move)
	end)

	Swatch.MouseButton1Click:Connect(function()
		Picker.Open = not Picker.Open
		Tween(Row, 0.3, { Size = UDim2.new(1, 0, 0, Picker.Open and Header + PanelHeight + 8 or Header) })
	end)

	Paint()

	return Register(Section, Config, Picker)
end

------------------------------------------------------------------ keybind

function Controls.AddKeybind(Section, Config)
	local Window = Section.Window
	local Row = MakeRow(Section, Config.Name, Config.Desc, HasDesc(Config) and 52 or 40, 96)
	local Keybind = { Value = Config.Default, Row = Row, Callback = Config.Callback }

	local Pill = New("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -12, 0.5, 0),
		Size = UDim2.new(0, 0, 0, 24),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = Theme.GraphiteHigh,
		AutoButtonColor = false,
		FontFace = Theme.Fonts.Mono,
		Text = "",
		TextSize = 11,
		TextColor3 = Theme.White,
	}, Row)

	Corner(Pill, 8)
	Pad(Pill, 12, 0, 12, 0)
	local PillStroke = Stroke(Pill, Theme.White, 0.88, 1)

	local function Show()
		Pill.Text = Keybind.Value and string.upper(Keybind.Value.Name) or "NONE"
	end

	Keybind.Set = function(Key)
		Keybind.Value = Key
		Show()
		Tween(PillStroke, 0.2, { Transparency = 0.88 })
	end

	Keybind.Finish = function(Key)
		Window.Listening = nil
		Keybind.Set(Key ~= Enum.KeyCode.Escape and Key or nil)
	end

	Pill.MouseButton1Click:Connect(function()
		Window.Listening = Keybind
		Pill.Text = "\u{00B7}\u{00B7}\u{00B7}"
		Tween(PillStroke, 0.2, { Transparency = 0.4 })
	end)

	table.insert(Window.Keybinds, Keybind)
	Show()

	return Register(Section, Config, Keybind)
end

------------------------------------------------------------------ label

function Controls.AddLabel(Section, Config)
	if type(Config) == "string" then Config = { Text = Config } end

	Config = Config or {}

	local Label = New("TextLabel", {
		Name = "Label",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		FontFace = Theme.Fonts.Medium,
		Text = Config.Text or "",
		TextSize = 12,
		TextColor3 = Theme.Silver,
		TextWrapped = true,
		RichText = true,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, Section.Content)

	Pad(Label, 12, 6, 12, 6)
	Bump(Section, 34)

	-- the label itself is returned: scripts do `label.Text = "..."`
	return Label
end

------------------------------------------------------------------ cards (sections)

local ControlNames = { "AddToggle", "AddButton", "AddSlider", "AddDropdown", "AddInput", "AddColor", "AddKeybind", "AddLabel" }

local function BuildSection(Tab, Config)
	Config = Config or {}

	local Window = Tab.Window
	local Fonts = Theme.Fonts
	local Lane = Config.Lane

	if not Lane then
		Lane = 1
		local Best = math.huge

		for Index, Weight in ipairs(Theme.Lanes) do
			local Score = Tab.Est[Index] / Weight

			if Score < Best - 0.001 then
				Best = Score
				Lane = Index
			end
		end
	end

	Lane = math.clamp(Lane, 1, #Theme.Lanes)
	Tab.SectionCount = Tab.SectionCount + 1

	local Desc = Config.Desc
	local HeadHeight = (Desc ~= nil and Desc ~= "") and 56 or 46

	local Section = { Window = Window, Tab = Tab, Lane = Lane, Expanded = Config.Open ~= false, Animating = false }

	Tab.Est[Lane] = Tab.Est[Lane] + HeadHeight + 16

	local Card = New("Frame", {
		Name = "Card",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = Theme.Graphite,
		LayoutOrder = Tab.SectionCount,
	}, Tab.LaneFrames[Lane])

	Corner(Card, 18)
	Stroke(Card, Theme.White, 0.92, 1)
	List(Card, 0)

	local Head = New("TextButton", {
		Name = "Head",
		Size = UDim2.new(1, 0, 0, HeadHeight),
		BackgroundColor3 = Theme.White,
		BackgroundTransparency = 1,
		AutoButtonColor = false,
		Text = "",
		LayoutOrder = 1,
	}, Card)

	Corner(Head, 18)

	Head.MouseEnter:Connect(function()
		Tween(Head, 0.15, { BackgroundTransparency = 0.97 })
	end)

	Head.MouseLeave:Connect(function()
		Tween(Head, 0.2, { BackgroundTransparency = 1 })
	end)

	local TitleX = 18
	local HeadIcon = ResolveIcon(Config.Icon)

	if HeadIcon then
		New("ImageLabel", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 18, 0.5, 0),
			Size = UDim2.fromOffset(16, 16),
			BackgroundTransparency = 1,
			Image = HeadIcon,
			ImageColor3 = Theme.Silver,
		}, Head)

		TitleX = 44
	end

	local Title = Text(Head, Config.Name or "Card", 13, Fonts.Bold, Theme.White, UDim2.fromOffset(TitleX, Desc and Desc ~= "" and 11 or 15))
	Limit(Title, 50, 18)

	if Desc ~= nil and Desc ~= "" then
		local DescLabel = Text(Head, Desc, 11, Fonts.Medium, Theme.Silver, UDim2.fromOffset(TitleX, 31))
		Limit(DescLabel, 50, 14)
	end

	-- plus / minus indicator drawn from two bars
	local Mark = New("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -18, 0.5, 0),
		Size = UDim2.fromOffset(12, 12),
		BackgroundTransparency = 1,
	}, Head)

	New("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(12, 2),
		BackgroundColor3 = Theme.Silver,
		BorderSizePixel = 0,
	}, Mark)

	local Vertical = New("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(2, 12),
		BackgroundColor3 = Theme.Silver,
		BackgroundTransparency = Section.Expanded and 1 or 0,
		BorderSizePixel = 0,
	}, Mark)

	local Divider = New("Frame", {
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, 0),
		Size = UDim2.new(1, -36, 0, 1),
		BackgroundColor3 = Theme.White,
		BackgroundTransparency = Section.Expanded and 0.92 or 1,
		BorderSizePixel = 0,
	}, Head)

	local Body = New("Frame", {
		Name = "Body",
		Size = UDim2.new(1, 0, 0, 0),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		LayoutOrder = 2,
	}, Card)

	local Content = New("Frame", {
		Name = "Content",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
	}, Body)

	List(Content, 2)
	Pad(Content, 6, 6, 6, 10)

	Section.Content = Content
	Section.Container = Content -- scripts read the last child of this to find the newest row

	local function Height()
		return Section.Expanded and Content.AbsoluteSize.Y or 0
	end

	Content:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		if Section.Expanded and not Section.Animating then
			Body.Size = UDim2.new(1, 0, 0, Content.AbsoluteSize.Y)
		end
	end)

	Section.Refresh = function()
		if Section.Expanded and not Section.Animating then
			Body.Size = UDim2.new(1, 0, 0, Content.AbsoluteSize.Y)
		end
	end

	table.insert(Tab.Sections, Section)

	Section.SetOpen = function(Open)
		if Section.Expanded == Open then return end

		Section.Expanded = Open
		Section.Animating = true

		Tween(Body, 0.32, { Size = UDim2.new(1, 0, 0, Height()) })
		Tween(Vertical, 0.25, { BackgroundTransparency = Open and 1 or 0 })
		Tween(Divider, 0.25, { BackgroundTransparency = Open and 0.92 or 1 })

		task.delay(0.35, function()
			Section.Animating = false

			if Section.Expanded then
				Body.Size = UDim2.new(1, 0, 0, Content.AbsoluteSize.Y)
			end
		end)
	end

	Head.MouseButton1Click:Connect(function()
		Section.SetOpen(not Section.Expanded)
	end)

	for _, Name in ipairs(ControlNames) do
		Section[Name] = Controls[Name]
	end

	return Section
end

------------------------------------------------------------------ config save / load

local function Pack(Control)
	local Value = Control.Value

	if typeof(Value) == "Color3" then return { Color = Value:ToHex() } end
	if typeof(Value) == "EnumItem" then return { Key = Value.Name } end

	return Value
end

local function Unpack(Value)
	if type(Value) ~= "table" then return Value end
	if Value.Color then return Color3.fromHex(Value.Color) end
	if Value.Key then return Enum.KeyCode[Value.Key] end

	return Value
end

------------------------------------------------------------------ window

local function FormatClock(Seconds)
	Seconds = math.floor(Seconds)
	return string.format("%02d:%02d:%02d", Seconds // 3600, (Seconds % 3600) // 60, Seconds % 60)
end

local function ReadPing()
	local Ok, Value = pcall(function()
		return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
	end)

	if Ok and type(Value) == "number" then
		return math.floor(Value + 0.5)
	end

	return nil
end

ZenUI.CreateWindow = function(Config)
	Config = Config or {}

	local Fonts = Theme.Fonts
	local Size = Config.Size or Theme.Size
	local MainIcon = ResolveIcon(Config.Icon) or Theme.MainIcon
	local Invite = Config.Discord or Theme.Discord
	local Me = Players.LocalPlayer

	local Window = {
		Tabs = {},
		Flags = {},
		Keybinds = {},
		Connections = {},
		Open = true,
		Title = Config.Title or Theme.Title,
		ToggleKey = Config.ToggleKey or Theme.ToggleKey,
		Folder = Config.Folder or Theme.Folder,
		Started = os.clock(),
	}

	local function Hook(Signal, Callback)
		local Connection = Signal:Connect(Callback)
		table.insert(Window.Connections, Connection)
		return Connection
	end

	------------------------------------------------ gui roots

	Window.Gui = New("ScreenGui", {
		Name = "ZenUI",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 9999,
	}, GetHost(Config))

	-- Root only carries the position (zero size, so Position is the window centre);
	-- Stage carries the size and the fit-to-screen scale
	Window.Root = New("Frame", {
		Name = "Root",
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.new(),
		BackgroundTransparency = 1,
	}, Window.Gui)

	local Stage = New("Frame", {
		Name = "Stage",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(),
		Size = UDim2.fromOffset(Size.X, Size.Y),
		BackgroundTransparency = 1,
	}, Window.Root)

	local Fit = New("UIScale", {}, Stage)

	local function Rescale()
		local Camera = workspace.CurrentCamera
		if not Camera then return end

		local View = Camera.ViewportSize
		Fit.Scale = math.clamp(math.min((View.X - 24) / Size.X, (View.Y - 24) / Size.Y), 0.45, 1)
	end

	Rescale()

	if workspace.CurrentCamera then
		Hook(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), Rescale)
	end

	local Halo = New("Frame", {
		Name = "Halo",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
	}, Stage)

	Corner(Halo, 24)
	Stroke(Halo, Theme.White, 0.94, 7)

	Window.Main = New("CanvasGroup", {
		Name = "Main",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Theme.Black,
		BorderSizePixel = 0,
	}, Stage)

	local Main = Window.Main
	Corner(Main, 24)

	local Rim = Stroke(Main, Theme.White, 0.55, 1.2)
	New("UIGradient", {
		Rotation = 90,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(0.35, 0.6),
			NumberSequenceKeypoint.new(1, 0.92),
		}),
	}, Rim)

	-- faint diagonal sheen across the black
	local Sheen = New("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Theme.White,
		BorderSizePixel = 0,
	}, Main)

	New("UIGradient", {
		Rotation = 115,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.955),
			NumberSequenceKeypoint.new(0.4, 1),
			NumberSequenceKeypoint.new(1, 1),
		}),
	}, Sheen)

	------------------------------------------------ shared drag + key dispatch

	Window.BeginDrag = function(Move)
		Window.ActiveDrag = Move
	end

	Hook(UserInputService.InputChanged, function(Input)
		if Window.ActiveDrag and IsMove(Input) then
			Window.ActiveDrag(Input.Position)
		end
	end)

	Hook(UserInputService.InputEnded, function(Input)
		if IsPress(Input) then
			Window.ActiveDrag = nil
		end
	end)

	Hook(UserInputService.InputBegan, function(Input, Processed)
		if Input.UserInputType ~= Enum.UserInputType.Keyboard then return end

		local Listening = Window.Listening

		if Listening then
			Listening.Finish(Input.KeyCode)
			return
		end

		if Processed then return end

		if Input.KeyCode == Window.ToggleKey then
			Window.SetOpen(not Window.Open)
			return
		end

		for _, Keybind in ipairs(Window.Keybinds) do
			if Keybind.Value and Keybind.Value == Input.KeyCode and Keybind.Callback then
				task.spawn(Keybind.Callback)
			end
		end
	end)

	------------------------------------------------ header

	local Header = New("Frame", {
		Name = "Header",
		Position = UDim2.fromOffset(16, 16),
		Size = UDim2.new(1, -32, 0, 112),
		BackgroundColor3 = Theme.White,
	}, Main)

	Corner(Header, 20)
	Stroke(Header, Theme.White, 0.9, 1)
	New("UIGradient", {
		Rotation = 18,
		Color = ColorSequence.new(Color3.fromRGB(28, 28, 31), Color3.fromRGB(13, 13, 15)),
	}, Header)

	-- drag the window by the header
	Header.InputBegan:Connect(function(Input)
		if not IsPress(Input) then return end

		local StartMouse = Vector2.new(Input.Position.X, Input.Position.Y)
		local StartCenter = Window.Root.AbsolutePosition

		Window.BeginDrag(function(Position)
			local Delta = Vector2.new(Position.X, Position.Y) - StartMouse
			Window.Root.Position = UDim2.fromOffset(StartCenter.X + Delta.X, StartCenter.Y + Delta.Y)
		end)
	end)

	local Tile = New("Frame", {
		Position = UDim2.fromOffset(22, 24),
		Size = UDim2.fromOffset(64, 64),
		BackgroundColor3 = Color3.fromRGB(9, 9, 11),
	}, Header)

	Corner(Tile, 18)
	Stroke(Tile, Theme.White, 0.7, 1)

	New("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(42, 42),
		BackgroundTransparency = 1,
		Image = MainIcon,
	}, Tile)

	local Wordmark = Text(Header, Spaced(string.upper(Config.Title or Theme.Title)), 24, Fonts.Display, Theme.White, UDim2.fromOffset(106, 18))
	Wordmark.Name = "Wordmark"

	local SubText = (Config.Subtitle or Config.SubTitle or Theme.Subtitle) .. "  \u{00B7}  " .. (Config.Version or Theme.Version)
	Text(Header, SubText, 11, Fonts.Medium, Theme.Silver, UDim2.fromOffset(108, 50))

	local Chips = New("Frame", {
		Position = UDim2.fromOffset(106, 76),
		Size = UDim2.new(0, 0, 0, 24),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
	}, Header)

	New("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		Padding = UDim.new(0, 8),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, Chips)

	local function Chip(Content, Order, Clickable)
		local Chip = New(Clickable and "TextButton" or "TextLabel", {
			Size = UDim2.new(0, 0, 0, 24),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundColor3 = Theme.White,
			BackgroundTransparency = 0.94,
			FontFace = Fonts.Mono,
			Text = Content,
			TextSize = 10,
			TextColor3 = Theme.Silver,
			LayoutOrder = Order,
		}, Chips)

		if Clickable then Chip.AutoButtonColor = false end

		Corner(Chip, 12)
		Stroke(Chip, Theme.White, 0.9, 1)
		Pad(Chip, 11, 0, 11, 0)

		return Chip
	end

	local FpsChip = Chip("FPS --", 1)
	local PingChip = Chip("PING --", 2)
	local UpChip = Chip("UP 00:00:00", 3)
	local DiscordChip = Chip("DISCORD", 4, true)

	DiscordChip.TextColor3 = Theme.White

	DiscordChip.MouseEnter:Connect(function()
		Tween(DiscordChip, 0.18, { BackgroundTransparency = 0, TextColor3 = Theme.OnAccent })
	end)

	DiscordChip.MouseLeave:Connect(function()
		Tween(DiscordChip, 0.22, { BackgroundTransparency = 0.94, TextColor3 = Theme.White })
	end)

	DiscordChip.MouseButton1Click:Connect(function()
		local Copy = setclipboard or toclipboard

		if type(Copy) == "function" and pcall(Copy, Invite) then
			Window.Notify({ Title = "Discord", Content = "Invite link copied to your clipboard." })
		else
			Window.Notify({ Title = "Discord", Content = Invite, Time = 8 })
		end
	end)

	-- profile + status (right side)
	local Profile = Config.Profile or {}
	local ProfileBlock = New("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -22, 0.5, 12),
		Size = UDim2.fromOffset(260, 58),
		BackgroundTransparency = 1,
	}, Header)

	local Avatar = New("ImageLabel", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		Size = UDim2.fromOffset(56, 56),
		BackgroundColor3 = Theme.GraphiteHigh,
		Image = Profile.Image or "",
	}, ProfileBlock)

	Corner(Avatar, 28)
	Stroke(Avatar, Theme.White, 0.45, 2)

	if not Profile.Image and Me then
		task.spawn(function()
			local Ok, Image = pcall(Players.GetUserThumbnailAsync, Players, Me.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)

			if Ok and Avatar.Parent then
				Avatar.Image = Image
			end
		end)
	end

	local NameLabel = Text(ProfileBlock, Profile.Name or (Me and Me.DisplayName) or "Guest", 14, Fonts.Bold, Theme.White, UDim2.new(1, -70, 0, 2))
	NameLabel.AnchorPoint = Vector2.new(1, 0)
	NameLabel.TextXAlignment = Enum.TextXAlignment.Right

	local HandleLabel = Text(ProfileBlock, "@" .. (Profile.Handle or (Me and Me.Name) or "guest"), 11, Fonts.Medium, Theme.Silver, UDim2.new(1, -70, 0, 21))
	HandleLabel.AnchorPoint = Vector2.new(1, 0)
	HandleLabel.TextXAlignment = Enum.TextXAlignment.Right

	local StatusChip = New("Frame", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -70, 0, 38),
		Size = UDim2.new(0, 0, 0, 20),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = Theme.White,
		BackgroundTransparency = 0.94,
	}, ProfileBlock)

	Corner(StatusChip, 10)
	Stroke(StatusChip, Theme.White, 0.9, 1)
	Pad(StatusChip, 9, 0, 10, 0)

	New("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		Padding = UDim.new(0, 6),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, StatusChip)

	local Dot = New("Frame", {
		Size = UDim2.fromOffset(6, 6),
		BackgroundColor3 = Theme.Online,
		LayoutOrder = 1,
	}, StatusChip)

	Corner(Dot, 3)

	TweenService:Create(Dot, TweenInfo.new(1.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { BackgroundTransparency = 0.7 }):Play()

	local StatusLabel = New("TextLabel", {
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		FontFace = Fonts.Mono,
		Text = string.upper(Config.Status or "Online"),
		TextSize = 10,
		TextColor3 = Theme.White,
		LayoutOrder = 2,
	}, StatusChip)

	Window.SetStatus = function(Content, Color)
		StatusLabel.Text = string.upper(Content)

		if Color then
			Dot.BackgroundColor3 = Color
		end
	end

	-- window buttons (top right of the header)
	local function GlyphButton(OffsetX)
		local Button = New("TextButton", {
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, OffsetX, 0, 14),
			Size = UDim2.fromOffset(24, 24),
			BackgroundColor3 = Theme.White,
			BackgroundTransparency = 0.94,
			AutoButtonColor = false,
			Text = "",
		}, Header)

		Corner(Button, 12)

		Button.MouseEnter:Connect(function()
			Tween(Button, 0.15, { BackgroundTransparency = 0.82 })
		end)

		Button.MouseLeave:Connect(function()
			Tween(Button, 0.2, { BackgroundTransparency = 0.94 })
		end)

		return Button
	end

	local function Bar(Parent, Rotation, Length)
		return New("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(Length, 1.6),
			Rotation = Rotation,
			BackgroundColor3 = Theme.White,
			BorderSizePixel = 0,
		}, Parent)
	end

	local HideButton = GlyphButton(-48)
	Bar(HideButton, 0, 10)

	local CloseButton = GlyphButton(-16)
	Bar(CloseButton, 45, 11)
	Bar(CloseButton, -45, 11)

	HideButton.MouseButton1Click:Connect(function()
		Window.SetOpen(false)
	end)

	CloseButton.MouseButton1Click:Connect(function()
		Window.Dialog({
			Title = "Close " .. Window.Title .. "?",
			Content = "The interface will be removed. Re-execute the script to bring it back.",
			Buttons = {
				{ Name = "Cancel" },
				{ Name = "Close", Primary = true, Callback = function() Window.Destroy() end },
			},
		})
	end)

	-- live stats
	local Elapsed, Smoothed = 0, 60

	Hook(RunService.Heartbeat, function(Delta)
		if Delta > 0 then
			Smoothed = Smoothed + (1 / Delta - Smoothed) * 0.1
		end

		Elapsed = Elapsed + Delta

		if Elapsed < 0.5 then return end

		Elapsed = 0

		FpsChip.Text = "FPS " .. math.floor(Smoothed + 0.5)

		local Ping = ReadPing()
		PingChip.Text = Ping and ("PING " .. Ping .. "MS") or "PING --"

		UpChip.Text = "UP " .. FormatClock(os.clock() - Window.Started)
	end)

	------------------------------------------------ pages + floating dock

	Window.Pages = New("Frame", {
		Name = "Pages",
		Position = UDim2.fromOffset(16, 140),
		Size = UDim2.new(1, -32, 1, -148),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
	}, Main)

	Window.Dock = New("Frame", {
		Name = "Dock",
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -20),
		Size = UDim2.new(0, 0, 0, 54),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = Color3.fromRGB(10, 10, 12),
		BackgroundTransparency = 0.04,
		ZIndex = 5,
	}, Main)

	Corner(Window.Dock, 27)
	Stroke(Window.Dock, Theme.White, 0.82, 1)
	Pad(Window.Dock, 8, 0, 8, 0)

	New("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		Padding = UDim.new(0, 4),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, Window.Dock)

	------------------------------------------------ tabs

	local function ShowView(Tab, View)
		if Tab.CurrentView == View then return end

		local Previous = Tab.CurrentView
		Tab.CurrentView = View

		if Previous then
			Previous.Scroll.Visible = false

			if Previous.Pill then Previous.PaintPill(false) end
		end

		View.Scroll.Visible = true

		if View.Pill then View.PaintPill(true) end

		View.Lanes.Position = UDim2.fromOffset(0, 14)
		Tween(View.Lanes, 0.45, { Position = UDim2.new() })

		task.delay(0.05, function()
			for _, Section in ipairs(View.Sections) do
				Section.Refresh()
			end
		end)
	end

	local function Select(Tab)
		if Window.Current == Tab then return end

		local Previous = Window.Current
		Window.Current = Tab

		if Previous then
			Previous.Page.Visible = false
			Previous.Paint(false)
		end

		Tab.Page.Visible = true
		Tab.Paint(true)

		local View = Tab.CurrentView

		if View then
			View.Lanes.Position = UDim2.fromOffset(0, 14)
			Tween(View.Lanes, 0.45, { Position = UDim2.new() })
		end

		-- bodies are measured from layout; re-measure once the page is actually visible
		task.delay(0.05, function()
			for _, Each in ipairs(Tab.Views) do
				for _, Section in ipairs(Each.Sections) do
					Section.Refresh()
				end
			end
		end)
	end

	Window.Select = function(Tab)
		Select(Tab)
	end

	-- one floating tooltip names a dock tab on hover (inactive tabs show only their icon)
	local Tip = New("TextLabel", {
		Name = "Tip",
		AnchorPoint = Vector2.new(0.5, 1),
		Size = UDim2.new(0, 0, 0, 26),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = Color3.fromRGB(10, 10, 12),
		FontFace = Fonts.Bold,
		Text = "",
		TextSize = 11,
		TextColor3 = Theme.White,
		Visible = false,
		ZIndex = 20,
	}, Main)

	Corner(Tip, 13)
	Stroke(Tip, Theme.White, 0.8, 1)
	Pad(Tip, 12, 0, 12, 0)

	local function ShowTip(Item, Content)
		local Scale = math.max(Fit.Scale, 0.01)
		local Offset = (Item.AbsolutePosition - Main.AbsolutePosition + Vector2.new(Item.AbsoluteSize.X / 2, 0)) / Scale

		Tip.Text = Content
		Tip.Position = UDim2.fromOffset(Offset.X, Offset.Y - 8)
		Tip.Visible = true
	end

	local function BuildDockItem(Tab, Config)
		local Item = New("TextButton", {
			Name = Tab.Name,
			Size = UDim2.new(0, 0, 0, 40),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundColor3 = Theme.White,
			BackgroundTransparency = 1,
			AutoButtonColor = false,
			Text = "",
			LayoutOrder = Tab.Index,
		}, Window.Dock)

		Corner(Item, 20)
		Pad(Item, 11, 0, 11, 0)

		New("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
		}, Item)

		local IconHolder = New("Frame", {
			Size = UDim2.fromOffset(18, 18),
			BackgroundTransparency = 1,
			LayoutOrder = 1,
		}, Item)

		local Image = ResolveIcon(Config.Icon)
		local Glyph

		if Image then
			Glyph = New("ImageLabel", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Image = Image,
				ImageColor3 = Theme.Silver,
			}, IconHolder)
		else
			Glyph = New("TextLabel", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				FontFace = Fonts.Bold,
				Text = string.upper(string.sub(Tab.Name, 1, 1)),
				TextSize = 14,
				TextColor3 = Theme.Silver,
			}, IconHolder)
		end

		local Reveal = New("Frame", {
			Size = UDim2.new(0, 0, 1, 0),
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			LayoutOrder = 2,
		}, Item)

		local Label = New("TextLabel", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 8, 0.5, 0),
			Size = UDim2.new(0, 0, 0, 16),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			FontFace = Fonts.Bold,
			Text = Tab.Name,
			TextSize = 12,
			TextColor3 = Theme.OnAccent,
		}, Reveal)

		local function GlyphColor(Color)
			if Glyph:IsA("ImageLabel") then
				Tween(Glyph, 0.2, { ImageColor3 = Color })
			else
				Tween(Glyph, 0.2, { TextColor3 = Color })
			end
		end

		Tab.Paint = function(Active)
			Tween(Item, 0.28, { BackgroundTransparency = Active and 0 or 1 })
			GlyphColor(Active and Theme.OnAccent or Theme.Silver)
			Tween(Reveal, 0.32, { Size = UDim2.new(0, Active and (Label.TextBounds.X + 8) or 0, 1, 0) })

			if Active then Tip.Visible = false end
		end

		Label:GetPropertyChangedSignal("TextBounds"):Connect(function()
			if Window.Current == Tab then
				Reveal.Size = UDim2.new(0, Label.TextBounds.X + 8, 1, 0)
			end
		end)

		Item.MouseEnter:Connect(function()
			if Window.Current ~= Tab then
				GlyphColor(Theme.White)
				ShowTip(Item, Tab.Name)
			end
		end)

		Item.MouseLeave:Connect(function()
			Tip.Visible = false

			if Window.Current ~= Tab then GlyphColor(Theme.Silver) end
		end)

		Item.MouseButton1Click:Connect(function()
			Select(Tab)
		end)

		return Item
	end

	-- a view is one scrolling page of lanes; a tab has one direct view plus one per sub-tab
	local function MakeView(Tab, Name, Order)
		local View = {
			Window = Window,
			Tab = Tab,
			Name = Name,
			Desc = "",
			Order = Order,
			Est = {},
			LaneFrames = {},
			Sections = {},
			SectionCount = 0,
		}

		for Index = 1, #Theme.Lanes do
			View.Est[Index] = 0
		end

		View.Scroll = New("ScrollingFrame", {
			Name = Name,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 2,
			ScrollBarImageColor3 = Theme.Silver,
			ScrollBarImageTransparency = 0.5,
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			Visible = false,
		}, Tab.Page)

		Pad(View.Scroll, 0, 2, 8, 104)

		View.Lanes = New("Frame", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
		}, View.Scroll)

		New("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, 12),
			SortOrder = Enum.SortOrder.LayoutOrder,
			VerticalAlignment = Enum.VerticalAlignment.Top,
		}, View.Lanes)

		local Gaps = (#Theme.Lanes - 1) * 12

		for Index, Weight in ipairs(Theme.Lanes) do
			local Lane = New("Frame", {
				Name = "Lane" .. Index,
				Size = UDim2.new(Weight, -Gaps * Weight, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				LayoutOrder = Index,
			}, View.Lanes)

			List(Lane, 12)
			View.LaneFrames[Index] = Lane
		end

		return View
	end

	-- gives a tab or sub-tab AddSection plus the Add* controls (those go into one auto-created card)
	local function Attach(Holder, View, OnSection)
		Holder.AddSection = function(Owner, Config)
			local Section = BuildSection(View, Config)
			OnSection()
			return Section
		end

		local function Ensure()
			if not Holder.Default then
				Holder.Default = BuildSection(View, { Name = Holder.Name, Desc = Holder.Desc })
				Holder.Container = Holder.Default.Content
				OnSection()
			end

			return Holder.Default
		end

		for _, Name in ipairs(ControlNames) do
			Holder[Name] = function(Owner, Config)
				return Controls[Name](Ensure(), Config)
			end
		end
	end

	Window.AddTab = function(self, TabConfig)
		TabConfig = TabConfig or {}

		local Tab = {
			Window = Window,
			Name = TabConfig.Name or ("Tab " .. (#Window.Tabs + 1)),
			Desc = TabConfig.Desc or "",
			Index = #Window.Tabs + 1,
			Views = {},
			SubTabs = {},
		}

		Tab.Page = New("Frame", {
			Name = Tab.Name,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Visible = false,
		}, Window.Pages)

		Tab.Direct = MakeView(Tab, "General", 0)
		table.insert(Tab.Views, Tab.Direct)

		Tab.PillBar = New("Frame", {
			Position = UDim2.fromOffset(2, 0),
			Size = UDim2.new(0, 0, 0, 34),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundColor3 = Color3.fromRGB(14, 14, 16),
			Visible = false,
		}, Tab.Page)

		Corner(Tab.PillBar, 17)
		Stroke(Tab.PillBar, Theme.White, 0.88, 1)
		Pad(Tab.PillBar, 3, 0, 3, 0)

		New("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 2),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}, Tab.PillBar)

		local function Qualifies(View)
			return View ~= Tab.Direct or View.SectionCount > 0
		end

		local function BuildPill(View)
			local Pill = New("TextButton", {
				Size = UDim2.new(0, 0, 0, 28),
				AutomaticSize = Enum.AutomaticSize.X,
				BackgroundColor3 = Theme.White,
				BackgroundTransparency = 1,
				AutoButtonColor = false,
				FontFace = Fonts.Bold,
				Text = View.Name,
				TextSize = 12,
				TextColor3 = Theme.Silver,
				LayoutOrder = View.Order,
			}, Tab.PillBar)

			Corner(Pill, 14)
			Pad(Pill, 14, 0, 14, 0)

			View.Pill = Pill

			View.PaintPill = function(Active)
				Tween(Pill, 0.25, {
					BackgroundTransparency = Active and 0 or 1,
					TextColor3 = Active and Theme.OnAccent or Theme.Silver,
				})
			end

			Pill.MouseButton1Click:Connect(function()
				ShowView(Tab, View)
			end)

			View.PaintPill(Tab.CurrentView == View)
		end

		Tab.RefreshViews = function()
			local HasSubs = #Tab.SubTabs > 0
			local Offset = HasSubs and 44 or 0

			for _, View in ipairs(Tab.Views) do
				if HasSubs and Qualifies(View) and not View.Pill then
					BuildPill(View)
				end

				View.Scroll.Position = UDim2.fromOffset(0, Offset)
				View.Scroll.Size = UDim2.new(1, 0, 1, -Offset)
			end

			Tab.PillBar.Visible = HasSubs

			if not Tab.CurrentView or not Qualifies(Tab.CurrentView) then
				for _, View in ipairs(Tab.Views) do
					if Qualifies(View) then
						ShowView(Tab, View)
						break
					end
				end
			end
		end

		Tab.AddSubTab = function(Owner, SubName)
			if type(SubName) == "table" then SubName = SubName.Name end

			local View = MakeView(Tab, tostring(SubName or "Page"), #Tab.SubTabs + 1)

			table.insert(Tab.SubTabs, View)
			table.insert(Tab.Views, View)

			Attach(View, View, Tab.RefreshViews)
			Tab.RefreshViews()

			return View
		end

		Attach(Tab, Tab.Direct, Tab.RefreshViews)

		table.insert(Window.Tabs, Tab)
		BuildDockItem(Tab, TabConfig)

		if not Window.Current then
			Select(Tab)
		end

		return Tab
	end

	-- the YinHub library had a second constructor for tabs that skip auto-translation
	Window.AddRawTab = Window.AddTab

	------------------------------------------------ toasts

	Window.Toasts = New("Frame", {
		Name = "Toasts",
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -20, 1, -20),
		Size = UDim2.fromOffset(310, 600),
		BackgroundTransparency = 1,
		ZIndex = 5,
	}, Window.Gui)

	New("UIListLayout", {
		Padding = UDim.new(0, 8),
		VerticalAlignment = Enum.VerticalAlignment.Bottom,
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, Window.Toasts)

	Window.Notify = function(Info)
		Info = Info or {}

		local Slot = New("Frame", {
			Size = UDim2.new(1, 0, 0, 74),
			BackgroundTransparency = 1,
		}, Window.Toasts)

		local Card = New("TextButton", {
			Size = UDim2.fromScale(1, 1),
			Position = UDim2.fromScale(1.2, 0),
			BackgroundColor3 = Theme.Graphite,
			AutoButtonColor = false,
			Text = "",
		}, Slot)

		Corner(Card, 16)
		Stroke(Card, Theme.White, 0.82, 1)

		local Accent = New("Frame", {
			Position = UDim2.fromOffset(14, 20),
			Size = UDim2.fromOffset(3, 34),
			BackgroundColor3 = Theme.White,
			BorderSizePixel = 0,
		}, Card)

		Corner(Accent, 2)

		Text(Card, string.upper(Info.Title or Window.Title), 12, Fonts.Bold, Theme.White, UDim2.fromOffset(30, 12))

		local Content = Text(Card, Info.Content or "", 12, Fonts.Medium, Theme.Silver, UDim2.fromOffset(30, 32))
		Content.AutomaticSize = Enum.AutomaticSize.None
		Content.Size = UDim2.new(1, -46, 0, 32)
		Content.TextWrapped = true
		Content.TextYAlignment = Enum.TextYAlignment.Top
		Content.TextTruncate = Enum.TextTruncate.AtEnd

		local Gone = false

		local function Dismiss()
			if Gone then return end
			Gone = true

			Tween(Card, 0.45, { Position = UDim2.fromScale(1.2, 0) })
			task.delay(0.5, function()
				Slot:Destroy()
			end)
		end

		Card.MouseButton1Click:Connect(Dismiss)
		Tween(Card, 0.5, { Position = UDim2.new() }, Enum.EasingStyle.Exponential)
		task.delay(Info.Time or 4, Dismiss)
	end

	------------------------------------------------ dialog

	Window.Dialog = function(Info)
		Info = Info or {}

		local Overlay = New("TextButton", {
			Name = "Dialog",
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Theme.Black,
			BackgroundTransparency = 1,
			AutoButtonColor = false,
			Text = "",
			ZIndex = 30,
		}, Main)

		local Card = New("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 16),
			Size = UDim2.new(0, 360, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = Theme.Graphite,
		}, Overlay)

		Corner(Card, 20)
		Stroke(Card, Theme.White, 0.8, 1)
		Pad(Card, 22, 22, 22, 20)
		List(Card, 8)

		local Heading = Text(Card, Info.Title or "Notice", 16, Fonts.Bold, Theme.White)
		Heading.LayoutOrder = 1

		local Body = Text(Card, Info.Content or "", 12, Fonts.Medium, Theme.Silver)
		Body.AutomaticSize = Enum.AutomaticSize.Y
		Body.Size = UDim2.new(1, 0, 0, 0)
		Body.TextWrapped = true
		Body.LayoutOrder = 2

		local Buttons = Info.Buttons or { { Name = "OK", Primary = true } }
		local Count = #Buttons

		local ButtonRow = New("Frame", {
			Size = UDim2.new(1, 0, 0, 40),
			BackgroundTransparency = 1,
			LayoutOrder = 3,
		}, Card)

		New("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, 8),
			SortOrder = Enum.SortOrder.LayoutOrder,
			VerticalAlignment = Enum.VerticalAlignment.Bottom,
		}, ButtonRow)

		local function Close()
			Tween(Overlay, 0.25, { BackgroundTransparency = 1 })
			Tween(Card, 0.25, { Position = UDim2.new(0.5, 0, 0.5, 16) })
			task.delay(0.3, function()
				Overlay:Destroy()
			end)
		end

		for Order, Button in ipairs(Buttons) do
			local Primary = Button.Primary == true

			local Control = New("TextButton", {
				Size = UDim2.new(1 / Count, -8 * (Count - 1) / Count, 0, 36),
				BackgroundColor3 = Theme.White,
				BackgroundTransparency = Primary and 0 or 0.93,
				AutoButtonColor = false,
				FontFace = Fonts.Bold,
				Text = Button.Name or "OK",
				TextSize = 12,
				TextColor3 = Primary and Theme.OnAccent or Theme.White,
				LayoutOrder = Order,
			}, ButtonRow)

			Corner(Control, 12)

			if not Primary then
				Stroke(Control, Theme.White, 0.85, 1)
			end

			Control.MouseButton1Click:Connect(function()
				Close()

				if Button.Callback then
					task.spawn(Button.Callback)
				end
			end)
		end

		Tween(Overlay, 0.3, { BackgroundTransparency = 0.4 })
		Tween(Card, 0.4, { Position = UDim2.fromScale(0.5, 0.5) })

		return { Close = Close }
	end

	------------------------------------------------ open / close + launcher

	local Launcher = New("TextButton", {
		Name = "Launcher",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 16),
		Size = UDim2.fromOffset(46, 46),
		BackgroundColor3 = Theme.Graphite,
		AutoButtonColor = false,
		Text = "",
		Visible = false,
	}, Window.Gui)

	Corner(Launcher, 23)
	Stroke(Launcher, Theme.White, 0.6, 1.2)

	New("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(28, 28),
		BackgroundTransparency = 1,
		Image = MainIcon,
	}, Launcher)

	Launcher.MouseButton1Click:Connect(function()
		Window.SetOpen(true)
	end)

	Window.SetOpen = function(Open)
		Window.Open = Open

		if Open then
			Launcher.Visible = false
			Window.Root.Visible = true
			Main.GroupTransparency = 1
			Stage.Position = UDim2.fromOffset(0, 16)

			Tween(Main, 0.35, { GroupTransparency = 0 })
			Tween(Stage, 0.5, { Position = UDim2.new() }, Enum.EasingStyle.Exponential)
		else
			Tween(Main, 0.25, { GroupTransparency = 1 })
			Tween(Stage, 0.3, { Position = UDim2.fromOffset(0, 16) })

			task.delay(0.3, function()
				if not Window.Open then
					Window.Root.Visible = false
					Launcher.Visible = true
				end
			end)
		end
	end

	Window.SetOpen(true)

	------------------------------------------------ config + lifecycle

	Window.Save = function(Name)
		if type(writefile) ~= "function" then return false end

		local Out = {}

		for Flag, Control in pairs(Window.Flags) do
			if not Control.NoSave then
				Out[Flag] = Pack(Control)
			end
		end

		if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder(Window.Folder) then
			makefolder(Window.Folder)
		end

		local Ok = pcall(writefile, Window.Folder .. "/" .. Name .. ".json", HttpService:JSONEncode(Out))

		return Ok
	end

	Window.Load = function(Name)
		if type(readfile) ~= "function" or type(isfile) ~= "function" then return false end

		local Path = Window.Folder .. "/" .. Name .. ".json"

		if not isfile(Path) then return false end

		local Ok, Data = pcall(function()
			return HttpService:JSONDecode(readfile(Path))
		end)

		if not Ok or type(Data) ~= "table" then return false end

		for Flag, Value in pairs(Data) do
			local Control = Window.Flags[Flag]

			if Control and not Control.NoSave and Control.Set then
				Control.Set(Unpack(Value))
			end
		end

		return true
	end

	Window.SetToggleKey = function(Key)
		Window.ToggleKey = Key
	end

	Window.Destroy = function()
		for _, Connection in ipairs(Window.Connections) do
			Connection:Disconnect()
		end

		Window.Connections = {}
		Window.Gui:Destroy()
	end

	return Window
end

return ZenUI
