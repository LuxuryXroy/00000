--[[
    ╔══════════════════════════════════════════╗
    ║        BANANA CAT HUB - TOP 2            ║
    ║     Fixed for Blox Fruits Executor       ║
    ╚══════════════════════════════════════════╝
]]

-- ══ SERVICES ══
local Players       = game:GetService("Players")
local TweenService  = game:GetService("TweenService")
local UIS           = game:GetService("UserInputService")
local LP            = Players.LocalPlayer
local AVATAR_ID     = "rbxassetid://16060333448"

-- ══ COLORS ══
local C = {
    BG         = Color3.fromRGB(28, 28, 28),
    BG2        = Color3.fromRGB(22, 22, 22),
    ITEM       = Color3.fromRGB(38, 38, 38),
    ITEM_H     = Color3.fromRGB(50, 50, 50),
    ACCENT     = Color3.fromRGB(220, 196, 45),
    TEXT       = Color3.fromRGB(225, 225, 225),
    TEXT_DIM   = Color3.fromRGB(140, 140, 140),
    SEP        = Color3.fromRGB(55, 55, 55),
    CHECK_OFF  = Color3.fromRGB(55, 55, 55),
    BLACK      = Color3.fromRGB(10, 10, 10),
    WHITE      = Color3.fromRGB(255, 255, 255),
}

local TW_F = TweenInfo.new(0.12, Enum.EasingStyle.Quad)
local TW_M = TweenInfo.new(0.20, Enum.EasingStyle.Quad)

-- ══ HELPERS ══
local function Tween(o, p, i) TweenService:Create(o, i or TW_F, p):Play() end

local function Corner(p, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 6)
    c.Parent = p
end

local function Pad(p, t, b, l, r)
    local u = Instance.new("UIPadding")
    u.PaddingTop    = UDim.new(0, t or 0)
    u.PaddingBottom = UDim.new(0, b or 0)
    u.PaddingLeft   = UDim.new(0, l or 0)
    u.PaddingRight  = UDim.new(0, r or 0)
    u.Parent = p
end

local function Stroke(p, col, th)
    local s = Instance.new("UIStroke")
    s.Color = col or C.SEP
    s.Thickness = th or 1
    s.Parent = p
    return s
end

-- ══ GUI PARENT (executor safe) ══
local function GetParent()
    if gethui then return gethui() end
    local ok, cg = pcall(function() return game:GetService("CoreGui") end)
    if ok and cg then return cg end
    return LP:WaitForChild("PlayerGui")
end

-- ══ DESTROY OLD GUI ══
local function CleanOld()
    local parent = GetParent()
    local old = parent:FindFirstChild("BananaCatHub")
    if old then old:Destroy() end
    local pg = LP:FindFirstChildWhichIsA("PlayerGui")
    if pg then
        local o2 = pg:FindFirstChild("BananaCatHub")
        if o2 then o2:Destroy() end
    end
end
CleanOld()

-- ══ MAIN GUI ══
local Gui = Instance.new("ScreenGui")
Gui.Name            = "BananaCatHub"
Gui.ZIndexBehavior  = Enum.ZIndexBehavior.Sibling
Gui.ResetOnSpawn    = false
Gui.IgnoreGuiInset  = true
Gui.DisplayOrder    = 999
Gui.Enabled         = true
Gui.Parent          = GetParent()

-- ══ TOGGLE BUTTON (always visible, bottom-left) ══
local ToggleHolder = Instance.new("Frame")
ToggleHolder.Name               = "ToggleHolder"
ToggleHolder.Size               = UDim2.new(0, 60, 0, 60)
ToggleHolder.Position           = UDim2.new(0, 14, 1, -76)
ToggleHolder.BackgroundTransparency = 1
ToggleHolder.ZIndex             = 100
ToggleHolder.Parent             = Gui

local ToggleBtn = Instance.new("ImageButton")
ToggleBtn.Name              = "ToggleBtn"
ToggleBtn.Size              = UDim2.new(1, 0, 1, 0)
ToggleBtn.BackgroundColor3  = C.BG2
ToggleBtn.Image             = AVATAR_ID
ToggleBtn.ZIndex            = 100
ToggleBtn.Parent            = ToggleHolder
Corner(ToggleBtn, 30)
Stroke(ToggleBtn, C.ACCENT, 2.5)

