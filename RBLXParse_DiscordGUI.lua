-- // RBLXParse_DiscordGUI.lua  v4
-- // "Download Now" · centred RBLXPARSE pill (no dot) · animated terminal
-- // GitHub + Discord icon buttons · banner-matched aesthetic
-- // LocalScript → StarterPlayerScripts or StarterGui

local Players      = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService   = game:GetService("RunService")

local Player    = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local DISCORD_LINK = "https://discord.gg/yBVfAqVFeD"
local GITHUB_LINK  = "https://github.com/slovichenia/rblxparser"
local LOGO_ID      = "rbxassetid://87874577565315"
local GITHUB_ID    = "rbxassetid://131572604927592"
local DISCORD_ID   = "rbxassetid://16584754883"

local RED      = Color3.fromRGB(220, 30,  30)
local RED_DIM  = Color3.fromRGB(150, 12,  12)
local RED_GLOW = Color3.fromRGB(255, 68,  68)
local BG       = Color3.fromRGB(8,   8,   8)
local WHITE    = Color3.fromRGB(240, 240, 255)
local DIM      = Color3.fromRGB(85,  80,  85)
local GRN      = Color3.fromRGB(78,  201, 176)  -- terminal green
local YEL      = Color3.fromRGB(220, 220, 170)  -- terminal yellow

if PlayerGui:FindFirstChild("RBLXParseUI") then
	PlayerGui:FindFirstChild("RBLXParseUI"):Destroy()
end

-- ─────────────────────────────────────────────────────────────
-- HELPERS
-- ─────────────────────────────────────────────────────────────
local function corner(p, r)
	local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, r or 4); c.Parent = p
end
local function stroke(p, col, thick)
	local s = Instance.new("UIStroke")
	s.Color = col or RED; s.Thickness = thick or 1.2
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; s.Parent = p
end
local function grad(p, c0, c1, rot)
	local g = Instance.new("UIGradient"); g.Color = ColorSequence.new(c0,c1); g.Rotation = rot or 180; g.Parent = p
end
local function frame(parent, props)
	local f = Instance.new("Frame"); f.BorderSizePixel = 0
	for k,v in pairs(props) do f[k]=v end; f.Parent = parent; return f
end
local function lbl(parent, props)
	local t = Instance.new("TextLabel")
	t.BorderSizePixel = 0
	for k,v in pairs(props) do t[k]=v end
	t.BackgroundTransparency = 1  -- always LAST so props can't override it
	t.Parent = parent
	return t
end
local function btn(parent, props)
	local b = Instance.new("TextButton"); b.BorderSizePixel=0; b.AutoButtonColor=false
	for k,v in pairs(props) do b[k]=v end; b.Parent = parent; return b
end
local function imgbtn(parent, props)
	local b = Instance.new("ImageButton"); b.BorderSizePixel=0; b.AutoButtonColor=false
	b.BackgroundColor3 = Color3.fromRGB(14,10,10)
	for k,v in pairs(props) do b[k]=v end; b.Parent = parent; return b
end

-- ─────────────────────────────────────────────────────────────
-- SCREENGUI
-- ─────────────────────────────────────────────────────────────
local Gui = Instance.new("ScreenGui")
Gui.Name="RBLXParseUI"; Gui.ResetOnSpawn=false
Gui.IgnoreGuiInset=true; Gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
Gui.Parent=PlayerGui

local Backdrop = frame(Gui, {
	Size=UDim2.new(1,0,1,0), BackgroundColor3=BG,
	BackgroundTransparency=0.30, ZIndex=1,
})

-- ─────────────────────────────────────────────────────────────
-- CARD  (380 × 580 — taller to fit terminal)
-- ─────────────────────────────────────────────────────────────
local Card = frame(Gui, {
	Size=UDim2.new(0,380,0,580),
	AnchorPoint=Vector2.new(0.5,0.5),
	Position=UDim2.new(0.5,0,1.6,0),
	BackgroundColor3=BG, ClipsDescendants=false, ZIndex=2,
})
corner(Card, 4)
stroke(Card, RED, 1.5)
grad(Card, Color3.fromRGB(14,10,10), Color3.fromRGB(5,5,5), 160)

