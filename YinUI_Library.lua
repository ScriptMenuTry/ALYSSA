--!nocheck
-- YinUI Library 3.0 (gaming dashboard restyle)
-- Same API surface as v2 / the HopScript_YinHub.lua shim:
-- CreateWindow, AddTab, AddSection, AddToggle, AddDropdown, AddButton,
-- AddParagraph, SetDesc, Notify, Localize, RefreshLocale, SelectTab,
-- ToggleVisible, Destroy, MinimizeKey, Root, Gui, Frame.
-- Look: charcoal panels, purple gradient header, animated colored chip tabs,
-- chunky green action buttons, blue dropdown cards, orange active-toggle cards,
-- classic Roblox stud texture (drawn) on the background, action buttons and tabs.
-- Branding lives in Lib.Branding; sidebar chip colors in Lib.TabColors.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local Lib = {}
Lib.Version = "3.0"
Lib.Branding = {
	Title = "Yin Hub",
	Footer = "Premium",
	Icon = "rbxassetid://112912821686427",
	Subtitle = nil,
	Studs = true, -- classic stud texture on the background, action buttons and tabs
	Nav = true, -- bottom navigation pill: one animated button per tab
}
Lib.T = function(s)
	return s
end
Lib._loc = setmetatable({}, { __mode = "k" })

local function rgb(r, g, b)
	return Color3.fromRGB(r, g, b)
end

local Theme = {
	Window = rgb(26, 27, 31),
	Card = rgb(37, 38, 43),
	CardAlpha = 0.1,
	Stroke = rgb(62, 63, 71),
	Text = rgb(250, 250, 252),
	Body = rgb(192, 194, 202),
	Sub = rgb(152, 154, 164),
	Off = rgb(70, 71, 80),
	Scroll = rgb(104, 106, 118),
	PurpleTop = rgb(112, 40, 198),
	PurpleMid = rgb(172, 84, 240),
	PurpleSel = rgb(88, 46, 148),
	PurpleLine = rgb(204, 160, 255),
	Gold = rgb(255, 206, 96),
}

local Tints = {
	Purple = { Top = rgb(206, 78, 236), Bot = rgb(138, 38, 190), Dark = rgb(58, 14, 92), Line = rgb(236, 176, 255), Sub = rgb(246, 226, 255) },
	Green = { Top = rgb(160, 240, 74), Bot = rgb(72, 186, 46), Dark = rgb(34, 90, 28), Line = rgb(216, 255, 164), Sub = rgb(238, 255, 224) },
	Blue = { Top = rgb(64, 144, 242), Bot = rgb(28, 82, 178), Dark = rgb(16, 44, 104), Line = rgb(156, 204, 255), Sub = rgb(222, 236, 255) },
	Orange = { Top = rgb(255, 176, 52), Bot = rgb(230, 108, 14), Dark = rgb(106, 50, 6), Line = rgb(255, 220, 160), Sub = rgb(255, 240, 218) },
}
Lib.TabColors = { "Purple", "Green", "Blue", "Orange" } -- sidebar chip colors, cycled per tab (cfg.Color overrides)

----------------------------------------------------------------------
-- helpers
----------------------------------------------------------------------
local function new(class, props, children)
	local inst = Instance.new(class)
	local parent
	for k, v in pairs(props or {}) do
		if k == "Parent" then
			parent = v
		else
			inst[k] = v
		end
	end
	for _, c in ipairs(children or {}) do
		c.Parent = inst
	end
	if parent then
		inst.Parent = parent
	end
	return inst
end

local function corner(r)
	return new("UICorner", { CornerRadius = r == "c" and UDim.new(1, 0) or UDim.new(0, r) })
end

local function stroke(color, thickness, transparency)
	return new("UIStroke", {
		Color = color or Theme.Stroke,
		Thickness = thickness or 1,
		Transparency = transparency or 0,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	})
end

local function textOutline(transparency)
	return new("UIStroke", {
		Color = Color3.new(0, 0, 0),
		Thickness = 1,
		Transparency = transparency or 0.6,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
	})
end

local function gradient(top, bottom, rotation)
	return new("UIGradient", { Color = ColorSequence.new(top, bottom), Rotation = rotation or 90 })
end

local function glossGradient()
	return new("UIGradient", {
		Rotation = 90,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.78),
			NumberSequenceKeypoint.new(0.5, 0.93),
			NumberSequenceKeypoint.new(1, 1),
		}),
	})
end

local function pad(t, r, b, l)
	return new("UIPadding", {
		PaddingTop = UDim.new(0, t),
		PaddingRight = UDim.new(0, r),
		PaddingBottom = UDim.new(0, b),
		PaddingLeft = UDim.new(0, l),
	})
end

local function listLayout(padding, extra)
	local props = { Padding = UDim.new(0, padding or 0), SortOrder = Enum.SortOrder.LayoutOrder }
	for k, v in pairs(extra or {}) do
		props[k] = v
	end
	return new("UIListLayout", props)
end

local function tween(inst, t, props, style, dir)
	local tw = TweenService:Create(
		inst,
		TweenInfo.new(t, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out),
		props
	)
	tw:Play()
	return tw
end

local function set(inst, props, instant, t)
	if not inst then
		return
	end
	if instant then
		for k, v in pairs(props) do
			inst[k] = v
		end
	else
		tween(inst, t or 0.15, props)
	end
end

local function label(props)
	local outline = props.Outline
	props.Outline = nil
	local p = {
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextSize = 13,
		TextColor3 = Theme.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
		RichText = true,
		TextWrapped = true,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Text = "",
	}
	for k, v in pairs(props) do
		p[k] = v
	end
	local l = new("TextLabel", p)
	if outline then
		textOutline().Parent = l
	end
	return l
end

local function plain(s)
	local t = tostring(s or ""):gsub("<[^>]->", "")
	return t:lower()
end

local function fire(cb, ...)
	if type(cb) ~= "function" then
		return
	end
	local args = table.pack(...)
	task.spawn(function()
		local ok, err = pcall(cb, table.unpack(args, 1, args.n))
		if not ok then
			warn("[YinUI] callback error: " .. tostring(err))
		end
	end)
end

local function parentGui(gui)
	local ok = pcall(function()
		gui.Parent = (gethui and gethui()) or game:GetService("CoreGui")
	end)
	if not ok or not gui.Parent then
		gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	end
end

local function genv()
	local ok, env = pcall(function()
		return getgenv()
	end)
	return (ok and env) or _G
end

local function hoverFx(btn, hover, rest, over, down)
	rest, over, down = rest or 1, over or 0.94, down or 0.86
	btn.MouseEnter:Connect(function()
		tween(hover, 0.12, { BackgroundTransparency = over })
	end)
	btn.MouseLeave:Connect(function()
		tween(hover, 0.12, { BackgroundTransparency = rest })
	end)
	btn.MouseButton1Down:Connect(function()
		tween(hover, 0.06, { BackgroundTransparency = down })
	end)
	btn.MouseButton1Up:Connect(function()
		tween(hover, 0.1, { BackgroundTransparency = over })
	end)
end