-- ══ MAIN WINDOW ══
local Main = Instance.new("Frame")
Main.Name               = "Main"
Main.Size               = UDim2.new(0, 620, 0, 420)
Main.Position           = UDim2.new(0.5, -310, 0.5, -210)
Main.BackgroundColor3   = C.BG
Main.BorderSizePixel    = 0
Main.Visible            = true
Main.ZIndex             = 10
Main.Parent             = Gui
Corner(Main, 10)
Stroke(Main, C.SEP, 1)

-- ══ TITLE BAR ══
local TitleBar = Instance.new("Frame")
TitleBar.Size               = UDim2.new(1, 0, 0, 42)
TitleBar.BackgroundColor3   = C.BG2
TitleBar.BorderSizePixel    = 0
TitleBar.ZIndex             = 11
TitleBar.Parent             = Main
Corner(TitleBar, 10)

local TBFix = Instance.new("Frame")
TBFix.Size              = UDim2.new(1, 0, 0.5, 0)
TBFix.Position          = UDim2.new(0, 0, 0.5, 0)
TBFix.BackgroundColor3  = C.BG2
TBFix.BorderSizePixel   = 0
TBFix.ZIndex            = 11
TBFix.Parent            = TitleBar

-- Logo
local Logo = Instance.new("ImageLabel")
Logo.Size               = UDim2.new(0, 28, 0, 28)
Logo.Position           = UDim2.new(0, 10, 0.5, -14)
Logo.BackgroundColor3   = C.BG
Logo.Image              = AVATAR_ID
Logo.ZIndex             = 12
Logo.Parent             = TitleBar
Corner(Logo, 14)
Stroke(Logo, C.ACCENT, 1.5)

-- Title
local TitleLbl = Instance.new("TextLabel")
TitleLbl.Size               = UDim2.new(0, 280, 1, 0)
TitleLbl.Position           = UDim2.new(0, 46, 0, 0)
TitleLbl.BackgroundTransparency = 1
TitleLbl.Text               = "Banana Cat Hub"
TitleLbl.TextColor3         = C.TEXT
TitleLbl.TextSize           = 14
TitleLbl.Font               = Enum.Font.GothamBold
TitleLbl.TextXAlignment     = Enum.TextXAlignment.Left
TitleLbl.ZIndex             = 12
TitleLbl.Parent             = TitleBar

-- Subtitle badge
local SubBadge = Instance.new("Frame")
SubBadge.Size               = UDim2.new(0, 50, 0, 20)
SubBadge.Position           = UDim2.new(0, 196, 0.5, -10)
SubBadge.BackgroundColor3   = C.ACCENT
SubBadge.BorderSizePixel    = 0
SubBadge.ZIndex             = 12
SubBadge.Parent             = TitleBar
Corner(SubBadge, 5)

local SubLbl = Instance.new("TextLabel")
SubLbl.Size             = UDim2.new(1, 0, 1, 0)
SubLbl.BackgroundTransparency = 1
SubLbl.Text             = "TOP 2"
SubLbl.TextColor3       = C.BLACK
SubLbl.TextSize         = 11
SubLbl.Font             = Enum.Font.GothamBold
SubLbl.ZIndex           = 13
SubLbl.Parent           = SubBadge

-- Search icon btn
local SearchBtn = Instance.new("ImageButton")
SearchBtn.Size              = UDim2.new(0, 28, 0, 28)
SearchBtn.Position          = UDim2.new(1, -68, 0.5, -14)
SearchBtn.BackgroundColor3  = C.ITEM
SearchBtn.Image             = "rbxassetid://3926305904"
SearchBtn.ImageColor3       = C.TEXT_DIM
SearchBtn.BorderSizePixel   = 0
SearchBtn.ZIndex            = 12
SearchBtn.Parent            = TitleBar
Corner(SearchBtn, 6)

-- Minimize btn
local MinBtn = Instance.new("TextButton")
MinBtn.Size             = UDim2.new(0, 28, 0, 28)
MinBtn.Position         = UDim2.new(1, -36, 0.5, -14)
MinBtn.BackgroundColor3 = C.ITEM
MinBtn.Text             = "-"
MinBtn.TextColor3       = C.TEXT_DIM
MinBtn.TextSize         = 16
MinBtn.Font             = Enum.Font.GothamBold
MinBtn.BorderSizePixel  = 0
MinBtn.ZIndex           = 12
MinBtn.Parent           = TitleBar
Corner(MinBtn, 6)

-- Accent line under titlebar
local AccentLine = Instance.new("Frame")
AccentLine.Size             = UDim2.new(1, 0, 0, 1)
AccentLine.Position         = UDim2.new(0, 0, 0, 42)
AccentLine.BackgroundColor3 = C.ACCENT
AccentLine.BackgroundTransparency = 0.5
AccentLine.BorderSizePixel  = 0
AccentLine.ZIndex           = 11
AccentLine.Parent           = Main