-- GRID
local GC = frame(Card, { Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, ClipsDescendants=true, ZIndex=3 })
for i=1,10 do frame(GC, { Size=UDim2.new(1,0,0,1), Position=UDim2.new(0,0,i/10,0), BackgroundColor3=RED, BackgroundTransparency=0.93, ZIndex=3 }) end
for i=1,7  do frame(GC, { Size=UDim2.new(0,1,1,0), Position=UDim2.new(i/7,0,0,0),  BackgroundColor3=RED, BackgroundTransparency=0.93, ZIndex=3 }) end

-- TOP BAR
local TB = frame(Card, { Size=UDim2.new(1,0,0,2), Position=UDim2.new(0,0,0,0), BackgroundColor3=RED, ZIndex=12 })
grad(TB, Color3.fromRGB(60,0,0), RED_GLOW, 0)

-- BOTTOM BAR
frame(Card, { Size=UDim2.new(1,0,0,1), AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,0,1,0), BackgroundColor3=RED, BackgroundTransparency=0.55, ZIndex=12 })

-- CORNER BRACKETS
local function bracket(ax,ay,px,py)
	local SZ=20
	frame(Card,{Size=UDim2.new(0,SZ,0,2),AnchorPoint=Vector2.new(ax,ay),Position=UDim2.new(px,0,py,0),BackgroundColor3=RED,ZIndex=14})
	frame(Card,{Size=UDim2.new(0,2,0,SZ),AnchorPoint=Vector2.new(ax,ay),Position=UDim2.new(px,0,py,0),BackgroundColor3=RED,ZIndex=14})
end
bracket(0,0,0,0) bracket(1,0,1,0) bracket(0,1,0,1) bracket(1,1,1,1)

-- ─────────────────────────────────────────────────────────────
-- SCENE  (210px, logo + rings)
-- ─────────────────────────────────────────────────────────────
local Scene = frame(Card, {
	Size=UDim2.new(1,0,0,210), Position=UDim2.new(0,0,0,0),
	BackgroundColor3=Color3.fromRGB(6,5,5), ClipsDescendants=true, ZIndex=4,
})
corner(Scene, 4)
grad(Scene, Color3.fromRGB(14,7,7), Color3.fromRGB(4,4,4), 180)

local Glow = frame(Scene, { Size=UDim2.new(0,300,0,300), AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0.5,0,0.5,0), BackgroundColor3=Color3.fromRGB(210,20,20), BackgroundTransparency=0.78, ZIndex=4 })
corner(Glow,150)

frame(Scene,{Size=UDim2.new(0,2,2,0),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,-18,0.5,0),BackgroundColor3=RED,BackgroundTransparency=0.40,Rotation=15,ZIndex=5})
frame(Scene,{Size=UDim2.new(0,1,2,0),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,-4,0.5,0), BackgroundColor3=RED,BackgroundTransparency=0.65,Rotation=15,ZIndex=5})

for i=0,28 do frame(Scene,{Size=UDim2.new(1,0,0,1),Position=UDim2.new(0,0,i/28,0),BackgroundColor3=Color3.fromRGB(0,0,0),BackgroundTransparency=0.82,ZIndex=9}) end

local Ring2 = frame(Scene,{Size=UDim2.new(0,156,0,156),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,-4),BackgroundTransparency=1,ZIndex=6})
corner(Ring2,78); stroke(Ring2,Color3.fromRGB(100,10,10),1)

local Ring1 = frame(Scene,{Size=UDim2.new(0,130,0,130),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,-4),BackgroundTransparency=1,ZIndex=6})
corner(Ring1,65); stroke(Ring1,Color3.fromRGB(170,18,18),1)