----------------------------------------------------------------------
-- procedural icons (no asset ids). Grid is 18x18.
-- part = { cx, cy, w, h, mode("ring"|"fill"), round("c"|px|nil), rotation }
----------------------------------------------------------------------
local ICONS = {
	dot = { { 9, 9, 11, 11, "ring", "c" }, { 9, 9, 4, 4, "fill", "c" } },
	settings = {
		{ 9, 9, 12, 12, "ring", "c" },
		{ 9, 9, 4, 4, "fill", "c" },
		{ 9, 1.5, 2, 3, "fill" },
		{ 9, 16.5, 2, 3, "fill" },
		{ 1.5, 9, 3, 2, "fill" },
		{ 16.5, 9, 3, 2, "fill" },
	},
	globe = {
		{ 9, 9, 15, 15, "ring", "c" },
		{ 9, 9, 7, 15, "ring", "c" },
		{ 9, 9, 15, 1.5, "fill" },
	},
	activity = {
		{ 3, 9, 2, 6, "fill", 1 },
		{ 7, 9, 2, 12, "fill", 1 },
		{ 11, 9, 2, 8, "fill", 1 },
		{ 15, 9, 2, 14, "fill", 1 },
	},
	package = {
		{ 9, 9, 14, 14, "ring", 3 },
		{ 9, 9, 14, 1.5, "fill" },
		{ 9, 9, 1.5, 14, "fill" },
	},
	sparkles = {
		{ 7, 10, 7, 7, "fill", 1, 45 },
		{ 14, 4.5, 4, 4, "fill", 1, 45 },
		{ 14, 14, 3, 3, "fill", 1, 45 },
	},
	link = {
		{ 6.5, 11.5, 9, 5, "ring", 2.5, -45 },
		{ 11.5, 6.5, 9, 5, "ring", 2.5, -45 },
	},
	megaphone = {
		{ 4.5, 9, 4, 6, "fill", 1 },
		{ 11, 9, 8, 11, "fill", 2 },
		{ 5.5, 14.5, 2, 4, "fill", 1 },
	},
	anchor = {
		{ 9, 3.5, 4, 4, "ring", "c" },
		{ 9, 10, 1.6, 12, "fill" },
		{ 9, 7, 8, 1.6, "fill" },
		{ 6.3, 14, 1.6, 6.4, "fill", nil, -51 },
		{ 11.7, 14, 1.6, 6.4, "fill", nil, 51 },
	},
	swords = {
		{ 9, 9, 1.8, 17, "fill", 1, 45 },
		{ 9, 9, 1.8, 17, "fill", 1, -45 },
		{ 5, 13, 5, 1.6, "fill", nil, 45 },
		{ 13, 13, 5, 1.6, "fill", nil, -45 },
	},
	search = {
		{ 7.5, 7.5, 10, 10, "ring", "c" },
		{ 13.5, 13.5, 1.8, 6, "fill", 1, -45 },
	},
	minimize = { { 9, 9, 10, 2, "fill", 1 } },
}

local function makeIcon(parent, name, color, size)
	size = size or 18
	local k = size / 18
	local holder = new("Frame", {
		Name = "Icon",
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(size, size),
		Parent = parent,
	})
	if type(name) == "string" and (name:find("^rbxassetid://") or name:find("^rbxthumb://")) then
		new("ImageLabel", {
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			Image = name,
			Parent = holder,
		})
		return { Frame = holder, SetColor = function() end }
	end
	local parts = {}
	for _, p in ipairs(ICONS[name] or ICONS.dot) do
		local ring = p[5] == "ring"
		local f = new("Frame", {
			BackgroundColor3 = color,
			BackgroundTransparency = ring and 1 or 0,
			BorderSizePixel = 0,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(p[1] * k, p[2] * k),
			Size = UDim2.fromOffset(math.max(1, p[3] * k), math.max(1, p[4] * k)),
			Rotation = p[7] or 0,
			Parent = holder,
		})
		if p[6] == "c" then
			new("UICorner", { CornerRadius = UDim.new(1, 0), Parent = f })
		elseif p[6] then
			new("UICorner", { CornerRadius = UDim.new(0, p[6] * k), Parent = f })
		end
		local st
		if ring then
			st = new("UIStroke", {
				Color = color,
				Thickness = 1.5,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Parent = f,
			})
		end
		parts[#parts + 1] = { f = f, st = st }
	end
	return {
		Frame = holder,
		SetColor = function(c)
			for _, p in ipairs(parts) do
				if p.st then
					p.st.Color = c
				else
					p.f.BackgroundColor3 = c
				end
			end
		end,
	}
end

----------------------------------------------------------------------
-- classic stud texture: rounded tile with an L-shaped bevel (drawn, no asset id)
----------------------------------------------------------------------
local WHITE = Color3.new(1, 1, 1)

local function addStud(parent, x, y, size, strength, fill)
	local f = new("Frame", {
		BackgroundColor3 = WHITE,
		BackgroundTransparency = fill,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(x, y),
		Size = UDim2.fromOffset(size, size),
		Parent = parent,
	}, { corner(math.max(3, math.floor(size * 0.28))) })
	local st = new("UIStroke", {
		Color = WHITE,
		Thickness = size >= 14 and 2 or 1.5,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = f,
	})
	-- gradient runs top-right (clear) to bottom-left (strong): the stroke reads as an L
	new("UIGradient", {
		Rotation = 135,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.42, 0.97),
			NumberSequenceKeypoint.new(0.75, math.min(1, strength + 0.12)),
			NumberSequenceKeypoint.new(1, strength),
		}),
		Parent = st,
	})
end

-- tiles a w x h area; async spreads the work over frames (used for lazy button/tab fills)
local function fillStuds(host, w, h, step, size, strength, fill, async)
	local inset = math.floor((step - size) / 2)
	local cols, rows = math.max(1, math.ceil(w / step)), math.max(1, math.ceil(h / step))
	local function run()
		for r = 0, rows - 1 do
			for c = 0, cols - 1 do
				addStud(host, c * step + inset, r * step + inset, size, strength, fill)
			end
			if async then
				task.wait()
			end
		end
	end
	if async then
		task.spawn(function()
			pcall(run)
		end)
	else
		run()
	end
end

----------------------------------------------------------------------
-- localization hooks (Lib.T is replaced by the host script)
----------------------------------------------------------------------
function Lib:Localize(obj, title, desc)
	if type(obj) ~= "table" then
		return obj
	end
	obj._lt = title
	obj._ld = desc
	Lib._loc[obj] = true
	return obj
end

function Lib:RefreshLocale()
	local T = Lib.T or function(s)
		return s
	end
	for obj in pairs(Lib._loc) do
		if obj._lt and obj._applyTitle then
			pcall(function()
				obj:_applyTitle(T(obj._lt))
			end)
		end
		if obj._ld and obj._applyDesc then
			pcall(function()
				obj:_applyDesc(T(obj._ld))
			end)
		end
	end
end

----------------------------------------------------------------------
-- notifications
----------------------------------------------------------------------
local function ensureNotify()
	if Lib._notifyHolder and Lib._notifyHolder.Parent then
		return Lib._notifyHolder
	end
	local gui = new("ScreenGui", {
		Name = "YinHub_Notify",
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 110,
		IgnoreGuiInset = true,
	})
	parentGui(gui)
	local holder = new("Frame", {
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -16, 1, -88),
		Size = UDim2.new(0, 330, 1, -104),
		Parent = gui,
	}, {
		listLayout(8, {
			VerticalAlignment = Enum.VerticalAlignment.Bottom,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
		}),
	})
	Lib._notifyGui, Lib._notifyHolder = gui, holder
	return holder
end

local ToastRed = {
	Top = rgb(255, 104, 104),
	Bot = rgb(204, 40, 58),
	Dark = rgb(100, 14, 26),
	Line = rgb(255, 196, 196),
	Sub = rgb(255, 234, 234),
}