-- ══ CONTENT AREA ══
local Content = Instance.new("Frame")
Content.Name                = "Content"
Content.Size                = UDim2.new(1, 0, 1, -44)
Content.Position            = UDim2.new(0, 0, 0, 44)
Content.BackgroundTransparency = 1
Content.BorderSizePixel     = 0
Content.ZIndex              = 10
Content.Parent              = Main

-- ══ SIDEBAR ══
local Sidebar = Instance.new("Frame")
Sidebar.Size                = UDim2.new(0, 148, 1, 0)
Sidebar.BackgroundColor3    = C.BG2
Sidebar.BorderSizePixel     = 0
Sidebar.ZIndex              = 10
Sidebar.Parent              = Content
Corner(Sidebar, 8)

local SideTopFix = Instance.new("Frame")
SideTopFix.Size             = UDim2.new(1, 0, 0, 10)
SideTopFix.BackgroundColor3 = C.BG2
SideTopFix.BorderSizePixel  = 0
SideTopFix.ZIndex           = 10
SideTopFix.Parent           = Sidebar

local SideDivider = Instance.new("Frame")
SideDivider.Size            = UDim2.new(0, 1, 1, 0)
SideDivider.Position        = UDim2.new(1, -1, 0, 0)
SideDivider.BackgroundColor3= C.SEP
SideDivider.BorderSizePixel = 0
SideDivider.ZIndex          = 10
SideDivider.Parent          = Sidebar

-- Tab list
local TabScroll = Instance.new("ScrollingFrame")
TabScroll.Size                  = UDim2.new(1, -12, 1, -10)
TabScroll.Position              = UDim2.new(0, 6, 0, 8)
TabScroll.BackgroundTransparency = 1
TabScroll.ScrollBarThickness    = 2
TabScroll.ScrollBarImageColor3  = C.ACCENT
TabScroll.BorderSizePixel       = 0
TabScroll.CanvasSize            = UDim2.new(0, 0, 0, 0)
TabScroll.ZIndex                = 10
TabScroll.Parent                = Sidebar

local TabList = Instance.new("UIListLayout")
TabList.Padding     = UDim.new(0, 5)
TabList.SortOrder   = Enum.SortOrder.LayoutOrder
TabList.Parent      = TabScroll

TabList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    TabScroll.CanvasSize = UDim2.new(0, 0, 0, TabList.AbsoluteContentSize.Y + 10)
end)

-- ══ RIGHT PANEL ══
local RightPanel = Instance.new("Frame")
RightPanel.Name             = "RightPanel"
RightPanel.Size             = UDim2.new(1, -156, 1, -8)
RightPanel.Position         = UDim2.new(0, 152, 0, 4)
RightPanel.BackgroundTransparency = 1
RightPanel.BorderSizePixel  = 0
RightPanel.ZIndex           = 10
RightPanel.Parent           = Content

-- ══ DRAG ══
local Dragging, DragStart, FrameStart = false, nil, nil
TitleBar.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 then
        Dragging  = true
        DragStart = inp.Position
        FrameStart = Main.Position
    end
end)
UIS.InputChanged:Connect(function(inp)
    if Dragging and inp.UserInputType == Enum.UserInputType.MouseMovement then
        local d = inp.Position - DragStart
        Main.Position = UDim2.new(
            FrameStart.X.Scale, FrameStart.X.Offset + d.X,
            FrameStart.Y.Scale, FrameStart.Y.Offset + d.Y
        )
    end
end)
UIS.InputEnded:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 then
        Dragging = false
    end
end)

-- ══ VISIBILITY ══
local Visible = true
local function SetVisible(v)
    Visible = v
    Main.Visible = v
end

ToggleBtn.MouseButton1Click:Connect(function() SetVisible(not Visible) end)
MinBtn.MouseButton1Click:Connect(function() SetVisible(false) end)
UIS.InputBegan:Connect(function(inp, gpe)
    if not gpe and inp.KeyCode == Enum.KeyCode.RightShift then
        SetVisible(not Visible)
    end
end)

-- ══ UI LIBRARY TABLE ══
local Library = {}
Library._tabs = {}
Library._active = nil