local RingDot = frame(Ring1,{Size=UDim2.new(0,7,0,7),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0,0),BackgroundColor3=RED_GLOW,ZIndex=7})
corner(RingDot,4)

local Hex = frame(Scene,{Size=UDim2.new(0,110,0,110),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,-4),BackgroundColor3=RED,BackgroundTransparency=0.94,Rotation=45,ZIndex=5})
corner(Hex,8); stroke(Hex,Color3.fromRGB(180,20,20),1)

local LogoImg = Instance.new("ImageLabel")
LogoImg.Size=UDim2.new(0,92,0,92); LogoImg.AnchorPoint=Vector2.new(0.5,0.5)
LogoImg.Position=UDim2.new(0.5,0,0.5,-4); LogoImg.BackgroundTransparency=1
LogoImg.Image=LOGO_ID; LogoImg.ScaleType=Enum.ScaleType.Fit; LogoImg.ZIndex=8
LogoImg.Parent=Scene

lbl(Scene,{
	Size=UDim2.new(1,0,0,16), AnchorPoint=Vector2.new(0.5,1),
	Position=UDim2.new(0.5,0,1,-8),
	Text="ROBLOX SCRIPT EXTRACTOR",
	Font=Enum.Font.GothamBold, TextSize=10,
	TextColor3=RED, TextXAlignment=Enum.TextXAlignment.Center, ZIndex=10,
})

local SF = frame(Scene,{Size=UDim2.new(1,0,0,52),AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),BackgroundColor3=BG,ZIndex=10})
do local fg=Instance.new("UIGradient"); fg.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0)}); fg.Rotation=90; fg.Parent=SF end

-- ─────────────────────────────────────────────────────────────
-- DIVIDER
-- ─────────────────────────────────────────────────────────────
frame(Card,{Size=UDim2.new(0,340,0,1),AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,215),BackgroundColor3=RED,BackgroundTransparency=0.55,ZIndex=5})

-- ─────────────────────────────────────────────────────────────
-- TAG PILL
-- ─────────────────────────────────────────────────────────────
local TagPill = frame(Card,{
	Size=UDim2.new(0,130,0,26), AnchorPoint=Vector2.new(0.5,0),
	Position=UDim2.new(0.5,0,0,222),
	BackgroundColor3=RED, BackgroundTransparency=0.86, ZIndex=5,
})
corner(TagPill,2); stroke(TagPill,RED_DIM,1)

lbl(TagPill,{
	Size=UDim2.new(1,0,1,0),
	Text="RBLXPARSE",
	Font=Enum.Font.GothamSemibold, TextSize=11,
	TextColor3=Color3.fromRGB(255,90,90),
	TextXAlignment=Enum.TextXAlignment.Center, ZIndex=6,
})

-- ─────────────────────────────────────────────────────────────
-- HEADING
-- ─────────────────────────────────────────────────────────────
-- heading
local HeadingLbl = Instance.new("TextLabel")
HeadingLbl.Size = UDim2.new(1,-40,0,36)
HeadingLbl.AnchorPoint = Vector2.new(0.5,0)
HeadingLbl.Position = UDim2.new(0.5,0,0,254)
HeadingLbl.BackgroundTransparency = 1
HeadingLbl.BorderSizePixel = 0
HeadingLbl.Text = "Download Now"
HeadingLbl.Font = Enum.Font.GothamBlack
HeadingLbl.TextSize = 27
HeadingLbl.TextColor3 = WHITE
HeadingLbl.TextXAlignment = Enum.TextXAlignment.Center
HeadingLbl.ZIndex = 5
HeadingLbl.Parent = Card