function Lib:Notify(cfg)
	cfg = cfg or {}
	local ok, holder = pcall(ensureNotify)
	if not ok or not holder then
		return
	end
	Lib._notifyOrder = (Lib._notifyOrder or 0) + 1

	-- the toast wears the active tab's color and icon chip (falls back to the brand icon)
	local win = genv().__YinUI_Window
	if win and win.Destroyed then
		win = nil
	end
	local tab = win and win.Current
	local kind = tostring(cfg.Type or ""):lower()
	if kind == "" and plain(cfg.Title):find("success", 1, true) then
		kind = "success"
	end
	local tint
	if kind == "success" then
		tint = Tints.Green
	elseif kind == "warning" or kind == "warn" then
		tint = Tints.Orange
	elseif kind == "error" then
		tint = ToastRed
	else
		tint = (tab and tab._tint) or Tints.Purple
	end
	local white = Color3.new(1, 1, 1)

	local toast = new("CanvasGroup", {
		LayoutOrder = Lib._notifyOrder,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		GroupTransparency = 1,
		Parent = holder,
	}, { corner(12) })
	local scale = new("UIScale", { Scale = 0.92, Parent = toast })

	-- chunky border (dark frame under an inset gradient fill), bevel, gloss
	new("Frame", {
		Name = "Border",
		ZIndex = 1,
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = tint.Dark,
		BorderSizePixel = 0,
		Parent = toast,
	}, { corner(12) })
	new("Frame", {
		Name = "Fill",
		ZIndex = 1,
		Position = UDim2.fromOffset(3, 3),
		Size = UDim2.new(1, -6, 1, -6),
		BackgroundColor3 = white,
		BorderSizePixel = 0,
		Parent = toast,
	}, { corner(9), gradient(tint.Top, tint.Bot, 90) })
	new("Frame", {
		Name = "Gloss",
		ZIndex = 1,
		Position = UDim2.fromOffset(3, 3),
		Size = UDim2.new(1, -6, 1, -6),
		BackgroundColor3 = white,
		BorderSizePixel = 0,
		Parent = toast,
	}, { corner(9), glossGradient() })
	new("Frame", {
		Name = "Bevel",
		ZIndex = 1,
		Position = UDim2.fromOffset(5, 5),
		Size = UDim2.new(1, -10, 1, -10),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = toast,
	}, { corner(8), stroke(tint.Line, 2, 0.55) })
	if Lib.Branding.Studs then
		local studHost = new("Frame", {
			Name = "Studs",
			ZIndex = 1,
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			Position = UDim2.fromOffset(5, 5),
			Size = UDim2.new(1, -10, 1, -10),
			Parent = toast,
		})
		fillStuds(studHost, 330, 84, 20, 15, 0.62, 0.94, false)
	end

	local inner = new("Frame", {
		ZIndex = 2,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Parent = toast,
	}, { pad(13, 12, 13, 14), new("UISizeConstraint", { MinSize = Vector2.new(0, 62) }) })

	-- tab icon chip with glow
	local iconBox = new("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 0, 0.5, 0),
		Size = UDim2.fromOffset(46, 46),
		BackgroundTransparency = 1,
		Parent = inner,
	})
	for _, g in ipairs({ { 58, 0.92 }, { 48, 0.84 }, { 40, 0.72 } }) do
		new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(g[1], g[1]),
			BackgroundColor3 = white,
			BackgroundTransparency = g[2],
			BorderSizePixel = 0,
			Parent = iconBox,
		}, { corner("c") })
	end
	local chip = new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(36, 36),
		BackgroundColor3 = white,
		BorderSizePixel = 0,
		Parent = iconBox,
	}, { corner(10), gradient(tint.Top, tint.Bot, 90), stroke(white, 2, 0) })
	new("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = white,
		BorderSizePixel = 0,
		Parent = chip,
	}, { corner(10), glossGradient() })
	if Lib.Branding.Studs then
		local chipStuds = new("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			Parent = chip,
		})
		fillStuds(chipStuds, 36, 36, 18, 13, 0.45, 0.94, false)
	end
	local iconName = tab and tab.Icon or (tab == nil and Lib.Branding.Icon or nil)
	local ic = makeIcon(chip, iconName, white, 20)
	ic.Frame.AnchorPoint = Vector2.new(0.5, 0.5)
	ic.Frame.Position = UDim2.fromScale(0.5, 0.5)

	-- text
	local col = new("Frame", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(58, 0),
		Size = UDim2.new(1, -96, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Parent = inner,
	}, { listLayout(2) })
	local titleLbl = label({
		LayoutOrder = 1,
		Font = Enum.Font.GothamBlack,
		TextSize = 14,
		Text = tostring(cfg.Title or ""),
		Outline = true,
		Parent = col,
	})
	local contentText = tostring(cfg.Content or "")
	local contentLbl = label({
		LayoutOrder = 2,
		Font = Enum.Font.GothamMedium,
		TextSize = 12,
		TextColor3 = tint.Sub,
		Text = contentText,
		Visible = contentText ~= "",
		Outline = true,
		Parent = col,
	})
	for _, l in ipairs({ titleLbl, contentLbl }) do
		local st = l:FindFirstChildOfClass("UIStroke")
		if st then
			st.Color = tint.Dark
			st.Thickness = l == titleLbl and 1.6 or 1
			st.Transparency = l == titleLbl and 0.1 or 0.35
		end
	end

	-- red close button
	local close = new("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.fromOffset(28, 28),
		BackgroundColor3 = white,
		Text = "",
		AutoButtonColor = false,
		Parent = inner,
	}, { corner(7), gradient(rgb(255, 98, 98), rgb(200, 34, 44), 90), stroke(rgb(110, 14, 22), 2, 0) })
	for _, rot in ipairs({ 45, -45 }) do
		new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(14, 3),
			Rotation = rot,
			BackgroundColor3 = white,
			BorderSizePixel = 0,
			Parent = close,
		}, { corner(2) })
	end
	local closeScale = new("UIScale", { Scale = 1, Parent = close })
	close.MouseEnter:Connect(function()
		tween(closeScale, 0.12, { Scale = 1.1 }, Enum.EasingStyle.Back)
	end)
	close.MouseLeave:Connect(function()
		tween(closeScale, 0.12, { Scale = 1 })
	end)
	close.MouseButton1Down:Connect(function()
		tween(closeScale, 0.06, { Scale = 0.88 })
	end)

	local closed = false
	local function dismiss()
		if closed then
			return
		end
		closed = true
		tween(toast, 0.2, { GroupTransparency = 1 })
		tween(scale, 0.2, { Scale = 0.92 })
		task.delay(0.25, function()
			if toast.Parent then
				toast:Destroy()
			end
		end)
	end
	close.MouseButton1Click:Connect(dismiss)
	tween(toast, 0.22, { GroupTransparency = 0 })
	tween(scale, 0.3, { Scale = 1 }, Enum.EasingStyle.Back)
	task.delay(tonumber(cfg.Duration) or 5, dismiss)

	local kids = {}
	for _, c in ipairs(holder:GetChildren()) do
		if c:IsA("CanvasGroup") then
			kids[#kids + 1] = c
		end
	end
	table.sort(kids, function(x, y)
		return x.LayoutOrder < y.LayoutOrder
	end)
	while #kids > 5 do
		table.remove(kids, 1):Destroy()
	end
end

----------------------------------------------------------------------
-- cards + elements
----------------------------------------------------------------------
-- card layers (ZIndex): 1 tint, 2 gloss / hover / highlight, 3 content
local function makeCard(parent, order, class, tint, tintOn, noPad)
	local props = {
		LayoutOrder = order,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = Theme.Card,
		BackgroundTransparency = Theme.CardAlpha,
		BorderSizePixel = 0,
		Parent = parent,
	}
	if class == "TextButton" then
		props.Text = ""
		props.AutoButtonColor = false
	end
	local card = new(class, props, { corner(10), stroke(Theme.Stroke) })
	local tintFrame
	if tint then
		tintFrame = new("Frame", {
			Name = "Tint",
			ZIndex = 1,
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = tintOn and 0 or 1,
			BorderSizePixel = 0,
			Parent = card,
		}, { corner(10), gradient(tint.Top, tint.Bot, 90) })
		new("Frame", {
			Name = "Gloss",
			ZIndex = 2,
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0,
			Parent = card,
		}, { corner(10), glossGradient() })
	end
	local hover = new("Frame", {
		Name = "Hover",
		ZIndex = 2,
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = card,
	}, { corner(10) })
	new("Frame", {
		Name = "Highlight",
		ZIndex = 2,
		Position = UDim2.new(0, 10, 0, 1),
		Size = UDim2.new(1, -20, 0, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.86,
		BorderSizePixel = 0,
		Parent = card,
	})
	local content = new("Frame", {
		Name = "Content",
		ZIndex = 3,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Parent = card,
	}, noPad and {} or { pad(12, 14, 12, 14) })
	return card, content, tintFrame, hover
end

local Element = {}
Element.__index = Element

function Element:_applyTitle(text)
	text = tostring(text or "")
	if self._title and self._title.Text ~= text then
		self._title.Text = text
	end
	self.TitleText = text
end

function Element:_applyDesc(text)
	text = tostring(text or "")
	if self._desc then
		if self._desc.Text ~= text then
			self._desc.Text = text
		end
		self._desc.Visible = text ~= ""
	end
	self.DescText = text
end

function Element:SetTitle(text)
	self._lt = nil
	self:_applyTitle(text)
end

function Element:SetDesc(text)
	self._ld = nil
	self:_applyDesc(text)
end

function Element:Destroy()
	Lib._loc[self] = nil
	local list = self.Tab and self.Tab.Elements
	if list then
		for i, e in ipairs(list) do
			if e == self then
				table.remove(list, i)
				break
			end
		end
	end
	if self.Frame then
		self.Frame:Destroy()
	end
end

function Element:_matches(q)
	if self.IsSection then
		return false
	end
	local hay = plain(self.TitleText) .. " " .. plain(self.DescText)
	return string.find(hay, q, 1, true) ~= nil
end

local function subclass()
	local c = setmetatable({}, { __index = Element })
	c.__index = c
	return c
end
local Toggle, Dropdown, Button, Paragraph, Section = subclass(), subclass(), subclass(), subclass(), subclass()

local function buildText(parent, title, desc, centered, reserve, outline)
	local col = new("Frame", {
		Name = "Text",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, -(reserve or 0), 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Parent = parent,
	}, {
		listLayout(3, {
			HorizontalAlignment = centered and Enum.HorizontalAlignment.Center or Enum.HorizontalAlignment.Left,
		}),
	})
	local align = centered and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
	local t = label({
		Name = "Title",
		LayoutOrder = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 14,
		TextXAlignment = align,
		Text = tostring(title or ""),
		Outline = outline,
		Parent = col,
	})
	local hasDesc = desc ~= nil and tostring(desc) ~= ""
	local d = label({
		Name = "Desc",
		LayoutOrder = 2,
		TextSize = 12,
		TextColor3 = Theme.Sub,
		TextXAlignment = align,
		Text = tostring(desc or ""),
		Visible = hasDesc,
		Parent = col,
	})
	return col, t, d
end

----------------------------------------------------------------------
-- tab
----------------------------------------------------------------------
local Tab = {}
Tab.__index = Tab

function Tab:_nextOrder()
	self._order = (self._order or 0) + 1
	return self._order
end

function Tab:_register(el, idx)
	el.Tab = self
	self.Elements[#self.Elements + 1] = el
	if idx ~= nil then
		self.Window.Options[idx] = el
	end
	if self.Window._query ~= "" and self.Window.Current == self then
		self:_applyFilter()
	end
	return el
end

function Tab:_applyFilter()
	local q = self.Window._query or ""
	for _, el in ipairs(self.Elements) do
		if q == "" then
			el.Frame.Visible = true
		else
			el.Frame.Visible = el:_matches(q)
		end
	end
end

function Tab:_applyTitle(text)
	text = tostring(text or "")
	self.Title = text
	if self._label then
		self._label.Text = text
	end
	if self.Window.Current == self then
		self.Window:_setHeader(self)
	end
end

function Tab:_applyDesc(text)
	self.Desc = tostring(text or "")
	if self.Window.Current == self then
		self.Window:_setHeader(self)
	end
end

function Tab:SetTitle(text)
	self._lt = nil
	self:_applyTitle(text)
end

function Tab:Select()
	self.Window:SelectTab(self)
end

function Tab:AddTab(cfg)
	return self.Window:AddTab(cfg)
end

function Tab:_setSelected(on)
	self.Selected = on
	self._page.Visible = on
	tween(self._btn, 0.15, {
		BackgroundTransparency = on and 0 or 1,
		BackgroundColor3 = on and Theme.PurpleSel or Theme.Card,
	})
	tween(self._btnStroke, 0.15, { Transparency = on and 0.35 or 1 })
	tween(self._label, 0.15, { TextColor3 = on and Theme.Text or Theme.Sub })
	tween(
		self._chipScale,
		on and 0.28 or 0.15,
		{ Scale = on and 1.16 or 1 },
		on and Enum.EasingStyle.Back or Enum.EasingStyle.Quad
	)
	tween(self._chipStroke, 0.15, { Color = on and Color3.new(1, 1, 1) or self._tint.Dark })
	if on and Lib.Branding.Studs then
		if not self._rowStuds then
			local host = new("Frame", {
				Name = "Studs",
				ZIndex = 1,
				BackgroundTransparency = 1,
				ClipsDescendants = true,
				Position = UDim2.fromOffset(6, 4),
				Size = UDim2.new(1, -12, 1, -8),
				Parent = self._btn,
			})
			self._rowStuds = host
			fillStuds(host, self.Window._rowW - 12, 36, 22, 17, 0.7, 0.97, true)
		end
		for _, el in ipairs(self.Elements) do
			if el._buildStuds then
				el:_buildStuds()
			end
		end
	end
	if self._navScale then
		tween(
			self._navScale,
			on and 0.28 or 0.15,
			{ Scale = on and 1.2 or 1 },
			on and Enum.EasingStyle.Back or Enum.EasingStyle.Quad
		)
		tween(self._navStroke, 0.15, { Color = on and Color3.new(1, 1, 1) or self._tint.Dark })
	end
	if self._rowStuds then
		self._rowStuds.Visible = on
	end
end

function Tab:AddSection(title, colorName)
	local T = Tints[colorName or "Orange"] or Tints.Orange
	local frame = new("Frame", {
		Name = "Section",
		LayoutOrder = self:_nextOrder(),
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Parent = self._page,
	}, { pad(8, 0, 2, 0) })
	local ribbon = new("Frame", {
		Name = "Ribbon",
		Size = UDim2.new(1, 0, 0, 32),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		Parent = frame,
	}, { corner(9), gradient(T.Top, T.Bot, 90), stroke(T.Dark, 3, 0) })
	new("Frame", {
		Name = "Gloss",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		Parent = ribbon,
	}, { corner(9), glossGradient() })
	new("Frame", {
		Name = "Bevel",
		Position = UDim2.fromOffset(3, 3),
		Size = UDim2.new(1, -6, 1, -6),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = ribbon,
	}, { corner(6), stroke(T.Line, 1.5, 0.5) })
	local lbl = new("TextLabel", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Font = Enum.Font.GothamBlack,
		TextSize = 15,
		TextColor3 = Color3.new(1, 1, 1),
		TextXAlignment = Enum.TextXAlignment.Center,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Text = tostring(title or ""),
		Parent = ribbon,
	}, { pad(0, 12, 0, 12) })
	new("UIStroke", {
		Color = T.Dark,
		Thickness = 1.6,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
		Parent = lbl,
	})
	local el = setmetatable({
		Frame = frame,
		_title = lbl,
		TitleText = tostring(title or ""),
		IsSection = true,
		Type = "Section",
	}, Section)
	return self:_register(el)
end

function Tab:AddToggle(idx, cfg)
	if type(idx) == "table" and cfg == nil then
		cfg, idx = idx, nil
	end
	cfg = cfg or {}
	local card, content, tintFrame, hover = makeCard(self._page, self:_nextOrder(), "TextButton", Tints.Orange, false)
	local _, titleLbl, descLbl = buildText(content, cfg.Title, cfg.Description, false, 64, true)
	local track = new("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.fromOffset(44, 24),
		BackgroundColor3 = Theme.Off,
		BorderSizePixel = 0,
		Parent = content,
	}, { corner("c"), stroke(Color3.new(0, 0, 0), 1, 0.6) })
	local knob = new("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 3, 0.5, 0),
		Size = UDim2.fromOffset(18, 18),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		Parent = track,
	}, { corner("c") })
	hoverFx(card, hover)

	local el = setmetatable({
		Frame = card,
		_title = titleLbl,
		_desc = descLbl,
		_track = track,
		_knob = knob,
		_tint = tintFrame,
		_cardStroke = card:FindFirstChildOfClass("UIStroke"),
		_cb = cfg.Callback,
		TitleText = tostring(cfg.Title or ""),
		DescText = tostring(cfg.Description or ""),
		Value = false,
		Type = "Toggle",
	}, Toggle)
	el:_paint(cfg.Default and true or false, true)
	card.MouseButton1Click:Connect(function()
		el:SetValue(not el.Value)
	end)
	return self:_register(el, idx)