-- ══ CREATE TAB ══
function Library:CreateTab(tabName)
    local Tab = { _name = tabName, _elements = {} }

    local Btn = Instance.new("TextButton")
    Btn.Size                = UDim2.new(1, 0, 0, 36)
    Btn.BackgroundColor3    = C.ITEM
    Btn.Text                = ""
    Btn.BorderSizePixel     = 0
    Btn.AutoButtonColor     = false
    Btn.ZIndex              = 11
    Btn.Parent              = TabScroll
    Corner(Btn, 7)

    local BtnText = Instance.new("TextLabel")
    BtnText.Size            = UDim2.new(1, -12, 1, 0)
    BtnText.Position        = UDim2.new(0, 10, 0, 0)
    BtnText.BackgroundTransparency = 1
    BtnText.Text            = tabName
    BtnText.TextColor3      = C.TEXT_DIM
    BtnText.TextSize        = 13
    BtnText.Font            = Enum.Font.Gotham
    BtnText.TextXAlignment  = Enum.TextXAlignment.Left
    BtnText.ZIndex          = 12
    BtnText.Parent          = Btn

    local ActiveBar = Instance.new("Frame")
    ActiveBar.Size          = UDim2.new(0, 3, 0.55, 0)
    ActiveBar.Position      = UDim2.new(0, 0, 0.225, 0)
    ActiveBar.BackgroundColor3 = C.ACCENT
    ActiveBar.BorderSizePixel  = 0
    ActiveBar.BackgroundTransparency = 1
    ActiveBar.ZIndex        = 12
    ActiveBar.Parent        = Btn
    Corner(ActiveBar, 2)

    local Scroll = Instance.new("ScrollingFrame")
    Scroll.Size                 = UDim2.new(1, 0, 1, 0)
    Scroll.BackgroundTransparency = 1
    Scroll.ScrollBarThickness   = 3
    Scroll.ScrollBarImageColor3 = C.ACCENT
    Scroll.BorderSizePixel      = 0
    Scroll.CanvasSize           = UDim2.new(0, 0, 0, 0)
    Scroll.Visible              = false
    Scroll.ZIndex               = 10
    Scroll.Parent               = RightPanel
    Pad(Scroll, 4, 4, 2, 2)

    local Layout = Instance.new("UIListLayout")
    Layout.Padding  = UDim.new(0, 5)
    Layout.SortOrder = Enum.SortOrder.LayoutOrder
    Layout.Parent   = Scroll

    Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        Scroll.CanvasSize = UDim2.new(0, 0, 0, Layout.AbsoluteContentSize.Y + 12)
    end)

    Tab._btn    = Btn
    Tab._text   = BtnText
    Tab._bar    = ActiveBar
    Tab._scroll = Scroll

    local function Activate()
        for _, t in ipairs(Library._tabs) do
            t._scroll.Visible = false
            Tween(t._btn,  { BackgroundColor3 = C.ITEM })
            Tween(t._text, { TextColor3 = C.TEXT_DIM })
            Tween(t._bar,  { BackgroundTransparency = 1 })
        end
        Scroll.Visible = true
        Tween(Btn,     { BackgroundColor3 = Color3.fromRGB(44, 44, 44) })
        Tween(BtnText, { TextColor3 = C.ACCENT })
        Tween(ActiveBar, { BackgroundTransparency = 0 })
        Library._active = Tab
    end

    Btn.MouseButton1Click:Connect(Activate)
    Btn.MouseEnter:Connect(function()
        if Library._active ~= Tab then
            Tween(Btn, { BackgroundColor3 = C.ITEM_H })
        end
    end)
    Btn.MouseLeave:Connect(function()
        if Library._active ~= Tab then
            Tween(Btn, { BackgroundColor3 = C.ITEM })
        end
    end)

    if #Library._tabs == 0 then
        task.defer(Activate)
    end
    table.insert(Library._tabs, Tab)

    -- ── ADD TOGGLE ──────────────────────────────────────
    function Tab:AddToggle(cfg)
        cfg = cfg or {}
        local state = cfg.Default or false
        local cb    = cfg.Callback or function() end

        local Row = Instance.new("Frame")
        Row.Size            = UDim2.new(1, -6, 0, 40)
        Row.BackgroundColor3 = C.ITEM
        Row.BorderSizePixel = 0
        Row.ZIndex          = 11
        Row.Parent          = Scroll
        Corner(Row, 7)

        local Lbl = Instance.new("TextLabel")
        Lbl.Size            = UDim2.new(1, -48, 1, 0)
        Lbl.Position        = UDim2.new(0, 12, 0, 0)
        Lbl.BackgroundTransparency = 1
        Lbl.Text            = cfg.Name or "Toggle"
        Lbl.TextColor3      = C.TEXT
        Lbl.TextSize        = 13
        Lbl.Font            = Enum.Font.Gotham
        Lbl.TextXAlignment  = Enum.TextXAlignment.Left
        Lbl.ZIndex          = 12
        Lbl.Parent          = Row

        local Box = Instance.new("Frame")
        Box.Size            = UDim2.new(0, 22, 0, 22)
        Box.Position        = UDim2.new(1, -32, 0.5, -11)
        Box.BackgroundColor3 = state and C.ACCENT or C.CHECK_OFF
        Box.BorderSizePixel = 0
        Box.ZIndex          = 12
        Box.Parent          = Row
        Corner(Box, 5)

        local Check = Instance.new("TextLabel")
        Check.Size          = UDim2.new(1, 0, 1, 0)
        Check.BackgroundTransparency = 1
        Check.Text          = state and "v" or ""
        Check.TextColor3    = C.BLACK
        Check.TextSize      = 13
        Check.Font          = Enum.Font.GothamBold
        Check.ZIndex        = 13
        Check.Parent        = Box

        local function Upd()
            Tween(Box, { BackgroundColor3 = state and C.ACCENT or C.CHECK_OFF })
            Check.Text = state and "v" or ""
        end

        local Click = Instance.new("TextButton")
        Click.Size          = UDim2.new(1, 0, 1, 0)
        Click.BackgroundTransparency = 1
        Click.Text          = ""
        Click.ZIndex        = 14
        Click.Parent        = Row
        Click.MouseButton1Click:Connect(function()
            state = not state; Upd(); pcall(cb, state)
        end)
        Click.MouseEnter:Connect(function() Tween(Row, { BackgroundColor3 = C.ITEM_H }) end)
        Click.MouseLeave:Connect(function() Tween(Row, { BackgroundColor3 = C.ITEM }) end)

        local Obj = {}
        function Obj:Set(v) state = v; Upd(); pcall(cb, state) end
        function Obj:Get() return state end
        return Obj
    end

    -- ── ADD BUTTON ──────────────────────────────────────
    function Tab:AddButton(cfg)
        cfg = cfg or {}
        local cb = cfg.Callback or function() end

        local Btn2 = Instance.new("TextButton")
        Btn2.Size           = UDim2.new(1, -6, 0, 40)
        Btn2.BackgroundColor3 = C.ITEM
        Btn2.Text           = cfg.Name or "Button"
        Btn2.TextColor3     = C.TEXT
        Btn2.TextSize       = 13
        Btn2.Font           = Enum.Font.Gotham
        Btn2.BorderSizePixel = 0
        Btn2.AutoButtonColor = false
        Btn2.ZIndex         = 11
        Btn2.Parent         = Scroll
        Corner(Btn2, 7)

        Btn2.MouseEnter:Connect(function() Tween(Btn2, { BackgroundColor3 = C.ITEM_H }) end)
        Btn2.MouseLeave:Connect(function() Tween(Btn2, { BackgroundColor3 = C.ITEM }) end)
        Btn2.MouseButton1Click:Connect(function()
            Tween(Btn2, { BackgroundColor3 = C.ACCENT })
            Tween(Btn2, { TextColor3 = C.BLACK })
            task.delay(0.2, function()
                Tween(Btn2, { BackgroundColor3 = C.ITEM })
                Tween(Btn2, { TextColor3 = C.TEXT })
            end)
            pcall(cb)
        end)
        return Btn2
    end

    -- ── ADD SLIDER ──────────────────────────────────────
    function Tab:AddSlider(cfg)
        cfg = cfg or {}
        local min = cfg.Min or 0
        local max = cfg.Max or 100
        local val = cfg.Default or min
        local cb  = cfg.Callback or function() end

        local Con = Instance.new("Frame")
        Con.Size            = UDim2.new(1, -6, 0, 54)
        Con.BackgroundColor3 = C.ITEM
        Con.BorderSizePixel = 0
        Con.ZIndex          = 11
        Con.Parent          = Scroll
        Corner(Con, 7)

        local NLbl = Instance.new("TextLabel")
        NLbl.Size           = UDim2.new(0.65, 0, 0, 22)
        NLbl.Position       = UDim2.new(0, 12, 0, 6)
        NLbl.BackgroundTransparency = 1
        NLbl.Text           = cfg.Name or "Slider"
        NLbl.TextColor3     = C.TEXT
        NLbl.TextSize       = 13
        NLbl.Font           = Enum.Font.Gotham
        NLbl.TextXAlignment = Enum.TextXAlignment.Left
        NLbl.ZIndex         = 12
        NLbl.Parent         = Con

        local VLbl = Instance.new("TextLabel")
        VLbl.Size           = UDim2.new(0.35, -12, 0, 22)
        VLbl.Position       = UDim2.new(0.65, 0, 0, 6)
        VLbl.BackgroundTransparency = 1
        VLbl.Text           = tostring(val)
        VLbl.TextColor3     = C.ACCENT
        VLbl.TextSize       = 13
        VLbl.Font           = Enum.Font.GothamBold
        VLbl.TextXAlignment = Enum.TextXAlignment.Right
        VLbl.ZIndex         = 12
        VLbl.Parent         = Con

        local Track = Instance.new("Frame")
        Track.Size          = UDim2.new(1, -24, 0, 5)
        Track.Position      = UDim2.new(0, 12, 0, 36)
        Track.BackgroundColor3 = C.CHECK_OFF
        Track.BorderSizePixel  = 0
        Track.ZIndex        = 12
        Track.Parent        = Con
        Corner(Track, 3)

        local Fill = Instance.new("Frame")
        Fill.Size           = UDim2.new((val-min)/(max-min), 0, 1, 0)
        Fill.BackgroundColor3 = C.ACCENT
        Fill.BorderSizePixel  = 0
        Fill.ZIndex         = 13
        Fill.Parent         = Track
        Corner(Fill, 3)

        local Knob = Instance.new("Frame")
        Knob.Size           = UDim2.new(0, 13, 0, 13)
        Knob.AnchorPoint    = Vector2.new(0.5, 0.5)
        Knob.Position       = UDim2.new((val-min)/(max-min), 0, 0.5, 0)
        Knob.BackgroundColor3 = C.WHITE
        Knob.BorderSizePixel  = 0
        Knob.ZIndex         = 14
        Knob.Parent         = Track
        Corner(Knob, 7)

        local Drag2 = false
        local function SetVal(v)
            val = math.floor(math.clamp(v, min, max))
            local pct = (val-min)/(max-min)
            Fill.Size = UDim2.new(pct, 0, 1, 0)
            Knob.Position = UDim2.new(pct, 0, 0.5, 0)
            VLbl.Text = tostring(val)
            pcall(cb, val)
        end

        Track.InputBegan:Connect(function(inp)
            if inp.UserInputType == Enum.UserInputType.MouseButton1 then
                Drag2 = true
                local pct = math.clamp((inp.Position.X - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1)
                SetVal(min + (max-min)*pct)
            end
        end)
        UIS.InputEnded:Connect(function(inp)
            if inp.UserInputType == Enum.UserInputType.MouseButton1 then Drag2 = false end
        end)
        UIS.InputChanged:Connect(function(inp)
            if Drag2 and inp.UserInputType == Enum.UserInputType.MouseMovement then
                local pct = math.clamp((inp.Position.X - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1)
                SetVal(min + (max-min)*pct)
            end
        end)

        local Obj = {}
        function Obj:Set(v) SetVal(v) end
        function Obj:Get() return val end
        return Obj
    end

    -- ── ADD DROPDOWN ─────────────────────────────────────
    function Tab:AddDropdown(cfg)
        cfg = cfg or {}
        local opts = cfg.Options or {}
        local sel  = cfg.Default or (opts[1] or "")
        local cb   = cfg.Callback or function() end
        local open = false

        local Con = Instance.new("Frame")
        Con.Size            = UDim2.new(1, -6, 0, 40)
        Con.BackgroundColor3 = C.ITEM
        Con.BorderSizePixel  = 0
        Con.ClipsDescendants = false
        Con.ZIndex          = 20
        Con.Parent          = Scroll
        Corner(Con, 7)

        local NLbl = Instance.new("TextLabel")
        NLbl.Size           = UDim2.new(0.5, 0, 1, 0)
        NLbl.Position       = UDim2.new(0, 12, 0, 0)
        NLbl.BackgroundTransparency = 1
        NLbl.Text           = cfg.Name or "Dropdown"
        NLbl.TextColor3     = C.TEXT
        NLbl.TextSize       = 13
        NLbl.Font           = Enum.Font.Gotham
        NLbl.TextXAlignment = Enum.TextXAlignment.Left
        NLbl.ZIndex         = 21
        NLbl.Parent         = Con

        local SelBtn = Instance.new("TextButton")
        SelBtn.Size         = UDim2.new(0.47, 0, 0, 26)
        SelBtn.Position     = UDim2.new(0.52, 0, 0.5, -13)
        SelBtn.BackgroundColor3 = C.BG
        SelBtn.Text         = sel
        SelBtn.TextColor3   = C.ACCENT
        SelBtn.TextSize     = 12
        SelBtn.Font         = Enum.Font.Gotham
        SelBtn.BorderSizePixel = 0
        SelBtn.ZIndex       = 21
        SelBtn.Parent       = Con
        Corner(SelBtn, 5)
        Stroke(SelBtn, C.SEP, 1)

        local DropFrame = Instance.new("Frame")
        DropFrame.Size      = UDim2.new(0.47, 0, 0, 0)
        DropFrame.Position  = UDim2.new(0.52, 0, 1, 3)
        DropFrame.BackgroundColor3 = C.BG2
        DropFrame.BorderSizePixel  = 0
        DropFrame.ClipsDescendants = true
        DropFrame.ZIndex    = 25
        DropFrame.Visible   = false
        DropFrame.Parent    = Con
        Corner(DropFrame, 6)
        Stroke(DropFrame, C.SEP, 1)
        Pad(DropFrame, 3, 3, 3, 3)

        local DLayout = Instance.new("UIListLayout")
        DLayout.Padding  = UDim.new(0, 2)
        DLayout.Parent   = DropFrame

        for _, opt in ipairs(opts) do
            local OBtn = Instance.new("TextButton")
            OBtn.Size           = UDim2.new(1, 0, 0, 26)
            OBtn.BackgroundColor3 = C.ITEM
            OBtn.Text           = opt
            OBtn.TextColor3     = C.TEXT
            OBtn.TextSize       = 12
            OBtn.Font           = Enum.Font.Gotham
            OBtn.BorderSizePixel = 0
            OBtn.ZIndex         = 26
            OBtn.Parent         = DropFrame
            Corner(OBtn, 4)
            OBtn.MouseEnter:Connect(function() Tween(OBtn, { BackgroundColor3 = C.ITEM_H }) end)
            OBtn.MouseLeave:Connect(function() Tween(OBtn, { BackgroundColor3 = C.ITEM }) end)
            OBtn.MouseButton1Click:Connect(function()
                sel = opt; SelBtn.Text = opt
                open = false
                Tween(DropFrame, { Size = UDim2.new(0.47, 0, 0, 0) }, TW_M)
                task.delay(0.22, function() DropFrame.Visible = false end)
                pcall(cb, sel)
            end)
        end

        SelBtn.MouseButton1Click:Connect(function()
            open = not open
            if open then
                DropFrame.Visible = true
                Tween(DropFrame, { Size = UDim2.new(0.47, 0, 0, #opts * 28 + 8) }, TW_M)
            else
                Tween(DropFrame, { Size = UDim2.new(0.47, 0, 0, 0) }, TW_M)
                task.delay(0.22, function() DropFrame.Visible = false end)
            end
        end)

        local Obj = {}
        function Obj:Set(v) sel = v; SelBtn.Text = v; pcall(cb, sel) end
        function Obj:Get() return sel end
        return Obj
    end

    -- ── ADD TEXTBOX ──────────────────────────────────────
    function Tab:AddTextBox(cfg)
        cfg = cfg or {}
        local cb = cfg.Callback or function() end

        local Con = Instance.new("Frame")
        Con.Size            = UDim2.new(1, -6, 0, 58)
        Con.BackgroundColor3 = C.ITEM
        Con.BorderSizePixel  = 0
        Con.ZIndex          = 11
        Con.Parent          = Scroll
        Corner(Con, 7)

        local NLbl = Instance.new("TextLabel")
        NLbl.Size           = UDim2.new(1, -12, 0, 20)
        NLbl.Position       = UDim2.new(0, 12, 0, 6)
        NLbl.BackgroundTransparency = 1
        NLbl.Text           = cfg.Name or "Input"
        NLbl.TextColor3     = C.TEXT
        NLbl.TextSize       = 13
        NLbl.Font           = Enum.Font.Gotham
        NLbl.TextXAlignment = Enum.TextXAlignment.Left
        NLbl.ZIndex         = 12
        NLbl.Parent         = Con

        local TBox = Instance.new("TextBox")
        TBox.Size           = UDim2.new(1, -24, 0, 24)
        TBox.Position       = UDim2.new(0, 12, 0, 28)
        TBox.BackgroundColor3 = C.BG
        TBox.PlaceholderText = cfg.Placeholder or "Type here..."
        TBox.Text           = ""
        TBox.TextColor3     = C.TEXT
        TBox.PlaceholderColor3 = C.TEXT_DIM
        TBox.TextSize       = 12
        TBox.Font           = Enum.Font.Gotham
        TBox.BorderSizePixel = 0
        TBox.ClearTextOnFocus = false
        TBox.ZIndex         = 12
        TBox.Parent         = Con
        Corner(TBox, 5)
        local TStroke = Stroke(TBox, C.SEP, 1)
        TBox.Focused:Connect(function() TStroke.Color = C.ACCENT end)
        TBox.FocusLost:Connect(function(e) TStroke.Color = C.SEP; if e then pcall(cb, TBox.Text) end end)
        return TBox
    end

    -- ── ADD SEPARATOR ────────────────────────────────────
    function Tab:AddSeparator(label)
        local Row = Instance.new("Frame")
        Row.Size            = UDim2.new(1, -6, 0, 22)
        Row.BackgroundTransparency = 1
        Row.ZIndex          = 11
        Row.Parent          = Scroll

        local Line = Instance.new("Frame")
        Line.Size           = UDim2.new(1, 0, 0, 1)
        Line.Position       = UDim2.new(0, 0, 0.5, 0)
        Line.BackgroundColor3 = C.SEP
        Line.BorderSizePixel  = 0
        Line.ZIndex         = 11
        Line.Parent         = Row

        if label and label ~= "" then
            local Bg = Instance.new("Frame")
            Bg.Size         = UDim2.new(0, 0, 1, 0)
            Bg.AutomaticSize = Enum.AutomaticSize.X
            Bg.AnchorPoint  = Vector2.new(0.5, 0)
            Bg.Position     = UDim2.new(0.5, 0, 0, 0)
            Bg.BackgroundColor3 = C.ITEM
            Bg.BorderSizePixel  = 0
            Bg.ZIndex       = 12
            Bg.Parent       = Row
            Corner(Bg, 4)
            Pad(Bg, 0, 0, 6, 6)

            local Lbl = Instance.new("TextLabel")
            Lbl.Size        = UDim2.new(1, 0, 1, 0)
            Lbl.AutomaticSize = Enum.AutomaticSize.X
            Lbl.BackgroundTransparency = 1
            Lbl.Text        = label
            Lbl.TextColor3  = C.TEXT_DIM
            Lbl.TextSize    = 11
            Lbl.Font        = Enum.Font.GothamBold
            Lbl.ZIndex      = 13
            Lbl.Parent      = Bg
        end
    end

    return Tab
end

-- ══ HINT ══
local Hint = Instance.new("TextLabel")
Hint.Size           = UDim2.new(0, 130, 0, 16)
Hint.Position       = UDim2.new(0, 78, 1, -66)
Hint.BackgroundTransparency = 1
Hint.Text           = "RightShift = toggle"
Hint.TextColor3     = C.TEXT_DIM
Hint.TextSize       = 10
Hint.Font           = Enum.Font.Gotham
Hint.TextXAlignment = Enum.TextXAlignment.Left
Hint.ZIndex         = 100
Hint.Parent         = Gui

return Library

--[[
══════════════════════════════════════════════════════
                    EXAMPLE USAGE
══════════════════════════════════════════════════════

local Lib = loadstring(game:HttpGet("URL_FILE"))()

local Tab1 = Lib:CreateTab("Main")
local Tab2 = Lib:CreateTab("Combat")
local Tab3 = Lib:CreateTab("Farm")

-- Toggle
Tab1:AddToggle({
    Name = "Auto Farm",
    Default = false,
    Callback = function(v)
        print("Auto Farm:", v)
    end
})

-- Slider
Tab1:AddSlider({
    Name = "WalkSpeed",
    Min = 16, Max = 500, Default = 16,
    Callback = function(v)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = v
    end
})

-- Button
Tab1:AddButton({
    Name = "Kill Aura",
    Callback = function()
        print("Activated!")
    end
})

-- Dropdown
Tab1:AddDropdown({
    Name = "Fruit",
    Options = {"Gomu", "Magu", "Hie", "Gura"},
    Default = "Gomu",
    Callback = function(v) print("Selected:", v) end
})

-- Separator
Tab1:AddSeparator("Settings")

-- TextBox
Tab1:AddTextBox({
    Name = "Player",
    Placeholder = "Enter player name...",
    Callback = function(v) print("Target:", v) end
})

══════════════════════════════════════════════════════
]]