-- github link
local GithubLinkLbl = Instance.new("TextLabel")
GithubLinkLbl.Size = UDim2.new(1,-60,0,16)
GithubLinkLbl.AnchorPoint = Vector2.new(0.5,0)
GithubLinkLbl.Position = UDim2.new(0.5,0,0,292)
GithubLinkLbl.BackgroundTransparency = 1
GithubLinkLbl.BorderSizePixel = 0
GithubLinkLbl.Text = "> github.com/slovichenia/rblxparser"
GithubLinkLbl.Font = Enum.Font.Code
GithubLinkLbl.TextSize = 10
GithubLinkLbl.TextColor3 = RED_DIM
GithubLinkLbl.TextXAlignment = Enum.TextXAlignment.Center
GithubLinkLbl.ZIndex = 5
GithubLinkLbl.Parent = Card

-- descriptor
local DescLabel = Instance.new("TextLabel")
DescLabel.Size = UDim2.new(0,180,0,14)
DescLabel.AnchorPoint = Vector2.new(0.5,0)
DescLabel.Position = UDim2.new(0.5,0,0,310)
DescLabel.BackgroundTransparency = 1
DescLabel.BorderSizePixel = 0
DescLabel.Text = "Updates · Support · Releases"
DescLabel.Font = Enum.Font.Gotham
DescLabel.TextSize = 10
DescLabel.TextColor3 = DIM
DescLabel.TextXAlignment = Enum.TextXAlignment.Center
DescLabel.ZIndex = 5
DescLabel.Parent = Card

-- ─────────────────────────────────────────────────────────────
-- ICON BUTTONS  (Discord left · GitHub right, centred)
-- ─────────────────────────────────────────────────────────────
local BTN_SIZE = 52
local BTN_GAP  = 14
local BTN_Y    = 330

local DiscordBtn = imgbtn(Card,{
	Size=UDim2.new(0,BTN_SIZE,0,BTN_SIZE),
	AnchorPoint=Vector2.new(0.5,0),
	Position=UDim2.new(0.5,-(BTN_SIZE/2+BTN_GAP/2),0,BTN_Y),
	Image=DISCORD_ID, ImageColor3=Color3.fromRGB(200,200,255),
	ScaleType=Enum.ScaleType.Fit, ZIndex=6,
})
corner(DiscordBtn,4); stroke(DiscordBtn,RED_DIM,1)

local GithubBtn = imgbtn(Card,{
	Size=UDim2.new(0,BTN_SIZE,0,BTN_SIZE),
	AnchorPoint=Vector2.new(0.5,0),
	Position=UDim2.new(0.5,(BTN_SIZE/2+BTN_GAP/2),0,BTN_Y),
	Image=GITHUB_ID, ImageColor3=Color3.fromRGB(220,220,220),
	ScaleType=Enum.ScaleType.Fit, ZIndex=6,
})
corner(GithubBtn,4); stroke(GithubBtn,RED_DIM,1)

lbl(Card,{Size=UDim2.new(0,BTN_SIZE+10,0,14),AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,-(BTN_SIZE/2+BTN_GAP/2),0,BTN_Y+BTN_SIZE+5),BackgroundTransparency=1,Text="DISCORD",Font=Enum.Font.GothamBold,TextSize=9,TextColor3=Color3.fromRGB(160,155,160),TextXAlignment=Enum.TextXAlignment.Center,ZIndex=5})
lbl(Card,{Size=UDim2.new(0,BTN_SIZE+10,0,14),AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,(BTN_SIZE/2+BTN_GAP/2),0,BTN_Y+BTN_SIZE+5),BackgroundTransparency=1,Text="GITHUB",Font=Enum.Font.GothamBold,TextSize=9,TextColor3=Color3.fromRGB(160,155,160),TextXAlignment=Enum.TextXAlignment.Center,ZIndex=5})

-- ─────────────────────────────────────────────────────────────
-- TERMINAL BLOCK  (animated, visual only — no random rect)
-- ─────────────────────────────────────────────────────────────
local TERM_Y = BTN_Y + BTN_SIZE + 22

local Term = frame(Card,{
	Size=UDim2.new(1,-28,0,118),
	AnchorPoint=Vector2.new(0.5,0),
	Position=UDim2.new(0.5,0,0,TERM_Y),
	BackgroundColor3=Color3.fromRGB(5,5,5),
	ZIndex=6,
})
corner(Term,4)
stroke(Term,Color3.fromRGB(160,15,15),1)