end

function Toggle:_paint(v, instant)
	self.Value = v
	local O = Tints.Orange
	set(self._track, { BackgroundColor3 = v and Color3.new(1, 1, 1) or Theme.Off }, instant)
	set(self._knob, {
		BackgroundColor3 = v and O.Bot or Color3.new(1, 1, 1),
		Position = v and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
	}, instant)
	set(self._tint, { BackgroundTransparency = v and 0 or 1 }, instant)
	set(self._cardStroke, { Color = v and O.Line or Theme.Stroke }, instant)
	set(self._desc, { TextColor3 = v and O.Sub or Theme.Sub }, instant)
end

function Toggle:SetValue(v, silent)
	v = v and true or false
	if v == self.Value then
		return
	end
	self:_paint(v, false)
	if not silent then
		fire(self._cb, v)
	end
end

function Toggle:GetValue()
	return self.Value
end

function Tab:AddButton(cfg)
	cfg = cfg or {}
	local G = Tints.Green
	local card, content, _, hover = makeCard(self._page, self:_nextOrder(), "TextButton", G, true)
	local cardStroke = card:FindFirstChildOfClass("UIStroke")
	cardStroke.Color = G.Dark
	cardStroke.Thickness = 3
	cardStroke.Transparency = 0
	new("Frame", {
		Name = "Bevel",
		ZIndex = 2,
		Position = UDim2.fromOffset(3, 3),
		Size = UDim2.new(1, -6, 1, -6),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = card,
	}, { corner(8), stroke(G.Line, 2, 0.35) })
	local _, titleLbl, descLbl = buildText(content, cfg.Title, cfg.Description, true, 0, false)
	titleLbl.Font = Enum.Font.GothamBlack
	titleLbl.TextSize = 17
	new("UIStroke", {
		Color = G.Dark,
		Thickness = 2,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
		Parent = titleLbl,
	})
	descLbl.TextColor3 = G.Sub
	new("UIStroke", {
		Color = G.Dark,
		Thickness = 1,
		Transparency = 0.3,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
		Parent = descLbl,
	})
	local scale = new("UIScale", { Scale = 1, Parent = card })
	card.MouseEnter:Connect(function()
		tween(scale, 0.16, { Scale = 1.025 }, Enum.EasingStyle.Back)
		tween(hover, 0.12, { BackgroundTransparency = 0.92 })
	end)
	card.MouseLeave:Connect(function()
		tween(scale, 0.12, { Scale = 1 })
		tween(hover, 0.12, { BackgroundTransparency = 1 })
	end)
	card.MouseButton1Down:Connect(function()
		tween(scale, 0.06, { Scale = 0.95 })
		tween(hover, 0.06, { BackgroundTransparency = 0.8 })
	end)
	card.MouseButton1Up:Connect(function()
		tween(scale, 0.22, { Scale = 1.025 }, Enum.EasingStyle.Back)
		tween(hover, 0.1, { BackgroundTransparency = 0.92 })
	end)
	local el = setmetatable({
		Frame = card,
		_title = titleLbl,
		_desc = descLbl,
		_cb = cfg.Callback,
		TitleText = tostring(cfg.Title or ""),
		DescText = tostring(cfg.Description or ""),
		Type = "Button",
	}, Button)
	card.MouseButton1Click:Connect(function()
		fire(el._cb)
	end)
	self:_register(el)
	if self.Selected then
		el:_buildStuds()
	end
	return el