-- left red accent bar
frame(Term,{Size=UDim2.new(0,2,1,-8),Position=UDim2.new(0,0,0,4),BackgroundColor3=RED,ZIndex=7})

-- title bar
local TitleBar = frame(Term,{
	Size=UDim2.new(1,0,0,20), Position=UDim2.new(0,0,0,0),
	BackgroundColor3=Color3.fromRGB(12,6,6), ZIndex=7,
})
corner(TitleBar,4)
for i,col in ipairs({Color3.fromRGB(180,20,20),Color3.fromRGB(160,90,10),Color3.fromRGB(15,130,15)}) do
	local d=frame(TitleBar,{Size=UDim2.new(0,6,0,6),AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,6+(i-1)*10,0.5,0),BackgroundColor3=col,ZIndex=8})
	corner(d,3)
end
lbl(TitleBar,{Size=UDim2.new(1,-60,1,0),AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,10,0,0),Text="rblxparse — terminal",Font=Enum.Font.Code,TextSize=9,TextColor3=Color3.fromRGB(90,60,60),TextXAlignment=Enum.TextXAlignment.Center,ZIndex=8})

-- terminal scrolling container
local LINE_H    = 13
local MAX_LINES = 200  -- history kept in scroll

local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Size                = UDim2.new(1,-14,1,-24)
ScrollFrame.Position            = UDim2.new(0,10,0,22)
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.BorderSizePixel     = 0
ScrollFrame.ScrollBarThickness  = 3
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(180,20,20)
ScrollFrame.CanvasSize          = UDim2.new(0,0,0,0)
ScrollFrame.ClipsDescendants    = true
ScrollFrame.ZIndex              = 7
ScrollFrame.Parent              = Term

local LineLayout = Instance.new("UIListLayout")
LineLayout.SortOrder     = Enum.SortOrder.LayoutOrder
LineLayout.Padding       = UDim.new(0,0)
LineLayout.Parent        = ScrollFrame

-- auto-resize canvas as lines are added
LineLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	ScrollFrame.CanvasSize = UDim2.new(0,0,0,LineLayout.AbsoluteContentSize.Y)
end)

-- cursor label lives inside scroll too
local CursorLbl = Instance.new("TextLabel")
CursorLbl.Size              = UDim2.new(1,0,0,LINE_H)
CursorLbl.BackgroundTransparency = 1
CursorLbl.BorderSizePixel   = 0
CursorLbl.Text              = ""
CursorLbl.Font              = Enum.Font.Code
CursorLbl.TextSize          = 10
CursorLbl.TextColor3        = RED
CursorLbl.TextXAlignment    = Enum.TextXAlignment.Left
CursorLbl.ZIndex            = 9
CursorLbl.LayoutOrder       = 99999
CursorLbl.Parent            = ScrollFrame

local lineCount = 0

local function scrollToBottom()
	local ch = LineLayout.AbsoluteContentSize.Y
	local fh = ScrollFrame.AbsoluteSize.Y
	if ch > fh then
		ScrollFrame.CanvasPosition = Vector2.new(0, ch - fh)
	end
end

local visLines = {}

-- ── terminal script: each entry is {delay, text, color, typeSpeed}
-- typeSpeed = seconds per character (nil = instant flash)
local SCRIPT = {
	-- user types command
	{0.0,  "> rblxparse extract game.rbxlx", RED,                           0.045},
	-- parser output: instant lines with small gaps
	{0.05, "  [*] loading game.rbxlx ...",    Color3.fromRGB(90,80,80),     0.025},
	{0.4,  "  [*] parsing XML tree ...",       Color3.fromRGB(90,80,80),     0.025},
	{0.6,  "  [+] found 3 services",           Color3.fromRGB(110,100,80),   0.02},
	{0.3,  "  [+] found 47 scripts total",     Color3.fromRGB(110,100,80),   0.02},
	{0.25, "  extracting ...",                  Color3.fromRGB(75,70,75),     nil},
	{0.5,  "  ✓ LocalScript    [31] written",  GRN,                          0.018},
	{0.2,  "  ✓ ModuleScript   [12] written",  GRN,                          0.018},
	{0.2,  "  ✓ Script         [4]  written",  GRN,                          0.018},
	{0.3,  "  done in 0.41s — 47 files OK",    YEL,                          0.02},
	{0.4,  "> _",                               RED,                          nil},
}