end

function Button:_buildStuds()
	if self._studsBuilt or not Lib.Branding.Studs then
		return
	end
	self._studsBuilt = true
	local host = new("Frame", {
		Name = "Studs",
		ZIndex = 2,
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Position = UDim2.fromOffset(3, 3),
		Size = UDim2.new(1, -6, 1, -6),
		Parent = self.Frame,
	})
	fillStuds(host, self.Tab.Window._cardW - 6, 70, 22, 17, 0.55, 0.93, true)
end

function Button:SetCallback(cb)
	self._cb = cb
end

function Tab:AddParagraph(cfg)
	cfg = cfg or {}
	local card, content = makeCard(self._page, self:_nextOrder(), "Frame", nil, false)
	local _, titleLbl, descLbl = buildText(content, cfg.Title, cfg.Description, false, 0, false)
	descLbl.TextColor3 = Theme.Body
	local el = setmetatable({
		Frame = card,
		_title = titleLbl,
		_desc = descLbl,
		TitleText = tostring(cfg.Title or ""),
		DescText = tostring(cfg.Description or ""),
		Type = "Paragraph",
	}, Paragraph)
	return self:_register(el)
end

function Tab:AddDropdown(idx, cfg)
	if type(idx) == "table" and cfg == nil then
		cfg, idx = idx, nil
	end
	cfg = cfg or {}
	local B = Tints.Blue
	local card, content, _, hover = makeCard(self._page, self:_nextOrder(), "Frame", B, true, true)
	local cardStroke = card:FindFirstChildOfClass("UIStroke")
	cardStroke.Color = B.Line
	cardStroke.Transparency = 0.45
	new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Parent = content })

	local header = new("TextButton", {
		Name = "Header",
		LayoutOrder = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		Parent = content,
	}, { pad(12, 14, 12, 14) })
	local _, titleLbl, descLbl = buildText(header, cfg.Title, cfg.Description, false, 148, true)
	descLbl.TextColor3 = B.Sub
	local pill = new("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.fromOffset(132, 28),
		BackgroundColor3 = rgb(14, 34, 82),
		BackgroundTransparency = 0.15,
		Parent = header,
	}, { corner(8), stroke(B.Line, 1, 0.5) })
	local valueLbl = new("TextLabel", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		TextColor3 = Theme.Text,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = "",
		Parent = pill,
	}, { pad(0, 8, 0, 8) })

	local holder = new("Frame", {
		Name = "OptionsHolder",
		LayoutOrder = 2,
		Visible = false,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		Parent = content,
	})
	local list = new("ScrollingFrame", {
		Name = "Options",
		BackgroundColor3 = rgb(12, 28, 68),
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(8, 0),
		Size = UDim2.new(1, -16, 0, 0),
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 2,
		ScrollBarImageColor3 = B.Line,
		Parent = holder,
	}, { corner(8), listLayout(2), pad(6, 6, 6, 6) })
	hoverFx(header, hover)

	local el = setmetatable({
		Frame = card,
		_title = titleLbl,
		_desc = descLbl,
		_value = valueLbl,
		_holder = holder,
		_list = list,
		_cb = cfg.Callback,
		Values = cfg.Values or {},
		Value = cfg.Default,
		Open = false,
		TitleText = tostring(cfg.Title or ""),
		DescText = tostring(cfg.Description or ""),
		Type = "Dropdown",
	}, Dropdown)
	el:_rebuild()
	el:_showValue()
	header.MouseButton1Click:Connect(function()
		el:_setOpen(not el.Open)
	end)
	return self:_register(el, idx)
end

function Dropdown:_showValue()
	local v = self.Value
	local empty = v == nil or v == ""
	self._value.Text = empty and "Select" or tostring(v)
	self._value.TextColor3 = empty and Tints.Blue.Sub or Theme.Text
	for _, c in ipairs(self._list:GetChildren()) do
		if c:IsA("TextButton") then
			local chosen = not empty and c.Text == tostring(v)
			c.TextColor3 = chosen and Theme.Gold or Tints.Blue.Sub
			c.Font = chosen and Enum.Font.GothamBold or Enum.Font.Gotham
		end
	end
end

function Dropdown:_setOpen(open)
	self.Open = open
	self._holder.Visible = open
end