-- track which visible lines are showing (ring buffer style)
local visLines  = {}   -- {text, color} shown so far
local lineCount = 0

-- ─────────────────────────────────────────────────────────────
-- CLOSE BUTTON
-- ─────────────────────────────────────────────────────────────
local CloseBtn = btn(Card,{
	Size=UDim2.new(0,26,0,26), AnchorPoint=Vector2.new(1,0),
	Position=UDim2.new(1,-10,0,10),
	BackgroundColor3=Color3.fromRGB(18,12,12),
	Text="×", Font=Enum.Font.Gotham, TextSize=16,
	TextColor3=Color3.fromRGB(160,45,45), ZIndex=15,
})
corner(CloseBtn,3); stroke(CloseBtn,Color3.fromRGB(120,10,10),1)

-- ─────────────────────────────────────────────────────────────
-- TOAST  — invisible by default, only shown on click
-- (positioned ABOVE icon buttons, never overlaps them)
-- ─────────────────────────────────────────────────────────────
local TOAST_Y_SHOW = BTN_Y - 40

local Toast = frame(Gui,{
	Name="Toast",
	Size=UDim2.new(0,250,0,30),
	AnchorPoint=Vector2.new(0.5,1),
	Position=UDim2.new(2,0,2,0),   -- way off screen, completely invisible
	BackgroundColor3=Color3.fromRGB(10,6,6),
	BackgroundTransparency=1,
	ZIndex=20,
})
corner(Toast,3); stroke(Toast,RED,1)

local ToastText = lbl(Toast,{
	Size=UDim2.new(1,0,1,0),
	Text="✓  Copied!",
	Font=Enum.Font.Code, TextSize=12,
	TextColor3=RED_GLOW, TextTransparency=1,   -- invisible text too
	TextXAlignment=Enum.TextXAlignment.Center, ZIndex=11,
})

-- ─────────────────────────────────────────────────────────────
-- ANIMATIONS — rings + logo float
-- ─────────────────────────────────────────────────────────────
local t0 = 0
local floatBase = LogoImg.Position

RunService.RenderStepped:Connect(function(dt)
	t0 = t0 + dt
	Ring1.Rotation =  (t0 * 36) % 360
	Ring2.Rotation = -(t0 * 20) % 360
	LogoImg.Position = UDim2.new(
		floatBase.X.Scale, floatBase.X.Offset,
		floatBase.Y.Scale, floatBase.Y.Offset + math.sin(t0 * 2.09) * 5
	)
end)

-- ─────────────────────────────────────────────────────────────
-- ENTRANCE
-- ─────────────────────────────────────────────────────────────
task.wait(0.05)
TweenService:Create(Card, TweenInfo.new(0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
	Position = UDim2.new(0.5,0,0.5,0),
}):Play()

-- ─────────────────────────────────────────────────────────────
-- DRAG TO MOVE  (drag from Scene / top area)
-- ─────────────────────────────────────────────────────────────
local dragging    = false
local dragStart   = nil
local startPos    = nil

local function updateDrag(input)
	local delta = input.Position - dragStart
	Card.Position = UDim2.new(
		startPos.X.Scale, startPos.X.Offset + delta.X,
		startPos.Y.Scale, startPos.Y.Offset + delta.Y
	)
end

Scene.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		dragging  = true
		dragStart = input.Position
		startPos  = Card.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

Scene.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch) then
		updateDrag(input)
	end
end)

-- ─────────────────────────────────────────────────────────────
-- TERMINAL — char-by-char typing engine, scrollable, loops forever
-- ─────────────────────────────────────────────────────────────

local function newLine(text, col, order)
	local l = Instance.new("TextLabel")
	l.Size                 = UDim2.new(1,0,0,LINE_H)
	l.BackgroundTransparency = 1
	l.BorderSizePixel      = 0
	l.Text                 = text
	l.Font                 = Enum.Font.Code
	l.TextSize             = 10
	l.TextColor3           = col or Color3.fromRGB(200,200,200)
	l.TextXAlignment       = Enum.TextXAlignment.Left
	l.ZIndex               = 8
	l.LayoutOrder          = order or 0
	l.Parent               = ScrollFrame
	return l
end

local commitCount = 0

-- push a completed line as a permanent label
local function pushLine(text, col)
	commitCount = commitCount + 1
	CursorLbl.LayoutOrder = commitCount + 1  -- keep cursor after all lines
	newLine(text, col, commitCount)
	scrollToBottom()
end

-- type a line char by char into CursorLbl, then commit as permanent label
local function typeLine(text, col, charDelay, callback)
	CursorLbl.TextColor3 = col
	CursorLbl.Text = ""
	local i = 0
	local function typeNext()
		i = i + 1
		if i <= #text then
			CursorLbl.Text = string.sub(text, 1, i)
			scrollToBottom()
			task.delay(charDelay or 0.04, typeNext)
		else
			CursorLbl.Text = ""
			pushLine(text, col)
			if callback then callback() end
		end
	end
	typeNext()
end

local function flashLine(text, col, callback)
	pushLine(text, col)
	if callback then callback() end
end

local function runTerminal()
	-- clear old lines but keep ScrollFrame
	for _, ch in ipairs(ScrollFrame:GetChildren()) do
		if ch:IsA("TextLabel") and ch ~= CursorLbl then ch:Destroy() end
	end
	commitCount = 0
	CursorLbl.Text = ""
	CursorLbl.LayoutOrder = 1
	ScrollFrame.CanvasPosition = Vector2.new(0,0)

	local function runStep(idx)
		if idx > #SCRIPT then
			task.delay(2.5, runTerminal)
			return
		end
		local entry = SCRIPT[idx]
		local gap, text, col, spd = entry[1], entry[2], entry[3], entry[4]
		task.delay(gap, function()
			local function next() runStep(idx + 1) end
			if spd then typeLine(text, col, spd, next)
			else        flashLine(text, col, next) end
		end)
	end

	-- blinking cursor
	local blinkConn
	blinkConn = RunService.RenderStepped:Connect(function()
		if not CursorLbl.Parent then blinkConn:Disconnect(); return end
		CursorLbl.Text       = math.floor(tick() * 1.4) % 2 == 0 and ">" or "> _"
		CursorLbl.TextColor3 = RED
	end)

	runStep(1)
end

task.delay(0.8, function()
	runTerminal()
end)

-- ─────────────────────────────────────────────────────────────
-- HOVER
-- ─────────────────────────────────────────────────────────────
local function iconHoverOn(b)
	TweenService:Create(b, TweenInfo.new(0.15), { BackgroundColor3=Color3.fromRGB(40,12,12) }):Play()
end
local function iconHoverOff(b)
	TweenService:Create(b, TweenInfo.new(0.15), { BackgroundColor3=Color3.fromRGB(14,10,10) }):Play()
end

DiscordBtn.MouseEnter:Connect(function() iconHoverOn(DiscordBtn) end)
DiscordBtn.MouseLeave:Connect(function() iconHoverOff(DiscordBtn) end)
GithubBtn.MouseEnter:Connect(function()  iconHoverOn(GithubBtn)  end)
GithubBtn.MouseLeave:Connect(function()  iconHoverOff(GithubBtn) end)