function Dropdown:_rebuild()
	for _, c in ipairs(self._list:GetChildren()) do
		if c:IsA("TextButton") then
			c:Destroy()
		end
	end
	for i, v in ipairs(self.Values) do
		local opt = new("TextButton", {
			LayoutOrder = i,
			Size = UDim2.new(1, 0, 0, 30),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 1,
			Text = tostring(v),
			Font = Enum.Font.Gotham,
			TextSize = 13,
			TextColor3 = Tints.Blue.Sub,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			AutoButtonColor = false,
			Parent = self._list,
		}, { corner(7), pad(0, 10, 0, 10) })
		opt.MouseEnter:Connect(function()
			tween(opt, 0.1, { BackgroundTransparency = 0.88 })
		end)
		opt.MouseLeave:Connect(function()
			tween(opt, 0.1, { BackgroundTransparency = 1 })
		end)
		opt.MouseButton1Click:Connect(function()
			self:SetValue(v)
			self:_setOpen(false)
		end)
	end
	local h = math.min(#self.Values * 32 + 12, 184)
	self._list.Size = UDim2.new(1, -16, 0, h)
	self._holder.Size = UDim2.new(1, 0, 0, h + 8)
end

function Dropdown:SetValues(values)
	self.Values = values or {}
	self:_rebuild()
	self:_showValue()
end

function Dropdown:SetValue(v, silent)
	self.Value = v
	self:_showValue()
	if not silent then
		fire(self._cb, v)
	end
end

function Dropdown:GetValue()
	return self.Value
end

----------------------------------------------------------------------
-- window
----------------------------------------------------------------------
local Window = {}
Window.__index = Window

function Window:_setHeader(tab)
	local ui = self._ui
	local sub = tab.Desc
	local hasSub = sub ~= nil and sub ~= ""
	ui.pageTitle.Text = tab.Title or ""
	ui.pageTitle.Position = UDim2.fromOffset(16, hasSub and 8 or 0)
	ui.pageTitle.Size = UDim2.new(1, -(ui.rightReserve + 20), 0, hasSub and 22 or 56)
	ui.pageSub.Text = hasSub and sub or ""
	ui.pageSub.Visible = hasSub
end

function Window:AddTab(cfg)
	cfg = cfg or {}
	local ui = self._ui
	local index = #self.Tabs + 1
	local tab = setmetatable({
		Window = self,
		Index = index,
		Title = tostring(cfg.Title or "Tab"),
		Desc = cfg.Desc or cfg.Subtitle,
		Icon = cfg.Icon,
		Elements = {},
		Selected = false,
		Type = "Tab",
	}, Tab)

	local tint = Tints[cfg.Color or Lib.TabColors[(index - 1) % #Lib.TabColors + 1]] or Tints.Purple
	local btn = new("TextButton", {
		Name = "Tab_" .. index,
		LayoutOrder = index,
		Size = UDim2.new(1, 0, 0, 44),
		BackgroundColor3 = Theme.Card,
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		Parent = ui.tabList,
	}, { corner(12) })
	local btnStroke = new("UIStroke", {
		Color = Theme.PurpleLine,
		Thickness = 1,
		Transparency = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = btn,
	})
	local chipStroke = new("UIStroke", {
		Color = tint.Dark,
		Thickness = 2,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	})
	local chip = new("Frame", {
		Name = "Chip",
		ZIndex = 2,
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 10, 0.5, 0),
		Size = UDim2.fromOffset(30, 30),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		Parent = btn,
	}, { corner(9), gradient(tint.Top, tint.Bot, 90), chipStroke })
	new("Frame", {
		Name = "Gloss",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		Parent = chip,
	}, { corner(9), glossGradient() })
	if Lib.Branding.Studs then
		local studHost = new("Frame", {
			Name = "Studs",
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			Parent = chip,
		})
		fillStuds(studHost, 30, 30, 15, 11, 0.45, 0.94, false)
	end
	local chipScale = new("UIScale", { Scale = 1, Parent = chip })
	local icon = makeIcon(chip, cfg.Icon, Color3.new(1, 1, 1), 16)
	icon.Frame.AnchorPoint = Vector2.new(0.5, 0.5)
	icon.Frame.Position = UDim2.fromScale(0.5, 0.5)
	local lbl = new("TextLabel", {
		BackgroundTransparency = 1,
		ZIndex = 2,
		Position = UDim2.fromOffset(50, 0),
		Size = UDim2.new(1, -58, 1, 0),
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		TextColor3 = Theme.Sub,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		RichText = true,
		Text = tab.Title,
		Parent = btn,
	})
	local function chipTo(value, t, style)
		tween(chipScale, t, { Scale = value }, style)
	end
	btn.MouseEnter:Connect(function()
		if not tab.Selected then
			tween(btn, 0.12, { BackgroundTransparency = 0.6 })
			chipTo(1.12, 0.16, Enum.EasingStyle.Back)
		end
	end)
	btn.MouseLeave:Connect(function()
		if not tab.Selected then
			tween(btn, 0.12, { BackgroundTransparency = 1 })
			chipTo(1, 0.12)
		end
	end)
	btn.MouseButton1Down:Connect(function()
		chipTo(0.88, 0.06)
	end)
	btn.MouseButton1Up:Connect(function()
		chipTo(tab.Selected and 1.16 or 1.12, 0.22, Enum.EasingStyle.Back)
	end)
	btn.MouseButton1Click:Connect(function()
		self:SelectTab(tab)
	end)

	local page = new("ScrollingFrame", {
		Name = "Page_" .. index,
		Visible = false,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = ui.scrollThickness,
		ScrollBarImageColor3 = Theme.Scroll,
		Parent = ui.pages,
	}, { listLayout(8), pad(4, 18, 16, 16) })

	tab._btn, tab._btnStroke, tab._label, tab._page = btn, btnStroke, lbl, page
	tab._chipScale, tab._chipStroke, tab._tint = chipScale, chipStroke, tint
	self:_addNavChip(tab, tint, cfg.Icon)
	self.Tabs[index] = tab
	if index == 1 then
		self:SelectTab(tab)
	end
	return tab
end

function Window:_addNavChip(tab, tint, iconName)
	local nav = self._nav
	if not nav then
		return
	end
	local white = Color3.new(1, 1, 1)
	local chipStroke = new("UIStroke", {
		Color = tint.Dark,
		Thickness = 3,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	})
	local btn = new("TextButton", {
		Name = "Nav_" .. tab.Index,
		LayoutOrder = tab.Index,
		Size = UDim2.fromOffset(44, 44),
		BackgroundColor3 = white,
		Text = "",
		AutoButtonColor = false,
		Parent = nav.scroll,
	}, { corner(12), gradient(tint.Top, tint.Bot, 90), chipStroke })
	new("Frame", {
		Name = "Bevel",
		Position = UDim2.fromOffset(3, 3),
		Size = UDim2.new(1, -6, 1, -6),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = btn,
	}, { corner(9), stroke(tint.Line, 2, 0.5) })
	new("Frame", {
		Name = "Gloss",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = white,
		BorderSizePixel = 0,
		Parent = btn,
	}, { corner(12), glossGradient() })
	local icon = makeIcon(btn, iconName, white, 24)
	icon.Frame.AnchorPoint = Vector2.new(0.5, 0.5)
	icon.Frame.Position = UDim2.fromScale(0.5, 0.5)
	local sc = new("UIScale", { Scale = 1, Parent = btn })
	tab._navScale, tab._navStroke = sc, chipStroke

	local function to(value, t, style)
		tween(sc, t, { Scale = value }, style)
	end
	btn.MouseEnter:Connect(function()
		if not tab.Selected then
			to(1.1, 0.16, Enum.EasingStyle.Back)
		end
		local title = tostring(tab.Title or ""):gsub("<[^>]->", "")
		nav.tipLbl.Text = title
		nav.tip.Position = UDim2.fromOffset(
			btn.AbsolutePosition.X + btn.AbsoluteSize.X / 2,
			nav.holder.AbsolutePosition.Y - 8
		)
		nav.tip.Visible = true
	end)
	btn.MouseLeave:Connect(function()
		if not tab.Selected then
			to(1, 0.12)
		end
		nav.tip.Visible = false
	end)
	btn.MouseButton1Down:Connect(function()
		to(0.88, 0.06)
	end)
	btn.MouseButton1Up:Connect(function()
		to(tab.Selected and 1.2 or 1.1, 0.22, Enum.EasingStyle.Back)
	end)
	btn.MouseButton1Click:Connect(function()
		if self.Visible and self.Current == tab then
			self:SetVisible(false)
		else
			self:SetVisible(true)
			self:SelectTab(tab)
		end
	end)

	nav.count = nav.count + 1
	nav.holder.Size = UDim2.fromOffset(math.clamp(nav.count * 52 + 24, 90, nav.maxW), 66)
	nav.holder.Visible = true
end

function Window:SelectTab(which)
	local tab = which
	if type(which) == "number" then
		tab = self.Tabs[which]
	end
	if type(tab) ~= "table" or not tab._page then
		return
	end
	self.Current = tab
	for _, t in ipairs(self.Tabs) do
		t:_setSelected(t == tab)
	end
	self:_setHeader(tab)
	tab:_applyFilter()
end

function Window:SetVisible(v)
	v = v and true or false
	if self.Destroyed or self.Visible == v then
		return
	end
	self.Visible = v
	self._token = (self._token or 0) + 1
	local token = self._token
	if v then
		self.Root.Visible = true
		self._scale.Scale = 0.94
		tween(self._scale, 0.2, { Scale = 1 }, Enum.EasingStyle.Quint)
	else
		tween(self._scale, 0.12, { Scale = 0.94 })
		task.delay(0.12, function()
			if not self.Destroyed and self._token == token then
				self.Root.Visible = false
			end
		end)
	end
end

function Window:ToggleVisible()
	self:SetVisible(not self.Visible)
end

function Window:SetToggleKey(keyCode)
	self.MinimizeKey = keyCode
end

function Window:Destroy()
	if self.Destroyed then
		return
	end
	self.Destroyed = true
	for _, c in ipairs(self._conns) do
		pcall(function()
			c:Disconnect()
		end)
	end
	table.clear(self._conns)
	pcall(function()
		self.Gui:Destroy()
	end)
	if Lib._notifyGui then
		pcall(function()
			Lib._notifyGui:Destroy()
		end)
		Lib._notifyGui, Lib._notifyHolder = nil, nil
	end
	local env = genv()
	if env.__YinUI_Window == self then
		env.__YinUI_Window = nil
	end
end

function Lib:CreateWindow(cfg)
	cfg = cfg or {}
	local B = Lib.Branding
	local env = genv()
	if env.__YinUI_Window then
		pcall(function()
			env.__YinUI_Window:Destroy()
		end)
	end

	local cam = Workspace.CurrentCamera
	local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
	local reqW = cfg.Size and cfg.Size.X.Offset or 0
	local reqH = cfg.Size and cfg.Size.Y.Offset or 0
	local W = math.clamp(math.max(reqW, 680), 360, math.max(360, vp.X * 0.95))
	local H = math.clamp(math.max(reqH, 440), 300, math.max(300, vp.Y * 0.92))
	local sideW = math.clamp(cfg.SideBarWidth or 200, 150, 220)
	sideW = math.max(120, math.min(sideW, math.floor(W * 0.34)))
	local searchW = math.clamp(math.floor(W * 0.26), 110, 200)
	local rightReserve = searchW + 8 + 34 + 12 + 12

	local win = setmetatable({
		Tabs = {},
		Options = {},
		MinimizeKey = Enum.KeyCode.RightControl,
		Visible = true,
		Destroyed = false,
		_conns = {},
		_query = "",
	}, Window)
	local function connect(signal, fn)
		local c = signal:Connect(fn)
		win._conns[#win._conns + 1] = c
		return c
	end

	local gui = new("ScreenGui", {
		Name = "YinHub_UI",
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 100,
		IgnoreGuiInset = true,
	})
	parentGui(gui)

	-- shell = the draggable / scalable / hideable unit (shadow + window)
	local shell = new("Frame", {
		Name = "Root",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(W, H),
		BackgroundTransparency = 1,
		Parent = gui,
	})
	local scale = new("UIScale", { Scale = 1, Parent = shell })
	for i = 1, 4 do
		local grow = i * 8
		new("Frame", {
			Name = "Shadow" .. i,
			ZIndex = 1,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 6),
			Size = UDim2.new(1, grow, 1, grow),
			BackgroundColor3 = Color3.new(0, 0, 0),
			BackgroundTransparency = 0.92,
			BorderSizePixel = 0,
			Parent = shell,
		}, { corner(14 + grow / 2) })
	end
	local frameStroke = stroke(Color3.new(1, 1, 1), 3, 0)
	new("UIGradient", {
		Rotation = 90,
		Color = ColorSequence.new(rgb(158, 162, 176), rgb(78, 82, 96)),
		Parent = frameStroke,
	})
	local root = new("Frame", {
		Name = "Window",
		ZIndex = 2,
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Theme.Window,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Parent = shell,
	}, { corner(14), frameStroke })

	for _, g in ipairs({
		{ 0, 0, Tints.Green },
		{ 1, 0, Tints.Purple },
		{ 0, 1, Tints.Orange },
		{ 1, 1, Tints.Blue },
	}) do
		new("Frame", {
			Name = "Gem",
			ZIndex = 6,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(g[1], g[2]),
			Size = UDim2.fromOffset(16, 16),
			Rotation = 45,
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0,
			Parent = shell,
		}, { corner(3), gradient(g[3].Top, g[3].Bot, 90), stroke(g[3].Dark, 2, 0) })
	end
	win._cardW = W - sideW - 1 - 34
	win._rowW = sideW - 20
	if B.Studs then
		local studLayer = new("Frame", {
			Name = "Studs",
			ZIndex = 1,
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			Size = UDim2.fromScale(1, 1),
			Parent = root,
		})
		local step = math.max(36, math.ceil(math.sqrt((W * H) / 300)))
		fillStuds(studLayer, W, H, step, step - 6, 0.82, 0.975, false)
	end

	-- sidebar
	local sidebar = new("Frame", {
		Name = "Sidebar",
		ZIndex = 2,
		BackgroundTransparency = 1,
		Size = UDim2.new(0, sideW, 1, 0),
		Parent = root,
	})
	new("Frame", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, 0, 0, 0),
		Size = UDim2.new(0, 1, 1, 0),
		BackgroundColor3 = Theme.Stroke,
		BorderSizePixel = 0,
		Parent = sidebar,
	})

	local brand = new("Frame", {
		Name = "Brand",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 68),
		Parent = sidebar,
	})
	new("ImageLabel", {
		BackgroundColor3 = Theme.Card,
		Image = B.Icon,
		Size = UDim2.fromOffset(38, 38),
		Position = UDim2.fromOffset(14, 15),
		Parent = brand,
	}, { corner(10) })
	local subtitle = cfg.Subtitle or B.Subtitle
	local brandTitle = new("TextLabel", {
		BackgroundTransparency = 1,
		Text = B.Title,
		Font = Enum.Font.GothamBlack,
		TextSize = 17,
		TextColor3 = Theme.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Position = UDim2.fromOffset(60, subtitle and 15 or 0),
		Size = UDim2.new(1, -70, 0, subtitle and 18 or 68),
		Parent = brand,
	})
	textOutline(0.7).Parent = brandTitle
	if subtitle then
		new("TextLabel", {
			BackgroundTransparency = 1,
			Text = string.upper(tostring(subtitle)),
			Font = Enum.Font.GothamBold,
			TextSize = 10,
			TextColor3 = Theme.Sub,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Position = UDim2.fromOffset(60, 34),
			Size = UDim2.new(1, -70, 0, 14),
			Parent = brand,
		})
	end

	local scrollThickness = (cfg.ScrollBarEnabled == false) and 0 or 3
	local tabList = new("ScrollingFrame", {
		Name = "Tabs",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(0, 68),
		Size = UDim2.new(1, 0, 1, -142),
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = scrollThickness,
		ScrollBarImageColor3 = Theme.Scroll,
		Parent = sidebar,
	}, { listLayout(4), pad(4, 10, 4, 10) })

	-- profile / footer
	local lp = Players.LocalPlayer
	local profile = new("Frame", {
		Name = "Profile",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 10, 1, -10),
		Size = UDim2.new(1, -20, 0, 56),
		BackgroundColor3 = Theme.Card,
		BackgroundTransparency = 0.1,
		Parent = sidebar,
	}, { corner(12), stroke(Theme.Stroke) })
	local avatar = new("ImageLabel", {
		BackgroundColor3 = Theme.Off,
		Size = UDim2.fromOffset(34, 34),
		Position = UDim2.fromOffset(10, 11),
		Parent = profile,
	}, { corner("c"), stroke(Theme.PurpleMid, 1.5, 0.2) })
	new("TextLabel", {
		BackgroundTransparency = 1,
		Text = lp and lp.DisplayName or "Player",
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		TextColor3 = Theme.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Position = UDim2.fromOffset(54, 10),
		Size = UDim2.new(1, -62, 0, 16),
		Parent = profile,
	})
	local badge = new("Frame", {
		Position = UDim2.fromOffset(54, 30),
		Size = UDim2.fromOffset(0, 16),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		Parent = profile,
	}, { corner(8), gradient(Tints.Orange.Top, Tints.Orange.Bot, 90), pad(0, 8, 0, 8) })
	local badgeLabel = new("TextLabel", {
		BackgroundTransparency = 1,
		Text = B.Footer,
		Font = Enum.Font.GothamBlack,
		TextSize = 10,
		TextColor3 = Color3.new(1, 1, 1),
		Size = UDim2.fromOffset(0, 16),
		AutomaticSize = Enum.AutomaticSize.X,
		Parent = badge,
	})
	textOutline(0.55).Parent = badgeLabel
	if lp then
		task.spawn(function()
			local ok, img = pcall(function()
				return Players:GetUserThumbnailAsync(
					lp.UserId,
					Enum.ThumbnailType.HeadShot,
					Enum.ThumbnailSize.Size100x100
				)
			end)
			if ok and avatar.Parent then
				avatar.Image = img
			end
		end)
	end

	-- main area
	local main = new("Frame", {
		Name = "Main",
		ZIndex = 2,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(sideW + 1, 0),
		Size = UDim2.new(1, -(sideW + 1), 1, 0),
		Parent = root,
	})
	local header = new("Frame", {
		Name = "Header",
		Active = true,
		ClipsDescendants = true,
		Position = UDim2.fromOffset(10, 10),
		Size = UDim2.new(1, -20, 0, 56),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		Parent = main,
	}, {
		corner(12),
		stroke(Tints.Purple.Dark, 3, 0),
		new("UIGradient", {
			Rotation = 12,
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Theme.PurpleTop),
				ColorSequenceKeypoint.new(0.55, Theme.PurpleMid),
				ColorSequenceKeypoint.new(1, rgb(124, 48, 206)),
			}),
		}),
	})
	new("Frame", {
		Name = "Bevel",
		Position = UDim2.fromOffset(3, 3),
		Size = UDim2.new(1, -6, 1, -6),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = header,
	}, { corner(9), stroke(Theme.PurpleLine, 1.5, 0.5) })
	-- soft diagonal sheen stripes
	new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.58, 0.5),
		Size = UDim2.fromOffset(28, 140),
		Rotation = 22,
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.93,
		BorderSizePixel = 0,
		Parent = header,
	})
	new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.66, 0.5),
		Size = UDim2.fromOffset(10, 140),
		Rotation = 22,
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.95,
		BorderSizePixel = 0,
		Parent = header,
	})
	new("Frame", {
		Position = UDim2.fromOffset(12, 1),
		Size = UDim2.new(1, -24, 0, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.7,
		BorderSizePixel = 0,
		Parent = header,
	})
	local pageTitle = new("TextLabel", {
		BackgroundTransparency = 1,
		Text = "",
		Font = Enum.Font.GothamBlack,
		TextSize = 19,
		TextColor3 = Theme.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		RichText = true,
		Position = UDim2.fromOffset(16, 0),
		Size = UDim2.new(1, -(rightReserve + 20), 0, 56),
		Parent = header,
	})
	textOutline(0.55).Parent = pageTitle
	local pageSub = new("TextLabel", {
		BackgroundTransparency = 1,
		Text = "",
		Visible = false,
		Font = Enum.Font.GothamMedium,
		TextSize = 12,
		TextColor3 = rgb(238, 222, 255),
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Position = UDim2.fromOffset(16, 30),
		Size = UDim2.new(1, -(rightReserve + 20), 0, 16),
		Parent = header,
	})

	local minBtn = new("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -12, 0.5, 0),
		Size = UDim2.fromOffset(34, 34),
		BackgroundColor3 = Color3.new(1, 1, 1),
		Text = "",
		AutoButtonColor = false,
		Parent = header,
	}, { corner(9), stroke(Tints.Blue.Line, 1, 0.3), gradient(Tints.Blue.Top, Tints.Blue.Bot, 90) })
	local minIcon = makeIcon(minBtn, "minimize", Color3.new(1, 1, 1), 18)
	minIcon.Frame.AnchorPoint = Vector2.new(0.5, 0.5)
	minIcon.Frame.Position = UDim2.fromScale(0.5, 0.5)
	minBtn.MouseEnter:Connect(function()
		tween(minBtn, 0.12, { BackgroundTransparency = 0.15 })
	end)
	minBtn.MouseLeave:Connect(function()
		tween(minBtn, 0.12, { BackgroundTransparency = 0 })
	end)

	local searchBox = new("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -54, 0.5, 0),
		Size = UDim2.fromOffset(searchW, 34),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 0.55,
		Parent = header,
	}, { corner(9), stroke(Color3.new(1, 1, 1), 1, 0.78) })
	local searchIcon = makeIcon(searchBox, "search", rgb(238, 222, 255), 16)
	searchIcon.Frame.Position = UDim2.new(0, 10, 0.5, -8)
	local searchInput = new("TextBox", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(32, 0),
		Size = UDim2.new(1, -40, 1, 0),
		Font = Enum.Font.GothamMedium,
		TextSize = 13,
		TextColor3 = Theme.Text,
		PlaceholderText = "Search",
		PlaceholderColor3 = rgb(214, 190, 245),
		ClearTextOnFocus = false,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = "",
		Parent = searchBox,
	})

	local pages = new("Frame", {
		Name = "Pages",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, 76),
		Size = UDim2.new(1, 0, 1, -76),
		ClipsDescendants = true,
		Parent = main,
	})

	win.Gui, win.Root = gui, shell
	win._scale = scale
	win._ui = {
		tabList = tabList,
		pages = pages,
		pageTitle = pageTitle,
		pageSub = pageSub,
		rightReserve = rightReserve,
		scrollThickness = scrollThickness,
	}

	if B.Nav ~= false then
		local holder = new("Frame", {
			Name = "NavPill",
			ZIndex = 5,
			AnchorPoint = Vector2.new(0.5, 1),
			Position = UDim2.new(0.5, 0, 1, -14),
			Size = UDim2.fromOffset(90, 66),
			BackgroundTransparency = 1,
			Visible = false,
			Parent = gui,
		})
		new("Frame", {
			Name = "Shadow",
			ZIndex = 1,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 5),
			Size = UDim2.new(1, 10, 1, 10),
			BackgroundColor3 = Color3.new(0, 0, 0),
			BackgroundTransparency = 0.75,
			BorderSizePixel = 0,
			Parent = holder,
		}, { corner("c") })
		local pill = new("Frame", {
			Name = "Pill",
			ZIndex = 2,
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = rgb(24, 28, 38),
			BackgroundTransparency = 0.15,
			BorderSizePixel = 0,
			Parent = holder,
		}, { corner("c"), stroke(Color3.new(1, 1, 1), 1, 0.82) })
		local scroll = new("ScrollingFrame", {
			Name = "Chips",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.fromScale(1, 1),
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.X,
			ScrollingDirection = Enum.ScrollingDirection.X,
			ScrollBarThickness = 0,
			Parent = pill,
		}, {
			listLayout(8, {
				FillDirection = Enum.FillDirection.Horizontal,
				VerticalAlignment = Enum.VerticalAlignment.Center,
			}),
			pad(0, 16, 0, 16),
		})
		local tip = new("Frame", {
			Name = "NavTip",
			ZIndex = 8,
			AnchorPoint = Vector2.new(0.5, 1),
			Visible = false,
			Size = UDim2.fromOffset(0, 26),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundColor3 = rgb(18, 20, 28),
			BackgroundTransparency = 0.08,
			BorderSizePixel = 0,
			Parent = gui,
		}, { corner(8), stroke(Color3.new(1, 1, 1), 1, 0.8), pad(0, 10, 0, 10) })
		local tipLbl = new("TextLabel", {
			BackgroundTransparency = 1,
			Size = UDim2.new(0, 0, 1, 0),
			AutomaticSize = Enum.AutomaticSize.X,
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextColor3 = Theme.Text,
			Text = "",
			Parent = tip,
		})
		win._nav = {
			holder = holder,
			scroll = scroll,
			tip = tip,
			tipLbl = tipLbl,
			count = 0,
			maxW = math.max(120, math.floor(vp.X * 0.92)),
		}
	end

	-- interaction
	connect(minBtn.MouseButton1Click, function()
		win:SetVisible(false)
	end)
	connect(searchInput:GetPropertyChangedSignal("Text"), function()
		local trimmed = searchInput.Text:gsub("^%s+", ""):gsub("%s+$", "")
		win._query = plain(trimmed)
		if win.Current then
			win.Current:_applyFilter()
		end
	end)
	connect(UserInputService.InputBegan, function(input, processed)
		if processed or win.Destroyed then
			return
		end
		if input.KeyCode == win.MinimizeKey then
			win:ToggleVisible()
		end
	end)

	local dragging, dragStart, startPos = false, nil, nil
	connect(header.InputBegan, function(input)
		if
			input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch
		then
			dragging, dragStart, startPos = true, input.Position, shell.Position
		end
	end)
	connect(UserInputService.InputChanged, function(input)
		if
			dragging
			and (
				input.UserInputType == Enum.UserInputType.MouseMovement
				or input.UserInputType == Enum.UserInputType.Touch
			)
		then
			local d = input.Position - dragStart
			shell.Position =
				UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
	connect(UserInputService.InputEnded, function(input)
		if
			input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch
		then
			dragging = false
		end
	end)

	env.__YinUI_Window = win
	return win
end

return Lib