CloseBtn.MouseEnter:Connect(function()
	TweenService:Create(CloseBtn,TweenInfo.new(0.14),{BackgroundColor3=Color3.fromRGB(190,18,18),TextColor3=Color3.fromRGB(255,255,255)}):Play()
end)
CloseBtn.MouseLeave:Connect(function()
	TweenService:Create(CloseBtn,TweenInfo.new(0.14),{BackgroundColor3=Color3.fromRGB(18,12,12),TextColor3=Color3.fromRGB(160,45,45)}):Play()
end)

-- ─────────────────────────────────────────────────────────────
-- TOAST HELPER
-- ─────────────────────────────────────────────────────────────
local toastActive = false
local function showToast(msg)
	if toastActive then return end
	toastActive = true
	ToastText.Text = msg
	-- position toast on screen above the buttons using Card's absolute position
	local cardAbs = Card.AbsolutePosition
	local showY   = cardAbs.Y + TOAST_Y_SHOW
	local showX   = cardAbs.X + Card.AbsoluteSize.X / 2
	Toast.BackgroundTransparency = 1
	ToastText.TextTransparency   = 1
	Toast.Position = UDim2.new(0, showX, 0, showY + 10)
	TweenService:Create(Toast,TweenInfo.new(0.32,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{BackgroundTransparency=0.08,Position=UDim2.new(0,showX,0,showY)}):Play()
	TweenService:Create(ToastText,TweenInfo.new(0.28),{TextTransparency=0}):Play()
	task.delay(2.2, function()
		TweenService:Create(Toast,TweenInfo.new(0.24,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{BackgroundTransparency=1,Position=UDim2.new(0,showX,0,showY+10)}):Play()
		TweenService:Create(ToastText,TweenInfo.new(0.2),{TextTransparency=1}):Play()
		task.delay(0.3, function()
			Toast.Position = UDim2.new(2,0,2,0)  -- park off screen
			toastActive = false
		end)
	end)
end

-- ─────────────────────────────────────────────────────────────
-- CLICK SOUND
-- ─────────────────────────────────────────────────────────────
local ClickSound = Instance.new("Sound")
ClickSound.SoundId = "rbxassetid://135244211779631"
ClickSound.Volume  = 0.6
ClickSound.Parent  = PlayerGui

local function playClick()
	ClickSound:Stop()
	ClickSound:Play()
end

-- ─────────────────────────────────────────────────────────────
-- SQUISH
-- ─────────────────────────────────────────────────────────────
local normalIconSize = UDim2.new(0,BTN_SIZE,0,BTN_SIZE)
local function squish(b)
	TweenService:Create(b,TweenInfo.new(0.08),{Size=UDim2.new(0,BTN_SIZE-6,0,BTN_SIZE-6)}):Play()
	task.delay(0.1,function()
		TweenService:Create(b,TweenInfo.new(0.22,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=normalIconSize}):Play()
	end)
end

-- ─────────────────────────────────────────────────────────────
-- CLICKS
-- ─────────────────────────────────────────────────────────────
DiscordBtn.MouseButton1Click:Connect(function()
	playClick()
	squish(DiscordBtn)
	pcall(function() setclipboard(DISCORD_LINK) end)
	showToast("✓  Discord link copied!")
end)

GithubBtn.MouseButton1Click:Connect(function()
	playClick()
	squish(GithubBtn)
	pcall(function() setclipboard(GITHUB_LINK) end)
	showToast("✓  GitHub link copied!")
end)

CloseBtn.MouseButton1Click:Connect(function()
	playClick()
	TweenService:Create(Card,TweenInfo.new(0.28,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{Position=UDim2.new(0.5,0,1.6,0)}):Play()
	TweenService:Create(Backdrop,TweenInfo.new(0.26),{BackgroundTransparency=1}):Play()
	task.delay(0.32, function() Gui:Destroy() end)
end)

print("[RBLXParse] Discord GUI v5 loaded.")
