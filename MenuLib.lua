--[[
    ==========================================================================
    MenuLib v3.7.0 - Touch-Safe Drag, ConfirmOnClose, OnLayoutChanged, Isolated AutoScale, Dynamic Tab API + v3.6.4 Features
    ==========================================================================
    PANDUAN / COMMAND PENGGUNAAN CEPAT:

    -- 1. Load dari GitHub raw:
    local MenuLib = loadstring(game:HttpGet("RAW_URL_MENULIB_LUA"))()

    -- 2. Buat Window (9 preset: Minimalist, Cyber, Mobile, Dashboard, Light, Ocean, Emerald, Sunset, Rose)
    local Win = MenuLib:CreateWindow({
        Title = "My Hub",
        Subtitle = "v3.0",
        Style = "Minimalist",
        ToggleKey = Enum.KeyCode.RightControl,
        ConfigFolder = "MyHubConfigs",
        AutoScale = true,
        Resizable = true,
        Watermark = true,
        ReducedMotion = false,
    })

    -- 3. Buat Tab & Card:
    local Tab = Win:CreateTab("Main")
    local Card = Tab:AddCard("Kontrol", 1) -- kolom 1 atau 2 (khusus Dashboard)

    -- 4. Komponen (warna opsional: Color3 solid ATAU { From = Color3, To = Color3 } gradasi dinamis):
    Card:AddSection("Judul")
    Card:AddDivider()
    Card:AddSpacer(6)
    Card:AddLabel("Teks 1 baris")
    Card:AddParagraph("Judul", "Deskripsi multi-baris")
    Card:AddKeyValue("FPS", "60")
    Card:AddStatusBadge("State", "ONLINE", Color3.fromRGB(34, 197, 94))
    Card:AddProgressBar("Loading", 50, 100, { From = Color3.fromRGB(239,68,68), To = Color3.fromRGB(59,130,246) })
    Card:AddButton("Klik Saya", function() end, { From = Color3.fromRGB(239,68,68), To = Color3.fromRGB(59,130,246) })
    Card:AddConfirmButton("Reset", "Yakin?", function() end, Color3.fromRGB(239, 68, 68))
    Card:AddToggle("Auto Mode", false, function(on) end, "auto_mode", { From = Color3.fromRGB(239,68,68), To = Color3.fromRGB(59,130,246) })
    Card:AddToggleKeybind("Fly", false, Enum.KeyCode.F, function(on, key) end, "fly_key")
    Card:AddSlider("Speed", 16, 120, 32, function(v) end, "speed", { From = Color3.fromRGB(239,68,68), To = Color3.fromRGB(59,130,246) })
    Card:AddRangeSlider("Range", 0, 100, 20, 80, function(a, b) end, "rng")
    Card:AddStepper("Count", 0, 20, 1, 5, function(v) end, "cnt")
    Card:AddDropdown("Mode", {"A","B","C"}, "A", function(v) end, "mode")
    Card:AddMultiDropdown("Filter", {"NPC","Boss","Item"}, {"NPC"}, function(list) end, "flt")
    Card:AddRadioGroup("Target", {"Near","Low","All"}, "Near", function(v) end, "tgt")
    Card:AddInput("Nama", "Ketik...", function(txt, enter) end, "nama")
    Card:AddNumberInput("Delay", 0, 10, 1, function(num) end, "delay")
    Card:AddKeybind("Hotkey", Enum.KeyCode.G, function(key) end, "hk")
    Card:AddColorPicker("Warna", Color3.fromRGB(88,101,242), function(c3) end, "clr")
    Card:AddSearchBar("Cari fitur...", function(q) end)

    -- 5. Perintah Window & Utility:
    Win:Notify({ Title = "Info", Content = "Halo!", Type = "Success", Duration = 3 })
    Win:Confirm({ Title = "Hapus?", Content = "Yakin hapus data?", OnConfirm = function() end })
    Win:Prompt({ Title = "Rename", Placeholder = "Nama baru...", OnSubmit = function(txt) end })
    Win:OpenCommandPalette()        -- juga bisa lewat Ctrl+K
    Win:SetStyle("Cyber")           -- ganti tema live
    Win:SetAccent(Color3.new(0,1,1))-- ganti aksen live
    Win:SetGradientAccent(Color3.fromRGB(239,68,68), Color3.fromRGB(59,130,246), true)
    Win:SetReducedMotion(false)
    Win:SetOpacity(0.1)
    Win:SetFontSize("Normal")       -- "Small" | "Normal" | "Large"
    Win:SetWatermark(true)
    Win:SaveConfig("default") / Win:LoadConfig("default") / Win:DeleteConfig("default")
    Win:ExportConfigJSON() / Win:ImportConfigJSON(str)
    Win:SetTitle("Hub Baru", "v3.0") / Win:Center() / Win:Lock(false) / Win:Toggle() / Win:Destroy()
    ==========================================================================
]]

local MenuLib = {}
MenuLib.__index = MenuLib

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer

MenuLib.Presets = {
    Minimalist = {
        Layout = "Sidebar",
        Columns = 1,
        CornerRadius = 10,
        ElementRadius = 7,
        WindowSize = Vector2.new(540, 365),
        HeaderHeight = 40,
        ElementHeight = 36,
        StrokeThickness = 1,
        StrokeTransparency = 0.72,
        Bg = Color3.fromRGB(20, 21, 27),
        Header = Color3.fromRGB(27, 29, 38),
        Sidebar = Color3.fromRGB(24, 25, 33),
        Card = Color3.fromRGB(30, 32, 42),
        Element = Color3.fromRGB(38, 40, 52),
        ElementHover = Color3.fromRGB(48, 51, 66),
        Stroke = Color3.fromRGB(130, 140, 180),
        Accent = Color3.fromRGB(88, 101, 242),
        Text = Color3.fromRGB(238, 240, 248),
        Muted = Color3.fromRGB(152, 158, 178),
        Font = Enum.Font.Gotham,
        FontBold = Enum.Font.GothamBold,
        FontSemi = Enum.Font.GothamSemibold,
        FloatingButtonDefault = false,
    },
    Cyber = {
        Layout = "Sidebar",
        Columns = 1,
        CornerRadius = 6,
        ElementRadius = 4,
        WindowSize = Vector2.new(550, 370),
        HeaderHeight = 38,
        ElementHeight = 36,
        StrokeThickness = 1.4,
        StrokeTransparency = 0.25,
        Bg = Color3.fromRGB(11, 12, 16),
        Header = Color3.fromRGB(16, 18, 24),
        Sidebar = Color3.fromRGB(14, 15, 21),
        Card = Color3.fromRGB(19, 21, 29),
        Element = Color3.fromRGB(25, 28, 39),
        ElementHover = Color3.fromRGB(34, 39, 54),
        Stroke = Color3.fromRGB(0, 229, 255),
        Accent = Color3.fromRGB(0, 229, 255),
        Text = Color3.fromRGB(230, 252, 255),
        Muted = Color3.fromRGB(120, 170, 185),
        Font = Enum.Font.Code,
        FontBold = Enum.Font.GothamBold,
        FontSemi = Enum.Font.GothamSemibold,
        FloatingButtonDefault = false,
    },
    Mobile = {
        Layout = "TopBar",
        Columns = 1,
        CornerRadius = 12,
        ElementRadius = 8,
        WindowSize = Vector2.new(440, 295),
        HeaderHeight = 38,
        ElementHeight = 42,
        StrokeThickness = 1,
        StrokeTransparency = 0.65,
        Bg = Color3.fromRGB(22, 22, 28),
        Header = Color3.fromRGB(30, 30, 39),
        Sidebar = Color3.fromRGB(26, 26, 35),
        Card = Color3.fromRGB(31, 31, 41),
        Element = Color3.fromRGB(40, 41, 54),
        ElementHover = Color3.fromRGB(52, 54, 70),
        Stroke = Color3.fromRGB(120, 125, 160),
        Accent = Color3.fromRGB(56, 189, 248),
        Text = Color3.fromRGB(242, 244, 250),
        Muted = Color3.fromRGB(162, 168, 186),
        Font = Enum.Font.Gotham,
        FontBold = Enum.Font.GothamBold,
        FontSemi = Enum.Font.GothamSemibold,
        FloatingButtonDefault = true,
    },
    Dashboard = {
        Layout = "Sidebar",
        Columns = 2,
        CornerRadius = 4,
        ElementRadius = 4,
        WindowSize = Vector2.new(660, 410),
        HeaderHeight = 36,
        ElementHeight = 32,
        StrokeThickness = 1,
        StrokeTransparency = 0.5,
        Bg = Color3.fromRGB(16, 17, 21),
        Header = Color3.fromRGB(22, 23, 29),
        Sidebar = Color3.fromRGB(20, 21, 27),
        Card = Color3.fromRGB(25, 27, 34),
        Element = Color3.fromRGB(33, 36, 45),
        ElementHover = Color3.fromRGB(43, 47, 59),
        Stroke = Color3.fromRGB(70, 76, 95),
        Accent = Color3.fromRGB(139, 92, 246),
        Text = Color3.fromRGB(235, 237, 245),
        Muted = Color3.fromRGB(145, 150, 168),
        Font = Enum.Font.Gotham,
        FontBold = Enum.Font.GothamBold,
        FontSemi = Enum.Font.GothamSemibold,
        FloatingButtonDefault = false,
    },
    Light = {
        Layout = "Sidebar",
        Columns = 1,
        CornerRadius = 10,
        ElementRadius = 7,
        WindowSize = Vector2.new(540, 365),
        HeaderHeight = 40,
        ElementHeight = 36,
        StrokeThickness = 1,
        StrokeTransparency = 0.65,
        Bg = Color3.fromRGB(242, 244, 248),
        Header = Color3.fromRGB(255, 255, 255),
        Sidebar = Color3.fromRGB(234, 237, 243),
        Card = Color3.fromRGB(255, 255, 255),
        Element = Color3.fromRGB(228, 232, 240),
        ElementHover = Color3.fromRGB(214, 220, 232),
        Stroke = Color3.fromRGB(180, 188, 204),
        Accent = Color3.fromRGB(59, 130, 246),
        Text = Color3.fromRGB(24, 28, 38),
        Muted = Color3.fromRGB(98, 108, 128),
        Font = Enum.Font.Gotham,
        FontBold = Enum.Font.GothamBold,
        FontSemi = Enum.Font.GothamSemibold,
        FloatingButtonDefault = false,
    },
    Ocean = {
        Layout = "Sidebar",
        Columns = 1,
        CornerRadius = 10,
        ElementRadius = 7,
        WindowSize = Vector2.new(540, 365),
        HeaderHeight = 40,
        ElementHeight = 36,
        StrokeThickness = 1,
        StrokeTransparency = 0.65,
        Bg = Color3.fromRGB(14, 22, 34),
        Header = Color3.fromRGB(18, 29, 45),
        Sidebar = Color3.fromRGB(16, 26, 40),
        Card = Color3.fromRGB(21, 34, 52),
        Element = Color3.fromRGB(27, 43, 66),
        ElementHover = Color3.fromRGB(36, 56, 84),
        Stroke = Color3.fromRGB(56, 189, 248),
        Accent = Color3.fromRGB(14, 165, 233),
        Text = Color3.fromRGB(226, 241, 252),
        Muted = Color3.fromRGB(130, 165, 194),
        Font = Enum.Font.Gotham,
        FontBold = Enum.Font.GothamBold,
        FontSemi = Enum.Font.GothamSemibold,
        FloatingButtonDefault = false,
    },
    Emerald = {
        Layout = "Sidebar",
        Columns = 1,
        CornerRadius = 10,
        ElementRadius = 7,
        WindowSize = Vector2.new(540, 365),
        HeaderHeight = 40,
        ElementHeight = 36,
        StrokeThickness = 1,
        StrokeTransparency = 0.68,
        Bg = Color3.fromRGB(15, 23, 21),
        Header = Color3.fromRGB(20, 32, 28),
        Sidebar = Color3.fromRGB(17, 27, 24),
        Card = Color3.fromRGB(22, 36, 31),
        Element = Color3.fromRGB(29, 46, 40),
        ElementHover = Color3.fromRGB(38, 60, 52),
        Stroke = Color3.fromRGB(52, 211, 153),
        Accent = Color3.fromRGB(16, 185, 129),
        Text = Color3.fromRGB(230, 248, 240),
        Muted = Color3.fromRGB(136, 176, 160),
        Font = Enum.Font.Gotham,
        FontBold = Enum.Font.GothamBold,
        FontSemi = Enum.Font.GothamSemibold,
        FloatingButtonDefault = false,
    },
    Sunset = {
        Layout = "Sidebar",
        Columns = 1,
        CornerRadius = 10,
        ElementRadius = 7,
        WindowSize = Vector2.new(540, 365),
        HeaderHeight = 40,
        ElementHeight = 36,
        StrokeThickness = 1,
        StrokeTransparency = 0.68,
        Bg = Color3.fromRGB(27, 19, 22),
        Header = Color3.fromRGB(36, 25, 29),
        Sidebar = Color3.fromRGB(31, 22, 26),
        Card = Color3.fromRGB(40, 28, 33),
        Element = Color3.fromRGB(51, 35, 41),
        ElementHover = Color3.fromRGB(66, 45, 52),
        Stroke = Color3.fromRGB(251, 146, 60),
        Accent = Color3.fromRGB(249, 115, 22),
        Text = Color3.fromRGB(252, 238, 230),
        Muted = Color3.fromRGB(190, 154, 142),
        Font = Enum.Font.Gotham,
        FontBold = Enum.Font.GothamBold,
        FontSemi = Enum.Font.GothamSemibold,
        FloatingButtonDefault = false,
    },
    Rose = {
        Layout = "Sidebar",
        Columns = 1,
        CornerRadius = 10,
        ElementRadius = 7,
        WindowSize = Vector2.new(540, 365),
        HeaderHeight = 40,
        ElementHeight = 36,
        StrokeThickness = 1,
        StrokeTransparency = 0.68,
        Bg = Color3.fromRGB(24, 17, 24),
        Header = Color3.fromRGB(33, 23, 33),
        Sidebar = Color3.fromRGB(28, 20, 28),
        Card = Color3.fromRGB(37, 26, 37),
        Element = Color3.fromRGB(48, 33, 48),
        ElementHover = Color3.fromRGB(62, 42, 62),
        Stroke = Color3.fromRGB(244, 114, 182),
        Accent = Color3.fromRGB(236, 72, 153),
        Text = Color3.fromRGB(252, 236, 246),
        Muted = Color3.fromRGB(186, 148, 174),
        Font = Enum.Font.Gotham,
        FontBold = Enum.Font.GothamBold,
        FontSemi = Enum.Font.GothamSemibold,
        FloatingButtonDefault = false,
    },
    BrutalSharp = {
        Layout = "Sidebar", Columns = 1, CornerRadius = 0, ElementRadius = 0,
        WindowSize = Vector2.new(540, 365), HeaderHeight = 38, ElementHeight = 34,
        StrokeThickness = 2, StrokeTransparency = 0.08,
        Bg = Color3.fromRGB(20, 21, 24), Header = Color3.fromRGB(29, 31, 36),
        Sidebar = Color3.fromRGB(24, 26, 31), Card = Color3.fromRGB(28, 30, 36),
        Element = Color3.fromRGB(35, 38, 46), ElementHover = Color3.fromRGB(48, 52, 62),
        Stroke = Color3.fromRGB(245, 158, 11), Accent = Color3.fromRGB(245, 158, 11),
        Text = Color3.fromRGB(245, 247, 251), Muted = Color3.fromRGB(154, 162, 178),
        Font = Enum.Font.GothamBold, FontBold = Enum.Font.GothamBlack, FontSemi = Enum.Font.GothamBold,
        FloatingButtonDefault = false,
    },
    CRT_Matrix = {
        Layout = "Sidebar", Columns = 1, CornerRadius = 2, ElementRadius = 2,
        WindowSize = Vector2.new(550, 365), HeaderHeight = 36, ElementHeight = 34,
        StrokeThickness = 1.5, StrokeTransparency = 0.18,
        Bg = Color3.fromRGB(4, 9, 6), Header = Color3.fromRGB(7, 18, 10),
        Sidebar = Color3.fromRGB(6, 16, 9), Card = Color3.fromRGB(8, 22, 12),
        Element = Color3.fromRGB(10, 25, 14), ElementHover = Color3.fromRGB(16, 38, 22),
        Stroke = Color3.fromRGB(34, 255, 102), Accent = Color3.fromRGB(34, 255, 102),
        Text = Color3.fromRGB(185, 255, 208), Muted = Color3.fromRGB(89, 166, 114),
        Font = Enum.Font.Code, FontBold = Enum.Font.Code, FontSemi = Enum.Font.Code,
        FloatingButtonDefault = false,
    },
    CloudSoft = {
        Layout = "Sidebar", Columns = 1, CornerRadius = 18, ElementRadius = 12,
        WindowSize = Vector2.new(540, 365), HeaderHeight = 42, ElementHeight = 38,
        StrokeThickness = 1, StrokeTransparency = 0.78,
        Bg = Color3.fromRGB(34, 38, 54), Header = Color3.fromRGB(42, 47, 66),
        Sidebar = Color3.fromRGB(37, 42, 59), Card = Color3.fromRGB(44, 49, 70),
        Element = Color3.fromRGB(48, 54, 76), ElementHover = Color3.fromRGB(60, 68, 94),
        Stroke = Color3.fromRGB(165, 180, 252), Accent = Color3.fromRGB(147, 197, 253),
        Text = Color3.fromRGB(238, 242, 255), Muted = Color3.fromRGB(168, 178, 207),
        Font = Enum.Font.Gotham, FontBold = Enum.Font.GothamBold, FontSemi = Enum.Font.GothamSemibold,
        FloatingButtonDefault = false,
    },
    VelvetBlossom = {
        Layout = "Sidebar", Columns = 1, CornerRadius = 16, ElementRadius = 11,
        WindowSize = Vector2.new(540, 365), HeaderHeight = 42, ElementHeight = 38,
        StrokeThickness = 1.4, StrokeTransparency = 0.35,
        Bg = Color3.fromRGB(38, 22, 38), Header = Color3.fromRGB(49, 28, 50),
        Sidebar = Color3.fromRGB(42, 24, 43), Card = Color3.fromRGB(52, 30, 53),
        Element = Color3.fromRGB(59, 35, 60), ElementHover = Color3.fromRGB(76, 46, 78),
        Stroke = Color3.fromRGB(249, 168, 212), Accent = Color3.fromRGB(244, 114, 182),
        Text = Color3.fromRGB(253, 242, 248), Muted = Color3.fromRGB(212, 166, 198),
        Font = Enum.Font.Gotham, FontBold = Enum.Font.GothamBold, FontSemi = Enum.Font.GothamSemibold,
        FloatingButtonDefault = false,
    },
    BloodEclipse = {
        Layout = "Sidebar", Columns = 1, CornerRadius = 3, ElementRadius = 2,
        WindowSize = Vector2.new(540, 365), HeaderHeight = 38, ElementHeight = 36,
        StrokeThickness = 1.5, StrokeTransparency = 0.2,
        Bg = Color3.fromRGB(18, 6, 8), Header = Color3.fromRGB(27, 8, 11),
        Sidebar = Color3.fromRGB(22, 7, 10), Card = Color3.fromRGB(30, 10, 14),
        Element = Color3.fromRGB(36, 13, 17), ElementHover = Color3.fromRGB(52, 18, 24),
        Stroke = Color3.fromRGB(220, 38, 38), Accent = Color3.fromRGB(220, 38, 38),
        Text = Color3.fromRGB(248, 222, 222), Muted = Color3.fromRGB(179, 125, 125),
        Font = Enum.Font.Fantasy, FontBold = Enum.Font.Fantasy, FontSemi = Enum.Font.Fantasy,
        FloatingButtonDefault = false,
    },
    RetroArcade = {
        Layout = "Sidebar", Columns = 1, CornerRadius = 2, ElementRadius = 2,
        WindowSize = Vector2.new(545, 365), HeaderHeight = 38, ElementHeight = 35,
        StrokeThickness = 2, StrokeTransparency = 0.12,
        Bg = Color3.fromRGB(22, 15, 43), Header = Color3.fromRGB(34, 21, 66),
        Sidebar = Color3.fromRGB(26, 18, 51), Card = Color3.fromRGB(35, 24, 68),
        Element = Color3.fromRGB(41, 27, 79), ElementHover = Color3.fromRGB(56, 38, 106),
        Stroke = Color3.fromRGB(250, 204, 21), Accent = Color3.fromRGB(236, 72, 153),
        Text = Color3.fromRGB(254, 240, 138), Muted = Color3.fromRGB(181, 164, 230),
        Font = Enum.Font.Code, FontBold = Enum.Font.Arcade, FontSemi = Enum.Font.Code,
        FloatingButtonDefault = false,
    },
    BlueprintTech = {
        Layout = "Sidebar", Columns = 1, CornerRadius = 3, ElementRadius = 2,
        WindowSize = Vector2.new(550, 370), HeaderHeight = 38, ElementHeight = 34,
        StrokeThickness = 1.2, StrokeTransparency = 0.35,
        Bg = Color3.fromRGB(11, 33, 58), Header = Color3.fromRGB(16, 44, 77),
        Sidebar = Color3.fromRGB(13, 37, 66), Card = Color3.fromRGB(18, 48, 84),
        Element = Color3.fromRGB(20, 53, 92), ElementHover = Color3.fromRGB(28, 69, 118),
        Stroke = Color3.fromRGB(186, 230, 253), Accent = Color3.fromRGB(56, 189, 248),
        Text = Color3.fromRGB(224, 242, 254), Muted = Color3.fromRGB(136, 185, 219),
        Font = Enum.Font.Code, FontBold = Enum.Font.Code, FontSemi = Enum.Font.Code,
        FloatingButtonDefault = false,
    },
    CoffeeHouse = {
        Layout = "Sidebar", Columns = 1, CornerRadius = 12, ElementRadius = 8,
        WindowSize = Vector2.new(540, 365), HeaderHeight = 40, ElementHeight = 36,
        StrokeThickness = 1.2, StrokeTransparency = 0.55,
        Bg = Color3.fromRGB(33, 25, 21), Header = Color3.fromRGB(44, 33, 27),
        Sidebar = Color3.fromRGB(37, 28, 23), Card = Color3.fromRGB(48, 36, 30),
        Element = Color3.fromRGB(54, 41, 34), ElementHover = Color3.fromRGB(70, 54, 45),
        Stroke = Color3.fromRGB(217, 179, 130), Accent = Color3.fromRGB(217, 119, 6),
        Text = Color3.fromRGB(247, 236, 225), Muted = Color3.fromRGB(190, 170, 151),
        Font = Enum.Font.Gotham, FontBold = Enum.Font.GothamBold, FontSemi = Enum.Font.GothamSemibold,
        FloatingButtonDefault = false,
    },
    ArcticGlass = {
        Layout = "Sidebar", Columns = 1, CornerRadius = 14, ElementRadius = 10,
        WindowSize = Vector2.new(540, 365), HeaderHeight = 40, ElementHeight = 36,
        StrokeThickness = 1, StrokeTransparency = 0.48,
        Bg = Color3.fromRGB(20, 31, 46), Header = Color3.fromRGB(28, 43, 63),
        Sidebar = Color3.fromRGB(23, 36, 54), Card = Color3.fromRGB(30, 46, 68),
        Element = Color3.fromRGB(34, 52, 76), ElementHover = Color3.fromRGB(45, 68, 99),
        Stroke = Color3.fromRGB(186, 230, 253), Accent = Color3.fromRGB(56, 189, 248),
        Text = Color3.fromRGB(232, 245, 255), Muted = Color3.fromRGB(148, 181, 209),
        Font = Enum.Font.Gotham, FontBold = Enum.Font.GothamBold, FontSemi = Enum.Font.GothamSemibold,
        FloatingButtonDefault = false,
    },
    Vaporwave = {
        Layout = "Sidebar", Columns = 1, CornerRadius = 8, ElementRadius = 6,
        WindowSize = Vector2.new(545, 365), HeaderHeight = 38, ElementHeight = 36,
        StrokeThickness = 1.5, StrokeTransparency = 0.28,
        Bg = Color3.fromRGB(27, 16, 46), Header = Color3.fromRGB(41, 21, 71),
        Sidebar = Color3.fromRGB(33, 18, 56), Card = Color3.fromRGB(44, 24, 74),
        Element = Color3.fromRGB(50, 26, 82), ElementHover = Color3.fromRGB(67, 36, 108),
        Stroke = Color3.fromRGB(244, 114, 182), Accent = Color3.fromRGB(34, 211, 238),
        Text = Color3.fromRGB(255, 240, 255), Muted = Color3.fromRGB(203, 166, 232),
        Font = Enum.Font.Gotham, FontBold = Enum.Font.GothamBold, FontSemi = Enum.Font.GothamSemibold,
        FloatingButtonDefault = false,
    },
    ComicPop = {
        Layout = "Sidebar", Columns = 1, CornerRadius = 12, ElementRadius = 9,
        WindowSize = Vector2.new(545, 365), HeaderHeight = 40, ElementHeight = 36,
        StrokeThickness = 2.4, StrokeTransparency = 0.05,
        Bg = Color3.fromRGB(34, 36, 54), Header = Color3.fromRGB(45, 48, 72),
        Sidebar = Color3.fromRGB(39, 42, 63), Card = Color3.fromRGB(48, 52, 78),
        Element = Color3.fromRGB(52, 56, 84), ElementHover = Color3.fromRGB(68, 73, 108),
        Stroke = Color3.fromRGB(10, 10, 14), Accent = Color3.fromRGB(250, 204, 21),
        Text = Color3.fromRGB(255, 255, 255), Muted = Color3.fromRGB(198, 204, 230),
        Font = Enum.Font.GothamBold, FontBold = Enum.Font.GothamBlack, FontSemi = Enum.Font.GothamBold,
        FloatingButtonDefault = false,
    },
    SteampunkBrass = {
        Layout = "Sidebar", Columns = 1, CornerRadius = 5, ElementRadius = 4,
        WindowSize = Vector2.new(545, 365), HeaderHeight = 38, ElementHeight = 36,
        StrokeThickness = 1.8, StrokeTransparency = 0.25,
        Bg = Color3.fromRGB(28, 21, 16), Header = Color3.fromRGB(41, 30, 22),
        Sidebar = Color3.fromRGB(34, 25, 18), Card = Color3.fromRGB(46, 34, 25),
        Element = Color3.fromRGB(51, 38, 28), ElementHover = Color3.fromRGB(68, 51, 38),
        Stroke = Color3.fromRGB(217, 179, 80), Accent = Color3.fromRGB(202, 138, 4),
        Text = Color3.fromRGB(245, 230, 204), Muted = Color3.fromRGB(189, 166, 133),
        Font = Enum.Font.Fantasy, FontBold = Enum.Font.Fantasy, FontSemi = Enum.Font.Fantasy,
        FloatingButtonDefault = false,
    },
    SlimeBio = {
        Layout = "Sidebar", Columns = 1, CornerRadius = 6, ElementRadius = 4,
        WindowSize = Vector2.new(545, 365), HeaderHeight = 38, ElementHeight = 36,
        StrokeThickness = 1.5, StrokeTransparency = 0.22,
        Bg = Color3.fromRGB(13, 20, 15), Header = Color3.fromRGB(20, 33, 24),
        Sidebar = Color3.fromRGB(16, 26, 19), Card = Color3.fromRGB(22, 36, 26),
        Element = Color3.fromRGB(25, 41, 30), ElementHover = Color3.fromRGB(35, 58, 42),
        Stroke = Color3.fromRGB(132, 204, 22), Accent = Color3.fromRGB(132, 204, 22),
        Text = Color3.fromRGB(228, 255, 232), Muted = Color3.fromRGB(136, 184, 145),
        Font = Enum.Font.Code, FontBold = Enum.Font.GothamBold, FontSemi = Enum.Font.GothamSemibold,
        FloatingButtonDefault = false,
    },
    RoyalVelvet = {
        Layout = "Sidebar", Columns = 1, CornerRadius = 10, ElementRadius = 7,
        WindowSize = Vector2.new(545, 365), HeaderHeight = 40, ElementHeight = 36,
        StrokeThickness = 1.4, StrokeTransparency = 0.35,
        Bg = Color3.fromRGB(31, 16, 24), Header = Color3.fromRGB(43, 21, 33),
        Sidebar = Color3.fromRGB(36, 18, 28), Card = Color3.fromRGB(48, 24, 37),
        Element = Color3.fromRGB(54, 28, 42), ElementHover = Color3.fromRGB(72, 38, 56),
        Stroke = Color3.fromRGB(234, 179, 8), Accent = Color3.fromRGB(234, 179, 8),
        Text = Color3.fromRGB(253, 242, 233), Muted = Color3.fromRGB(201, 156, 176),
        Font = Enum.Font.Fantasy, FontBold = Enum.Font.Fantasy, FontSemi = Enum.Font.Fantasy,
        FloatingButtonDefault = false,
    },
    PaperSketch = {
        Layout = "Sidebar", Columns = 1, CornerRadius = 8, ElementRadius = 6,
        WindowSize = Vector2.new(540, 365), HeaderHeight = 40, ElementHeight = 36,
        StrokeThickness = 1.4, StrokeTransparency = 0.5,
        Bg = Color3.fromRGB(250, 246, 238), Header = Color3.fromRGB(255, 255, 255),
        Sidebar = Color3.fromRGB(240, 234, 221), Card = Color3.fromRGB(255, 253, 248),
        Element = Color3.fromRGB(232, 225, 210), ElementHover = Color3.fromRGB(218, 210, 194),
        Stroke = Color3.fromRGB(75, 85, 99), Accent = Color3.fromRGB(37, 99, 235),
        Text = Color3.fromRGB(31, 35, 44), Muted = Color3.fromRGB(93, 99, 112),
        Font = Enum.Font.Gotham, FontBold = Enum.Font.GothamBold, FontSemi = Enum.Font.GothamSemibold,
        FloatingButtonDefault = false,
    },
}

MenuLib.ColorPresets = {
    RedBlue = { From = Color3.fromRGB(239, 68, 68), To = Color3.fromRGB(59, 130, 246) },
    PinkViolet = { From = Color3.fromRGB(244, 114, 182), To = Color3.fromRGB(168, 85, 247) },
    AmberGold = { From = Color3.fromRGB(245, 158, 11), To = Color3.fromRGB(234, 179, 8) },
    EmeraldCyan = { From = Color3.fromRGB(16, 185, 129), To = Color3.fromRGB(6, 182, 212) },
    CrimsonDark = { From = Color3.fromRGB(220, 38, 38), To = Color3.fromRGB(127, 29, 29) },
    IceIndigo = { From = Color3.fromRGB(56, 189, 248), To = Color3.fromRGB(99, 102, 241) },
    LimeTeal = { From = Color3.fromRGB(132, 204, 22), To = Color3.fromRGB(20, 184, 166) },
    CoralRose = { From = Color3.fromRGB(251, 113, 133), To = Color3.fromRGB(249, 115, 22) },
}

-- Helpers
local function safeCall(fn, ...)
    if type(fn) ~= "function" then return end
    local ok, err = pcall(fn, ...)
    if not ok then
        warn("[MenuLib] Callback error: " .. tostring(err))
    end
end

local function getGuiParent()
    if typeof(gethui) == "function" then
        local ok, res = pcall(gethui)
        if ok and res then return res end
    end
    local ok = pcall(function()
        local probe = Instance.new("Folder")
        probe.Parent = CoreGui
        probe:Destroy()
    end)
    if ok then return CoreGui end
    return LocalPlayer:WaitForChild("PlayerGui")
end

local function create(className, props, children)
    local inst = Instance.new(className)
    local hasExplicitOrder = false
    for k, v in pairs(props or {}) do
        if k == "LayoutOrder" then hasExplicitOrder = true end
        inst[k] = v
    end
    -- Preserve FontRole BEFORE SetStyle ever changes Font!
    if inst:IsA("TextLabel") or inst:IsA("TextButton") or inst:IsA("TextBox") then
        local f = inst.Font
        if f == Enum.Font.GothamBold or f == Enum.Font.GothamBlack or f == Enum.Font.Arcade then
            inst:SetAttribute("FontRole", "bold")
        elseif f == Enum.Font.GothamSemibold then
            inst:SetAttribute("FontRole", "semi")
        else
            inst:SetAttribute("FontRole", "regular")
        end
    end
    -- Auto-increment LayoutOrder for siblings inside containers that use UIListLayout
    if not hasExplicitOrder and inst:IsA("GuiObject") and inst.Parent then
        local parent = inst.Parent
        if parent:FindFirstChildOfClass("UIListLayout") then
            local nextIdx = (parent:GetAttribute("_NextOrder") or 0) + 1
            parent:SetAttribute("_NextOrder", nextIdx)
            inst.LayoutOrder = nextIdx
        end
    end
    for _, child in ipairs(children or {}) do
        child.Parent = inst
    end
    return inst
end

local function addCorner(parent, radius)
    return create("UICorner", {
        CornerRadius = UDim.new(0, radius or 6),
        Parent = parent,
    })
end

local function addStroke(parent, color, thickness, transparency, role)
    local st = create("UIStroke", {
        Color = color,
        Thickness = thickness or 1,
        Transparency = transparency or 0.6,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = parent,
    })
    if role then
        st:SetAttribute("StrokeRole", role)
    end
    return st
end


local function isGradientSpec(c)
    return type(c) == "table" and typeof(c.From) == "Color3" and typeof(c.To) == "Color3"
end

local function addGradient(parent, colorA, colorB, rotation)
    return create("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, colorA),
            ColorSequenceKeypoint.new(1, colorB),
        }),
        Rotation = rotation or 0,
        Parent = parent,
    })
end

local function addScale(parent, initial)
    return create("UIScale", {
        Scale = initial or 1,
        Parent = parent,
    })
end
local ReducedMotionGlobal = false
local function tween(obj, duration, props, style, dir)
    if ReducedMotionGlobal then
        for k, v in pairs(props) do
            obj[k] = v
        end
        return nil
    end
    local tw = TweenService:Create(
        obj,
        TweenInfo.new(duration or 0.16, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out),
        props
    )
    tw:Play()
    return tw
end

local function cloneTheme(presetName, overrides)
    local base = MenuLib.Presets[presetName] or MenuLib.Presets.Minimalist
    local theme = {}
    for k, v in pairs(base) do
        theme[k] = v
    end
    if overrides then
        for k, v in pairs(overrides) do
            theme[k] = v
        end
    end
    return theme
end

local function serializeValue(val)
    if typeof(val) == "Color3" then
        return { _type = "Color3", r = val.R, g = val.G, b = val.B }
    elseif typeof(val) == "EnumItem" then
        return { _type = "KeyCode", name = val.Name }
    elseif type(val) == "table" then
        local out = {}
        for k, v in pairs(val) do
            out[tostring(k)] = serializeValue(v)
        end
        return out
    end
    return val
end

local function deserializeValue(val)
    if type(val) == "table" and val._type == "Color3" then
        return Color3.new(val.r or 1, val.g or 1, val.b or 1)
    elseif type(val) == "table" and val._type == "KeyCode" then
        if val.name == "None" then return "None" end
        return Enum.KeyCode[val.name] or "None"
    end
    return val
end

local function hasFS()
    return type(writefile) == "function"
        and type(readfile) == "function"
        and type(isfile) == "function"
end

MenuLib.FontPresets = {
    Gotham = { Font = Enum.Font.Gotham, FontBold = Enum.Font.GothamBold, FontSemi = Enum.Font.GothamSemibold },
    SourceSans = { Font = Enum.Font.SourceSans, FontBold = Enum.Font.SourceSansBold, FontSemi = Enum.Font.SourceSansSemibold },
    RobotoMono = { Font = Enum.Font.RobotoMono, FontBold = Enum.Font.RobotoMono, FontSemi = Enum.Font.RobotoMono },
    Code = { Font = Enum.Font.Code, FontBold = Enum.Font.Code, FontSemi = Enum.Font.Code },
    Arcade = { Font = Enum.Font.Arcade, FontBold = Enum.Font.Arcade, FontSemi = Enum.Font.Arcade },
    FredokaOne = { Font = Enum.Font.FredokaOne, FontBold = Enum.Font.FredokaOne, FontSemi = Enum.Font.FredokaOne },
    Merriweather = { Font = Enum.Font.Merriweather, FontBold = Enum.Font.Merriweather, FontSemi = Enum.Font.Merriweather },
    Oswald = { Font = Enum.Font.Oswald, FontBold = Enum.Font.Oswald, FontSemi = Enum.Font.Oswald },
    Ubuntu = { Font = Enum.Font.Ubuntu, FontBold = Enum.Font.Ubuntu, FontSemi = Enum.Font.Ubuntu },
}

local function getReadableTextColor(bgColor)
    if type(bgColor) == "table" and typeof(bgColor.From) == "Color3" and typeof(bgColor.To) == "Color3" then
        bgColor = bgColor.From:Lerp(bgColor.To, 0.5)
    end
    if typeof(bgColor) ~= "Color3" then return Color3.new(1, 1, 1) end
    local lum = (0.299 * bgColor.R) + (0.587 * bgColor.G) + (0.114 * bgColor.B)
    return (lum > 0.62) and Color3.fromRGB(20, 22, 28) or Color3.new(1, 1, 1)
end

function MenuLib:RegisterStyle(name, styleTable)
    if type(name) ~= "string" or name == "" or type(styleTable) ~= "table" then return false end
    local base = {}
    for k, v in pairs(MenuLib.Presets.Minimalist) do base[k] = v end
    for k, v in pairs(styleTable) do base[k] = v end
    MenuLib.Presets[name] = base
    return true
end

function MenuLib:CreateWindow(config)
    config = config or {}
    if type(config) == "string" then
        config = { Title = config }
    end

    local title = config.Title or "MenuLib Hub"
    local subtitle = config.Subtitle or ""
    local styleName = config.Style or "Minimalist"
    local slug = tostring(title):gsub("[^%w]+", "_"):gsub("^_+", ""):gsub("_+$", "")
    if slug == "" then slug = "Hub" end
    local configFolder = config.ConfigFolder or ("MenuLibConfigs/" .. slug)
    if config.PerGame and game and game.PlaceId then
        configFolder = configFolder .. "/place_" .. tostring(game.PlaceId)
    end
    local toggleKey = config.ToggleKey or Enum.KeyCode.RightControl
    local theme = cloneTheme(styleName, config.Theme)

    if config.ColorPreset then
        local cp = type(config.ColorPreset) == "string" and MenuLib.ColorPresets[config.ColorPreset] or config.ColorPreset
        if type(cp) == "table" and typeof(cp.From) == "Color3" and typeof(cp.To) == "Color3" then
            theme.Accent = cp.From:Lerp(cp.To, 0.5)
            theme.Stroke = cp.From
        end
    elseif config.Accent then
        theme.Accent = config.Accent
        if styleName == "Cyber" then
            theme.Stroke = config.Accent
        end
    end

    local guiParent = getGuiParent()
    local guiName = config.Name or ("MenuLib_" .. slug)
    local existing = guiParent:FindFirstChild(guiName)
    if existing then
        if config.ReplaceExisting == false then
            guiName = guiName .. "_" .. tostring(math.floor(os.clock() * 1000))
        else
            existing:Destroy()
        end
    end

    -- Hitung window MenuLib lain yang sedang terbuka agar posisi tidak menumpuk
    local openIndex = 0
    for _, child in ipairs(guiParent:GetChildren()) do
        if child:IsA("ScreenGui") and string.sub(child.Name, 1, 8) == "MenuLib_" then
            openIndex += 1
        end
    end
    local cascadeOffset = (openIndex % 6) * 28

    local ScreenGui = create("ScreenGui", {
        Name = guiName,
        ResetOnSpawn = false,
        IgnoreGuiInset = false,
        DisplayOrder = 10 + openIndex,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        Parent = guiParent,
    })
    pcall(function()
        ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
    end)

    local Connections = {}
    local DestroyHooks = {}
    local ThemeBindings = {}
    local CornerBindings = {}
    local FontBindings = {}
    local Flags = {}
    local FlagControllers = {}
    local Alive = true

    local function track(conn)
        table.insert(Connections, conn)
        return conn
    end

    local function bindTheme(inst, prop, role, transformFn)
        table.insert(ThemeBindings, { inst = inst, prop = prop, role = role, fn = transformFn })
        if inst and inst.Parent then
            local val = theme[role]
            inst[prop] = transformFn and transformFn(val, theme) or val
        end
    end

    local function isAlive(inst)
        return Alive and inst ~= nil and inst.Parent ~= nil and inst:IsDescendantOf(ScreenGui)
    end

    local function syncCanvas(scrollFrame)
        if not isAlive(scrollFrame) or not scrollFrame:IsA("ScrollingFrame") then return end
        local list = scrollFrame:FindFirstChildOfClass("UIListLayout") or scrollFrame:FindFirstChildOfClass("UIGridLayout")
        if not list then return end
        local function refresh()
            if not isAlive(scrollFrame) then return end
            if scrollFrame.AutomaticCanvasSize ~= Enum.AutomaticSize.None then return end
            local abs = list.AbsoluteContentSize
            local dir = scrollFrame.ScrollingDirection
            if dir == Enum.ScrollingDirection.X then
                scrollFrame.CanvasSize = UDim2.fromOffset(abs.X + 12, 0)
            elseif dir == Enum.ScrollingDirection.Y then
                scrollFrame.CanvasSize = UDim2.fromOffset(0, abs.Y + 12)
            else
                scrollFrame.CanvasSize = UDim2.fromOffset(abs.X + 12, abs.Y + 12)
            end
        end
        track(list:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(refresh))
        task.defer(refresh)
    end

    local function bindHover(btn, normalRole, hoverRole)
        if not btn or not btn:IsA("GuiButton") then return end
        track(btn.MouseEnter:Connect(function()
            if not isAlive(btn) then return end
            local c = theme[hoverRole or "ElementHover"] or theme.Accent
            tween(btn, 0.12, { BackgroundColor3 = c })
        end))
        track(btn.MouseLeave:Connect(function()
            if not isAlive(btn) then return end
            local c = theme[normalRole or "Element"] or theme.Element
            tween(btn, 0.12, { BackgroundColor3 = c })
        end))
    end

    -- Undo snapshot stack for Config/ResetFlags
    local UndoHistory = {}
    local function pushUndoSnapshot(label)
        local snap = {}
        for k, v in pairs(Flags) do
            snap[k] = v
        end
        table.insert(UndoHistory, { label = label or "change", flags = snap })
        if #UndoHistory > 10 then
            table.remove(UndoHistory, 1)
        end
    end

    -- ContextActionService registry (auto-unbound on Destroy)
    local BoundActions = {}
    local ContextActionService = nil
    pcall(function() ContextActionService = game:GetService("ContextActionService") end)
    table.insert(DestroyHooks, function()
        if ContextActionService then
            for _, actName in ipairs(BoundActions) do
                pcall(function() ContextActionService:UnbindAction(actName) end)
            end
        end
        BoundActions = {}
    end)

    -- Shared cross-platform Tooltip (PC hover + Mobile long-press)
    local TooltipFrame = create("Frame", {
        Name = "MenuLibTooltip",
        Size = UDim2.fromOffset(180, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = theme.Card,
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 95,
        Active = false,
        Parent = ScreenGui,
    })
    addCorner(TooltipFrame, 6)
    addStroke(TooltipFrame, theme.Accent, 1, 0.25, "Accent")
    create("UIPadding", { PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), Parent = TooltipFrame })
    local TooltipLabel = create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        Text = "",
        TextColor3 = theme.Text,
        Font = theme.Font,
        TextSize = 11,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 96,
        Parent = TooltipFrame,
    })
    bindTheme(TooltipFrame, "BackgroundColor3", "Card")
    bindTheme(TooltipLabel, "TextColor3", "Text")

    local function showTooltipAt(pos, tipText)
        if not isAlive(TooltipFrame) or not tipText or tipText == "" then return end
        TooltipLabel.Text = tostring(tipText)
        local cam = workspace.CurrentCamera
        local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
        local x = math.clamp(pos.X + 12, 8, math.max(8, vp.X - 196))
        local y = math.clamp(pos.Y + 12, 8, math.max(8, vp.Y - 64))
        TooltipFrame.Position = UDim2.fromOffset(x, y)
        TooltipFrame.Visible = true
    end
    local function hideTooltip()
        if TooltipFrame and TooltipFrame.Parent then
            TooltipFrame.Visible = false
        end
    end

    local function makeDraggable(handle, target, onTap, dragOpts)
        local dragging, moved = false, false
        local activeInput, dragStart, startPos, activeType
        local activeThreshold = 8
        local lastTapAt = 0
        local lastDragEndAt = 0
        local activeEndedConn = nil
        local mouseThreshold = (dragOpts and tonumber(dragOpts.MouseThreshold)) or tonumber(config.MouseDragThreshold) or 8
        local touchThreshold = (dragOpts and tonumber(dragOpts.TouchThreshold)) or tonumber(config.TouchDragThreshold) or 15
        local tapDebounce = (dragOpts and tonumber(dragOpts.TapDebounce)) or 0.25
        local clampToViewport = dragOpts and dragOpts.ClampToViewport == true

        local function fireTap()
            if type(onTap) ~= "function" then return end
            local now = os.clock()
            if (now - lastTapAt) >= tapDebounce then
                lastTapAt = now
                safeCall(onTap)
            end
        end

        local function clampTargetToViewport()
            if not clampToViewport or not target or not target.Parent then return end
            local cam = workspace.CurrentCamera
            if not cam then return end
            local vp = cam.ViewportSize
            if vp.X <= 0 or vp.Y <= 0 then return end
            local sz = target.AbsoluteSize
            local w = math.max(sz.X, target.Size.X.Offset, 24)
            local h = math.max(sz.Y, target.Size.Y.Offset, 24)
            local absX = math.clamp(target.AbsolutePosition.X, 4, math.max(4, vp.X - w - 4))
            local absY = math.clamp(target.AbsolutePosition.Y, 4, math.max(4, vp.Y - h - 4))
            target.Position = UDim2.fromOffset(math.floor(absX + 0.5), math.floor(absY + 0.5))
        end

        local function finishDrag(isCancel)
            if not dragging then return end
            local wasMoved = moved
            dragging = false
            activeInput = nil
            activeType = nil
            if activeEndedConn then
                if activeEndedConn.Connected then activeEndedConn:Disconnect() end
                activeEndedConn = nil
            end
            if wasMoved then
                lastDragEndAt = os.clock()
                clampTargetToViewport()
            elseif not isCancel then
                fireTap()
            end
        end

        local function updateDrag(input)
            if not dragging or not target.Parent or not dragStart then return end
            local isMatch = (input == activeInput)
                or (activeType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement)
            if not isMatch then return end
            local delta = input.Position - dragStart
            if not moved and delta.Magnitude >= activeThreshold then
                moved = true
            end
            if moved then
                target.Position = UDim2.new(
                    startPos.X.Scale, startPos.X.Offset + delta.X,
                    startPos.Y.Scale, startPos.Y.Offset + delta.Y
                )
            end
        end

        track(handle.InputBegan:Connect(function(input)
            if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
                return
            end
            if dragging then return end
            dragging = true
            moved = false
            activeInput = input
            activeType = input.UserInputType
            dragStart = input.Position
            startPos = target.Position
            activeThreshold = (activeType == Enum.UserInputType.Touch) and touchThreshold or mouseThreshold
            if activeEndedConn and activeEndedConn.Connected then
                activeEndedConn:Disconnect()
            end
            activeEndedConn = input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End or input.UserInputState == Enum.UserInputState.Cancel then
                    finishDrag(input.UserInputState == Enum.UserInputState.Cancel)
                end
            end)
        end))

        table.insert(DestroyHooks, function()
            if activeEndedConn and activeEndedConn.Connected then
                activeEndedConn:Disconnect()
            end
            activeEndedConn = nil
        end)

        track(UserInputService.InputChanged:Connect(updateDrag))
        track(UserInputService.InputEnded:Connect(function(input)
            if dragging and (input == activeInput or (activeType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseButton1)) then
                finishDrag(input.UserInputState == Enum.UserInputState.Cancel)
            end
        end))

        -- Cross-platform tap safety net (Delta Android / Touch where input.Changed can emit Cancel)
        if type(onTap) == "function" and handle:IsA("GuiButton") then
            track(handle.Activated:Connect(function()
                if moved then return end
                if (os.clock() - lastDragEndAt) < tapDebounce then return end
                fireTap()
            end))
        end
    end

    local function makeFlagKey(explicit, fallback)
        if explicit and explicit ~= "" then return tostring(explicit) end
        return tostring(fallback or ("flag_" .. HttpService:GenerateGUID(false)))
    end

    -- Watermark (Top Left)
    local Watermark = create("Frame", {
        Name = "Watermark",
        Size = UDim2.fromOffset(260, 26),
        Position = UDim2.fromOffset(14, 56 + (openIndex * 32)),
        BackgroundColor3 = theme.Header,
        BorderSizePixel = 0,
        Visible = config.Watermark == true,
        Parent = ScreenGui,
    })
    addCorner(Watermark, 6)
    bindTheme(Watermark, "BackgroundColor3", "Header")
    local wmStroke = addStroke(Watermark, theme.Accent, 1, 0.35, "Accent")
    bindTheme(wmStroke, "Color", "Accent")

    local wmLabel = create("TextLabel", {
        Size = UDim2.new(1, -16, 1, 0),
        Position = UDim2.fromOffset(8, 0),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = theme.Text,
        Font = theme.FontSemi,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = Watermark,
    })
    bindTheme(wmLabel, "TextColor3", "Text")
    makeDraggable(Watermark, Watermark)

    local wmCustomText = nil
    local wmFrames, wmLastTime, wmFps = 0, os.clock(), 60
    track(RunService.RenderStepped:Connect(function()
        if not Watermark.Visible then return end
        wmFrames += 1
        local now = os.clock()
        if now - wmLastTime >= 0.5 then
            wmFps = math.floor((wmFrames / (now - wmLastTime)) + 0.5)
            wmFrames = 0
            wmLastTime = now
            local ping = 0
            pcall(function()
                ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
            end)
            local clockStr = os.date("%H:%M:%S")
            local text = wmCustomText or string.format("%s  |  %d FPS  |  %d ms  |  %s", title, wmFps, ping, clockStr)
            wmLabel.Text = text
            Watermark.Size = UDim2.fromOffset(math.max(180, (#text * 6) + 22), 26)
        end
    end))

    -- Notification Container (Bottom Right)
    local NotifHolder = create("Frame", {
        Name = "Notifications",
        Size = UDim2.new(0, 275, 1, -24),
        Position = UDim2.new(1, -287, 0, 12),
        BackgroundTransparency = 1,
        Parent = ScreenGui,
    })
    create("UIListLayout", {
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = NotifHolder,
    })

    -- Main Window
    local winW, winH = theme.WindowSize.X, theme.WindowSize.Y
    local Main = create("Frame", {
        Name = "Main",
        Size = UDim2.fromOffset(winW, winH),
        Position = UDim2.new(0.5, -winW / 2 + cascadeOffset, 0.5, -winH / 2 + cascadeOffset),
        BackgroundColor3 = theme.Bg,
        BorderSizePixel = 0,
        Active = true,
        ClipsDescendants = true,
        Parent = ScreenGui,
    })
    -- Invisible Modal button to unlock mouse cursor on PC first-person/shift-lock games
    local currentFontPresetName = "Gotham"
    local dropShadowEnabled = false
    local glassBlurEnabled = false
    local autoSaveEnabled = false
    local autoSaveName = "default"
    local autoSaveToken = 0

    -- Soft outer Drop Shadow frame behind Main
    local DropShadowFrame = create("Frame", {
        Name = "MenuLibDropShadow",
        Size = UDim2.fromOffset(winW + 16, winH + 16),
        Position = UDim2.new(0.5, -winW / 2 + cascadeOffset - 8, 0.5, -winH / 2 + cascadeOffset - 8),
        BackgroundColor3 = Color3.new(0, 0, 0),
        BackgroundTransparency = 0.65,
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 0,
        Parent = ScreenGui,
    })
    addCorner(DropShadowFrame, theme.CornerRadius + 6)
    track(Main:GetPropertyChangedSignal("Position"):Connect(function()
        DropShadowFrame.Position = UDim2.new(
            Main.Position.X.Scale, Main.Position.X.Offset - 8,
            Main.Position.Y.Scale, Main.Position.Y.Offset - 8
        )
    end))
    track(Main:GetPropertyChangedSignal("Size"):Connect(function()
        DropShadowFrame.Size = UDim2.fromOffset(Main.Size.X.Offset + 16, Main.Size.Y.Offset + 16)
    end))
    track(Main:GetPropertyChangedSignal("Visible"):Connect(function()
        DropShadowFrame.Visible = dropShadowEnabled and Main.Visible
    end))

    local WallpaperImage = create("ImageLabel", {
        Name = "MenuLibWallpaper",
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.fromOffset(0, 0),
        BackgroundTransparency = 1,
        Image = "",
        ImageTransparency = 0.86,
        ScaleType = Enum.ScaleType.Crop,
        Visible = false,
        ZIndex = 0,
        Parent = Main,
    })

    local GlassBlurObj = nil
    table.insert(DestroyHooks, function()
        if GlassBlurObj and GlassBlurObj.Parent then
            pcall(function() GlassBlurObj:Destroy() end)
        end
        GlassBlurObj = nil
    end)

    local uiSoundEnabled = false
    local uiSoundObj = nil
    table.insert(DestroyHooks, function()
        if uiSoundObj and uiSoundObj.Parent then
            pcall(function() uiSoundObj:Destroy() end)
        end
        uiSoundObj = nil
    end)

    local ModalUnlockBtn = create("TextButton", {
        Name = "ModalCursorUnlock",
        Size = UDim2.fromOffset(0, 0),
        Position = UDim2.fromOffset(0, 0),
        BackgroundTransparency = 1,
        Text = "",
        Modal = config.UnlockMouse ~= false,
        Active = false,
        Visible = true,
        ZIndex = 0,
        Parent = Main,
    })
    addCorner(Main, theme.CornerRadius)
    bindTheme(Main, "BackgroundColor3", "Bg")
    local mainStroke = addStroke(Main, theme.Stroke, theme.StrokeThickness, theme.StrokeTransparency)
    bindTheme(mainStroke, "Color", "Stroke")

    -- Isolated Auto UIScale for small screens / mobile (v3.7.0)
    local MainScale = create("UIScale", {
        Scale = 1,
        Parent = Main,
    })
    local autoScaleEnabled = config.AutoScale ~= false
    local externalScale = tonumber(config.ManualScale or config.Scale) or 1
    local function updateScale()
        local autoFactor = 1
        if autoScaleEnabled then
            local cam = workspace.CurrentCamera
            if cam then
                local vp = cam.ViewportSize
                local curW = math.max(Main.Size.X.Offset, 1)
                local curH = math.max(Main.Size.Y.Offset, 1)
                local sx = (vp.X * 0.92) / curW
                local sy = (vp.Y * 0.88) / curH
                autoFactor = math.clamp(math.min(sx, sy, 1), 0.55, 1)
            end
        end
        MainScale.Scale = math.clamp(autoFactor * externalScale, 0.35, 2.5)
    end
    updateScale()
    if workspace.CurrentCamera then
        track(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale))
    end

    -- Header
    local Header = create("Frame", {
        Name = "Header",
        Size = UDim2.new(1, 0, 0, theme.HeaderHeight),
        BackgroundColor3 = theme.Header,
        BorderSizePixel = 0,
        Active = true,
        Parent = Main,
    })
    addCorner(Header, theme.CornerRadius)
    bindTheme(Header, "BackgroundColor3", "Header")

    local headerBottomCover = create("Frame", {
        Size = UDim2.new(1, 0, 0, theme.CornerRadius),
        Position = UDim2.new(0, 0, 1, -theme.CornerRadius),
        BackgroundColor3 = theme.Header,
        BorderSizePixel = 0,
        Parent = Header,
    })
    bindTheme(headerBottomCover, "BackgroundColor3", "Header")

    local headerAccentLine = create("Frame", {
        Size = UDim2.new(1, 0, 0, 1),
        Position = UDim2.new(0, 0, 1, -1),
        BackgroundColor3 = theme.Accent,
        BackgroundTransparency = styleName == "Cyber" and 0.1 or 0.65,
        BorderSizePixel = 0,
        Parent = Header,
    })
    bindTheme(headerAccentLine, "BackgroundColor3", "Accent")

    local TitleLabel = create("TextLabel", {
        Size = UDim2.new(1, -120, 1, 0),
        Position = UDim2.fromOffset(14, 0),
        BackgroundTransparency = 1,
        Text = subtitle ~= "" and (title .. "  •  " .. subtitle) or title,
        TextColor3 = theme.Text,
        Font = theme.FontBold,
        TextSize = styleName == "Mobile" and 13 or 14,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = Header,
    })
    bindTheme(TitleLabel, "TextColor3", "Text")

    local HideBtn = create("TextButton", {
        Size = UDim2.fromOffset(24, 22),
        Position = UDim2.new(1, -90, 0.5, -11),
        BackgroundColor3 = theme.Element,
        Text = "H",
        TextColor3 = theme.Muted,
        Font = theme.FontBold,
        TextSize = 11,
        Parent = Header,
    })
    addCorner(HideBtn, 5)
    bindTheme(HideBtn, "BackgroundColor3", "Element")
    bindTheme(HideBtn, "TextColor3", "Muted")

    local MinBtn = create("TextButton", {
        Size = UDim2.fromOffset(24, 22),
        Position = UDim2.new(1, -61, 0.5, -11),
        BackgroundColor3 = theme.Element,
        Text = "_",
        TextColor3 = theme.Text,
        Font = theme.FontBold,
        TextSize = 13,
        Parent = Header,
    })
    addCorner(MinBtn, 5)
    bindTheme(MinBtn, "BackgroundColor3", "Element")
    bindTheme(MinBtn, "TextColor3", "Text")

    local CloseBtn = create("TextButton", {
        Size = UDim2.fromOffset(24, 22),
        Position = UDim2.new(1, -32, 0.5, -11),
        BackgroundColor3 = Color3.fromRGB(190, 62, 68),
        Text = "X",
        TextColor3 = Color3.new(1, 1, 1),
        Font = theme.FontBold,
        TextSize = 11,
        Parent = Header,
    })
    addCorner(CloseBtn, 5)

    makeDraggable(Header, Main)

    -- Resize Handle (Bottom-Right)
    local ResizeHandle = create("TextButton", {
        Name = "ResizeHandle",
        Size = UDim2.fromOffset(16, 16),
        Position = UDim2.new(1, -16, 1, -16),
        BackgroundTransparency = 1,
        Text = "◢",
        TextColor3 = theme.Muted,
        TextSize = 11,
        Font = theme.FontBold,
        ZIndex = 20,
        Parent = Main,
    })
    bindTheme(ResizeHandle, "TextColor3", "Muted")

    if config.Resizable ~= false then
        local resizing, rStart, startSize
        track(ResizeHandle.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                resizing = true
                rStart = input.Position
                startSize = Main.Size
                local endConn
                endConn = input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then
                        resizing = false
                        if endConn then endConn:Disconnect() end
                    end
                end)
                track(endConn)
            end
        end))
        track(UserInputService.InputChanged:Connect(function(input)
            if resizing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                local scale = math.max(MainScale.Scale, 0.1)
                local dx = (input.Position.X - rStart.X) / scale
                local dy = (input.Position.Y - rStart.Y) / scale
                local newW = math.clamp(startSize.X.Offset + dx, 360, 1000)
                local newH = math.clamp(startSize.Y.Offset + dy, 240, 720)
                Main.Size = UDim2.fromOffset(newW, newH)
            end
        end))
    else
        ResizeHandle.Visible = false
    end

    -- Floating Toggle Button (custom label + aliases + auto circle/pill width)
    local isTouchDevice = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
    local showFloating = config.FloatingButton
    if showFloating == nil then
        showFloating = theme.FloatingButtonDefault or isTouchDevice or true
    end

    local function deriveFloatingLabel(rawTitle)
        local clean = tostring(rawTitle or ""):gsub("^%s+", ""):gsub("%s+$", "")
        if clean == "" or clean == "MenuLib" then return "UI" end
        if #clean <= 4 then return clean:upper() end
        local words = {}
        for w in clean:gmatch("%S+") do
            table.insert(words, w)
        end
        if #words >= 2 then
            local a = words[1]:sub(1, 1):upper()
            local b = words[2]:sub(1, 1):upper()
            if a ~= "" and b ~= "" then return a .. b end
        end
        return clean:sub(1, 3):upper()
    end

    local function resolveFloatingText(explicit)
        local raw = explicit
        if raw == nil then
            raw = config.FloatingText
                or config.MiniText
                or config.ToggleText
                or config.FloatingTitle
                or config.FloatingButtonText
                or config.ButtonText
        end
        if type(raw) == "string" then
            local trimmed = raw:gsub("^%s+", ""):gsub("%s+$", "")
            if trimmed ~= "" then return trimmed end
        end
        return deriveFloatingLabel(title)
    end

    local function applyFloatingButtonLabel(btn, textVal)
        if not btn then return end
        local label = tostring(textVal or "UI"):gsub("^%s+", ""):gsub("%s+$", "")
        if label == "" then label = "UI" end
        btn.Text = label
        if #label <= 3 then
            btn.Size = UDim2.fromOffset(48, 48)
            btn.TextSize = 13
        else
            local pillW = math.clamp((#label * 8) + 26, 62, 144)
            btn.Size = UDim2.fromOffset(pillW, 42)
            btn.TextSize = (#label > 10) and 11 or 12
        end
    end

    local Window
    local FloatingBtn
    if showFloating then
        local initialFloatText = resolveFloatingText(nil)
        FloatingBtn = create("TextButton", {
            Name = "FloatingToggle",
            Size = UDim2.fromOffset(48, 48),
            Position = UDim2.new(0, 20, 0.5, -24),
            BackgroundColor3 = theme.Header,
            Text = initialFloatText,
            TextColor3 = theme.Accent,
            Font = theme.FontBold,
            TextSize = 13,
            TextWrapped = false,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Active = true,
            AutoButtonColor = false,
            ZIndex = 50,
            Parent = ScreenGui,
        })
        applyFloatingButtonLabel(FloatingBtn, initialFloatText)
        addCorner(FloatingBtn, 24)
        local fStroke = addStroke(FloatingBtn, theme.Accent, 1.5, 0.15, "Accent")
        bindTheme(FloatingBtn, "BackgroundColor3", "Header")
        bindTheme(FloatingBtn, "TextColor3", "Accent")
        bindTheme(fStroke, "Color", "Accent")
        FloatingBtn:SetAttribute("MenuLibManagedTap", true)
        makeDraggable(FloatingBtn, FloatingBtn, function()
            Window:Toggle()
        end, {
            TouchThreshold = tonumber(config.TouchDragThreshold) or 15,
            TapDebounce = 0.25,
            ClampToViewport = true,
        })
    end

    -- Navigation Area
    local TabContainer, PagesHolder
    if theme.Layout == "TopBar" then
        TabContainer = create("ScrollingFrame", {
            Name = "TopTabs",
        ClipsDescendants = true,
            Size = UDim2.new(1, -16, 0, 34),
            Position = UDim2.fromOffset(8, theme.HeaderHeight + 6),
            BackgroundColor3 = theme.Sidebar,
            BorderSizePixel = 0,
            ScrollBarThickness = 2,
            ScrollingDirection = Enum.ScrollingDirection.X,
            AutomaticCanvasSize = Enum.AutomaticSize.X,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            Parent = Main,
        })
        addCorner(TabContainer, 7)
        bindTheme(TabContainer, "BackgroundColor3", "Sidebar")
        create("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 6),
            Parent = TabContainer,
         SortOrder = Enum.SortOrder.LayoutOrder, })
        create("UIPadding", { PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6), Parent = TabContainer })

        PagesHolder = create("Frame", {
            Name = "Pages",
            Size = UDim2.new(1, -16, 1, -(theme.HeaderHeight + 52)),
            Position = UDim2.fromOffset(8, theme.HeaderHeight + 44),
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            ZIndex = 2,
            Parent = Main,
        })
    else
        local sidebarW = styleName == "Dashboard" and 138 or 132
        TabContainer = create("ScrollingFrame", {
            Name = "Sidebar",
        ClipsDescendants = true,
            Size = UDim2.new(0, sidebarW, 1, -(theme.HeaderHeight + 16)),
            Position = UDim2.fromOffset(8, theme.HeaderHeight + 8),
            BackgroundColor3 = theme.Sidebar,
            BorderSizePixel = 0,
            ScrollBarThickness = 2,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            Parent = Main,
        })
        addCorner(TabContainer, theme.ElementRadius)
        bindTheme(TabContainer, "BackgroundColor3", "Sidebar")
        local sbStroke = addStroke(TabContainer, theme.Stroke, 1, math.min(theme.StrokeTransparency + 0.15, 0.9))
        bindTheme(sbStroke, "Color", "Stroke")
        create("UIListLayout", { Padding = UDim.new(0, 5), Parent = TabContainer , SortOrder = Enum.SortOrder.LayoutOrder })
        create("UIPadding", {
            PaddingTop = UDim.new(0, 8),
            PaddingBottom = UDim.new(0, 8),
            PaddingLeft = UDim.new(0, 6),
            PaddingRight = UDim.new(0, 6),
            Parent = TabContainer,
        })

        PagesHolder = create("Frame", {
            Name = "Pages",
            Size = UDim2.new(1, -(sidebarW + 24), 1, -(theme.HeaderHeight + 16)),
            Position = UDim2.fromOffset(sidebarW + 16, theme.HeaderHeight + 8),
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            ZIndex = 2,
            Parent = Main,
        })
    end

    Window = {
        Tabs = {},
        Theme = theme,
        Flags = Flags,
        ScreenGui = ScreenGui,
        Main = Main,
        Visible = true,
        ConfigFolder = configFolder,
        CurrentTabIndex = 1,
    }

    function Window:SetAutoScale(enabled)
        autoScaleEnabled = enabled == true
        updateScale()
        return autoScaleEnabled
    end
    function Window:SetScale(scale)
        local n = tonumber(scale)
        if n and n == n then
            externalScale = math.clamp(n, 0.4, 2.5)
            updateScale()
        end
        return externalScale
    end
    function Window:GetScale()
        return MainScale.Scale, autoScaleEnabled, externalScale
    end

    local function applyShapeAndFont()
        -- Update corner radius pada Main, Header, dan seluruh elemen
        local mainCorner = Main:FindFirstChildOfClass("UICorner")
        if mainCorner then mainCorner.CornerRadius = UDim.new(0, theme.CornerRadius) end
        local headerCorner = Header:FindFirstChildOfClass("UICorner")
        if headerCorner then headerCorner.CornerRadius = UDim.new(0, theme.CornerRadius) end
        headerBottomCover.Size = UDim2.new(1, 0, 0, math.max(theme.CornerRadius, 1))
        headerBottomCover.Position = UDim2.new(0, 0, 1, -math.max(theme.CornerRadius, 1))

        for _, desc in ipairs(Main:GetDescendants()) do
            if desc:IsA("UICorner") and desc ~= mainCorner and desc ~= headerCorner then
                local p = desc.Parent
                -- Skip toggle switch oval/knob & badge pills that use half-height radius
                if p and p.Size.Y.Offset <= 22 and p.Size.X.Offset <= 44 then
                    local maxR = math.floor(math.min(p.Size.X.Offset, p.Size.Y.Offset) / 2)
                    desc.CornerRadius = UDim.new(0, math.min(theme.ElementRadius, maxR))
                else
                    desc.CornerRadius = UDim.new(0, theme.ElementRadius)
                end
            elseif desc:IsA("UIStroke") and desc ~= mainStroke then
                local sRole = desc:GetAttribute("StrokeRole")
                desc.Thickness = math.max(1, theme.StrokeThickness * 0.85)
                desc.Transparency = math.min(theme.StrokeTransparency + 0.15, 0.88)
                if sRole == "Accent" then
                    desc.Color = theme.Accent
                elseif sRole ~= "Custom" then
                    desc.Color = theme.Stroke
                end
            elseif desc:IsA("TextLabel") or desc:IsA("TextButton") or desc:IsA("TextBox") then
                local role = desc:GetAttribute("FontRole")
                if not role then
                    local f = desc.Font
                    if f == Enum.Font.GothamBold or f == Enum.Font.GothamBlack or f == Enum.Font.Arcade then
                        role = "bold"
                    elseif f == Enum.Font.GothamSemibold then
                        role = "semi"
                    else
                        role = "regular"
                    end
                    desc:SetAttribute("FontRole", role)
                end
                if role == "bold" then
                    desc.Font = theme.FontBold
                elseif role == "semi" then
                    desc.Font = theme.FontSemi
                else
                    desc.Font = theme.Font
                end
            end
        end
        mainStroke.Thickness = theme.StrokeThickness
        mainStroke.Transparency = theme.StrokeTransparency
    end

    local function applyThemeRefresh()
        for _, b in ipairs(ThemeBindings) do
            if b.inst and b.inst.Parent then
                local val = theme[b.role]
                b.inst[b.prop] = b.fn and b.fn(val, theme) or val
            end
        end
        for i, t in ipairs(Window.Tabs) do
            if i == Window.CurrentTabIndex then
                t.Button.BackgroundColor3 = theme.Accent
                t.Button.TextColor3 = getReadableTextColor(theme.Accent)
            else
                t.Button.BackgroundColor3 = theme.Element
                t.Button.TextColor3 = theme.Muted
            end
        end
        applyShapeAndFont()
    end

    function Window:SetAccent(newColor)
        if typeof(newColor) ~= "Color3" then return end
        theme.Accent = newColor
        if styleName == "Cyber" then
            theme.Stroke = newColor
        end
        applyThemeRefresh()
    end

    function Window:SetStyle(newStyleName)
        local preset = MenuLib.Presets[newStyleName]
        if not preset then return end
        styleName = newStyleName
        for k, v in pairs(preset) do
            theme[k] = v
        end
        mainStroke.Thickness = theme.StrokeThickness
        mainStroke.Transparency = theme.StrokeTransparency
        headerAccentLine.BackgroundTransparency = newStyleName == "Cyber" and 0.1 or 0.65
        applyThemeRefresh()
    end

    function Window:SetWatermark(enabled, customText)
        Watermark.Visible = enabled == true
        wmCustomText = customText
        if customText then
            wmLabel.Text = customText
            Watermark.Size = UDim2.fromOffset(math.max(160, (#customText * 6) + 22), 26)
        end
    end

    -- ===== v3.7.0 Layout Event Registry (unified, zero double-fire) =====
    local layoutChangeListeners = {}
    local currentLayoutMode = (theme.Layout == "TopBar") and "TopTabs" or "SidebarLeft"
    local sidebarCollapsed = false
    local isMinimized = false
    local function emitLayoutChanged(reason, extra)
        local info = {
            Reason = reason,
            Layout = currentLayoutMode,
            SidebarCollapsed = sidebarCollapsed,
            Minimized = isMinimized,
            PagesVisible = PagesHolder and PagesHolder.Visible or false,
            Extra = extra,
        }
        for i = #layoutChangeListeners, 1, -1 do
            local fn = layoutChangeListeners[i]
            if type(fn) == "function" then
                safeCall(fn, info)
            end
        end
        if type(config.OnLayoutChanged) == "function" then
            safeCall(config.OnLayoutChanged, info)
        end
    end
    function Window:OnLayoutChanged(fn)
        if type(fn) ~= "function" then
            return function() end
        end
        table.insert(layoutChangeListeners, fn)
        local active = true
        return function()
            if not active then return end
            active = false
            for i = #layoutChangeListeners, 1, -1 do
                if layoutChangeListeners[i] == fn then
                    table.remove(layoutChangeListeners, i)
                    break
                end
            end
        end
    end

    function Window:Toggle(state)
        if state == nil then
            Window.Visible = not Main.Visible
        else
            Window.Visible = state
        end
        Main.Visible = Window.Visible
        if ModalUnlockBtn and ModalUnlockBtn.Parent then
            ModalUnlockBtn.Visible = Window.Visible and (config.UnlockMouse ~= false)
        end
        if not Window.Visible then hideTooltip() end
    end

    function Window:Destroy()
        if not Alive then return end
        Alive = false
        for _, conn in ipairs(Connections) do
            if conn and conn.Connected then
                conn:Disconnect()
            end
        end
        Connections = {}
        for _, hook in ipairs(DestroyHooks) do
            safeCall(hook)
        end
        table.clear(layoutChangeListeners)
        ScreenGui:Destroy()
    end

    local NotifyMuted = false
    local NotifyTypes = {
        Info = Color3.fromRGB(88, 101, 242),
        Success = Color3.fromRGB(34, 197, 94),
        Warning = Color3.fromRGB(245, 158, 11),
        Error = Color3.fromRGB(239, 68, 68),
    }

    function Window:SetNotifyMuted(muted)
        NotifyMuted = muted == true
    end

    function Window:Notify(opts)
        if NotifyMuted then return end
        opts = opts or {}
        local nTitle = opts.Title or "Info"
        local nContent = opts.Content or ""
        local duration = tonumber(opts.Duration) or 3
        local nType = opts.Type or "Info"
        local accentColor = NotifyTypes[nType] or theme.Accent

        local Card = create("Frame", {
            Size = UDim2.new(1, 0, 0, 64),
            BackgroundColor3 = theme.Card,
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Parent = NotifHolder,
        })
        addCorner(Card, theme.ElementRadius)
        local stroke = addStroke(Card, accentColor, 1.2, 1)

        local bar = create("Frame", {
            Size = UDim2.new(0, 3, 1, -16),
            Position = UDim2.fromOffset(6, 6),
            BackgroundColor3 = accentColor,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Parent = Card,
        })
        addCorner(bar, 2)

        local countdown = create("Frame", {
            Size = UDim2.new(1, 0, 0, 2),
            Position = UDim2.new(0, 0, 1, -2),
            BackgroundColor3 = accentColor,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Parent = Card,
        })

        local tLabel = create("TextLabel", {
            Size = UDim2.new(1, -22, 0, 20),
            Position = UDim2.fromOffset(16, 6),
            BackgroundTransparency = 1,
            Text = nTitle,
            TextColor3 = theme.Text,
            TextTransparency = 1,
            Font = theme.FontBold,
            TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = Card,
        })
        local cLabel = create("TextLabel", {
            Size = UDim2.new(1, -22, 0, 28),
            Position = UDim2.fromOffset(16, 25),
            BackgroundTransparency = 1,
            Text = nContent,
            TextColor3 = theme.Muted,
            TextTransparency = 1,
            Font = theme.Font,
            TextSize = 11,
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            Parent = Card,
        })

        tween(Card, 0.2, { BackgroundTransparency = 0 })
        tween(stroke, 0.2, { Transparency = 0.35 })
        tween(bar, 0.2, { BackgroundTransparency = 0 })
        tween(countdown, 0.2, { BackgroundTransparency = 0.2 })
        tween(tLabel, 0.2, { TextTransparency = 0 })
        tween(cLabel, 0.2, { TextTransparency = 0 })
        TweenService:Create(countdown, TweenInfo.new(duration, Enum.EasingStyle.Linear), {
            Size = UDim2.new(0, 0, 0, 2),
        }):Play()

        task.delay(duration, function()
            if not Card.Parent then return end
            tween(Card, 0.2, { BackgroundTransparency = 1 })
            tween(stroke, 0.2, { Transparency = 1 })
            tween(bar, 0.2, { BackgroundTransparency = 1 })
            tween(countdown, 0.2, { BackgroundTransparency = 1 })
            tween(tLabel, 0.2, { TextTransparency = 1 })
            tween(cLabel, 0.2, { TextTransparency = 1 })
            task.wait(0.22)
            if Card.Parent then Card:Destroy() end
        end)
    end

    -- Config Save / Load / Delete / List
    local function safeIsFile(path)
        if type(isfile) ~= "function" then return false end
        local ok, res = pcall(isfile, path)
        return ok and res == true
    end

    local function safeIsFolder(path)
        if type(isfolder) ~= "function" then return false end
        local ok, res = pcall(isfolder, path)
        return ok and res == true
    end

    local function ensureConfigFolder()
        if type(isfolder) == "function" and type(makefolder) == "function" then
            if not safeIsFolder(configFolder) then
                pcall(makefolder, configFolder)
            end
        end
    end

    local function configPath(name)
        local safe = tostring(name or "default"):gsub("[^%w_%-]", "_")
        return configFolder .. "/" .. safe .. ".json"
    end

    local function buildConfigPayload()
        local data = {
            _MenuLib_Version = "3.7.0",
            _MenuLib_Layout = Window.GetLayout and Window:GetLayout() or nil,
            _MenuLib_Style = styleName,
            _MenuLib_Columns = theme.Columns or 1,
            _MenuLib_Font = currentFontPresetName,
            _MenuLib_SidebarCollapsed = Window.GetSidebarCollapsed and Window:GetSidebarCollapsed() or false,
            _MenuLib_Accent = serializeValue(theme.Accent),
            _MenuLib_Opacity = Main.BackgroundTransparency,
            _MenuLib_WinPos = { Main.Position.X.Scale, Main.Position.X.Offset, Main.Position.Y.Scale, Main.Position.Y.Offset },
            _MenuLib_WinSize = { Main.Size.X.Offset, Main.Size.Y.Offset },
            _MenuLib_DropShadow = dropShadowEnabled == true,
            _MenuLib_GlassBlur = glassBlurEnabled == true,
        }
        for k, v in pairs(Flags) do
            data[k] = serializeValue(v)
        end
        return data
    end

    local function applyConfigPayload(data)
        if data._MenuLib_Style and MenuLib.Presets[data._MenuLib_Style] then
            safeCall(Window.SetStyle, Window, data._MenuLib_Style)
        end
        if data._MenuLib_Font and Window.SetFontPreset then
            safeCall(Window.SetFontPreset, Window, data._MenuLib_Font)
        end
        if data._MenuLib_Accent then
            local ac = deserializeValue(data._MenuLib_Accent)
            if typeof(ac) == "Color3" then
                safeCall(Window.SetAccent, Window, ac)
            end
        end
        if data._MenuLib_SidebarCollapsed ~= nil and Window.SetSidebarCollapsed then
            safeCall(Window.SetSidebarCollapsed, Window, data._MenuLib_SidebarCollapsed == true)
        end
        if data._MenuLib_Layout and Window.SetLayout then
            safeCall(Window.SetLayout, Window, data._MenuLib_Layout)
        end
        if data._MenuLib_Columns and Window.SetColumns then
            safeCall(Window.SetColumns, Window, tonumber(data._MenuLib_Columns) or 1)
        end
        if type(data._MenuLib_Opacity) == "number" and Window.SetOpacity then
            safeCall(Window.SetOpacity, Window, 1 - data._MenuLib_Opacity)
        end
        if type(data._MenuLib_WinPos) == "table" and #data._MenuLib_WinPos == 4 then
            Main.Position = UDim2.new(data._MenuLib_WinPos[1], data._MenuLib_WinPos[2], data._MenuLib_WinPos[3], data._MenuLib_WinPos[4])
        end
        if type(data._MenuLib_WinSize) == "table" and #data._MenuLib_WinSize == 2 then
            local w = math.max(tonumber(data._MenuLib_WinSize[1]) or 420, 300)
            local h = math.max(tonumber(data._MenuLib_WinSize[2]) or 300, 220)
            Main.Size = UDim2.fromOffset(w, h)
        end
        if data._MenuLib_DropShadow ~= nil and Window.SetDropShadow then
            safeCall(Window.SetDropShadow, Window, data._MenuLib_DropShadow == true)
        end
        if data._MenuLib_GlassBlur ~= nil and Window.SetGlassBlur then
            safeCall(Window.SetGlassBlur, Window, data._MenuLib_GlassBlur == true)
        end
        for k, v in pairs(data) do
            if string.sub(tostring(k), 1, 9) ~= "_MenuLib_" then
                local decoded = deserializeValue(v)
                Flags[k] = decoded
                local ctrl = FlagControllers[k]
                if ctrl and ctrl.Set then
                    safeCall(ctrl.Set, ctrl, decoded)
                end
            end
        end
    end

    function Window:SaveConfig(name, silent)
        if not hasFS() then
            if not silent then
                Window:Notify({ Title = "Config", Content = "Executor tidak mendukung writefile/readfile.", Duration = 3 })
            end
            return false, "no_fs"
        end
        ensureConfigFolder()
        local targetPath = configPath(name)
        -- Backup previous valid file to .bak before overwriting
        if safeIsFile(targetPath) then
            local rOk, prev = pcall(readfile, targetPath)
            if rOk and type(prev) == "string" and prev ~= "" then
                pcall(writefile, targetPath .. ".bak", prev)
            end
        end
        local data = buildConfigPayload()
        local ok, encoded = pcall(HttpService.JSONEncode, HttpService, data)
        if not ok then return false, encoded end
        local wOk, wErr = pcall(writefile, targetPath, encoded)
        if wOk then
            if not silent then
                Window:Notify({ Title = "Config Saved", Content = "Tersimpan: " .. tostring(name or "default"), Duration = 2.5 })
            end
            return true
        end
        return false, wErr
    end

    function Window:LoadConfig(name)
        if not hasFS() then
            Window:Notify({ Title = "Config", Content = "Executor tidak mendukung readfile.", Duration = 3 })
            return false, "no_fs"
        end
        local path = configPath(name)
        if not safeIsFile(path) then
            Window:Notify({ Title = "Config", Content = "File tidak ditemukan: " .. tostring(name), Duration = 2.5 })
            return false, "not_found"
        end
        local ok, raw = pcall(readfile, path)
        if not ok then return false, raw end
        local dOk, data = pcall(HttpService.JSONDecode, HttpService, raw)
        if (not dOk or type(data) ~= "table") and safeIsFile(path .. ".bak") then
            local bOk, bRaw = pcall(readfile, path .. ".bak")
            if bOk then
                dOk, data = pcall(HttpService.JSONDecode, HttpService, bRaw)
            end
        end
        if not dOk or type(data) ~= "table" then return false, "bad_json" end
        pushUndoSnapshot("ConfigLoad")
        applyConfigPayload(data)
        Window:Notify({ Title = "Config Loaded", Content = "Dimuat: " .. tostring(name or "default"), Duration = 2.5 })
        return true
    end

    function Window:DeleteConfig(name)
        if type(delfile) ~= "function" or not hasFS() then return false end
        local path = configPath(name)
        if safeIsFile(path) then
            local ok = pcall(delfile, path)
            return ok
        end
        return false
    end

    function Window:ListConfigs()
        if type(listfiles) ~= "function" then return {} end
        ensureConfigFolder()
        local ok, files = pcall(listfiles, configFolder)
        if not ok or type(files) ~= "table" then return {} end
        local names = {}
        for _, f in ipairs(files) do
            local base = tostring(f):match("([^/\\]+)%.json$")
            if base then table.insert(names, base) end
        end
        return names
    end

    local savedHeight = theme.WindowSize.Y
    local confirmOnClose = (config.ConfirmOnClose ~= nil) and (config.ConfirmOnClose == true) or isTouchDevice
    local closeConfirmOverlay = nil

    function Window:SetConfirmOnClose(enabled)
        confirmOnClose = enabled == true
        return confirmOnClose
    end

    local function dismissCloseConfirm()
        if closeConfirmOverlay and closeConfirmOverlay.Parent then
            closeConfirmOverlay.Visible = false
        end
    end

    local function ensureCloseConfirmOverlay()
        if closeConfirmOverlay and closeConfirmOverlay.Parent then
            return closeConfirmOverlay
        end
        closeConfirmOverlay = create("Frame", {
            Name = "CloseConfirmOverlay",
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundColor3 = Color3.new(0, 0, 0),
            BackgroundTransparency = 0.45,
            BorderSizePixel = 0,
            Active = true,
            Visible = false,
            ZIndex = 90,
            Parent = Main,
        })
        addCorner(closeConfirmOverlay, theme.CornerRadius)

        local dialog = create("Frame", {
            Name = "Dialog",
            Size = UDim2.fromOffset(256, 118),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            BackgroundColor3 = theme.Card,
            BorderSizePixel = 0,
            ZIndex = 91,
            Parent = closeConfirmOverlay,
        })
        addCorner(dialog, 10)
        bindTheme(dialog, "BackgroundColor3", "Card")
        local dStroke = addStroke(dialog, theme.Accent, 1.2, 0.25, "Accent")
        bindTheme(dStroke, "Color", "Accent")

        local dTitle = create("TextLabel", {
            Size = UDim2.new(1, -24, 0, 26),
            Position = UDim2.fromOffset(12, 12),
            BackgroundTransparency = 1,
            Text = "Tutup " .. title .. "?",
            TextColor3 = theme.Text,
            Font = theme.FontBold,
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 92,
            Parent = dialog,
        })
        bindTheme(dTitle, "TextColor3", "Text")

        local dDesc = create("TextLabel", {
            Size = UDim2.new(1, -24, 0, 28),
            Position = UDim2.fromOffset(12, 38),
            BackgroundTransparency = 1,
            Text = "UI akan dihancurkan. Yakin mau tutup?",
            TextColor3 = theme.Muted,
            Font = theme.Font,
            TextSize = 11,
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 92,
            Parent = dialog,
        })
        bindTheme(dDesc, "TextColor3", "Muted")

        local cancelBtn = create("TextButton", {
            Name = "CancelCloseBtn",
            Size = UDim2.new(0.5, -16, 0, 30),
            Position = UDim2.new(0, 12, 1, -40),
            BackgroundColor3 = theme.Element,
            Text = "Batal",
            TextColor3 = theme.Text,
            Font = theme.FontSemi,
            TextSize = 12,
            ZIndex = 92,
            Parent = dialog,
        })
        addCorner(cancelBtn, 6)
        bindTheme(cancelBtn, "BackgroundColor3", "Element")
        bindTheme(cancelBtn, "TextColor3", "Text")
        bindHover(cancelBtn, "Element", "ElementHover")

        local confirmBtn = create("TextButton", {
            Name = "ConfirmCloseBtn",
            Size = UDim2.new(0.5, -16, 0, 30),
            Position = UDim2.new(0.5, 4, 1, -40),
            BackgroundColor3 = Color3.fromRGB(190, 62, 68),
            Text = "Tutup",
            TextColor3 = Color3.new(1, 1, 1),
            Font = theme.FontBold,
            TextSize = 12,
            ZIndex = 92,
            Parent = dialog,
        })
        addCorner(confirmBtn, 6)

        track(cancelBtn.MouseButton1Click:Connect(dismissCloseConfirm))
        track(confirmBtn.MouseButton1Click:Connect(function()
            dismissCloseConfirm()
            Window:Destroy()
        end))
        return closeConfirmOverlay
    end

    function Window:RequestClose()
        if not confirmOnClose then
            Window:Destroy()
            return
        end
        if isMinimized then
            Window:SetMinimized(false)
        end
        local ov = ensureCloseConfirmOverlay()
        ov.Visible = true
    end

    function Window:SetMinimized(state)
        isMinimized = state == true
        if isMinimized then
            dismissCloseConfirm()
            savedHeight = Main.Size.Y.Offset
            TabContainer.Visible = false
            PagesHolder.Visible = false
            ResizeHandle.Visible = false
            tween(Main, 0.16, { Size = UDim2.fromOffset(Main.Size.X.Offset, theme.HeaderHeight) })
            MinBtn.Text = "+"
        else
            tween(Main, 0.16, { Size = UDim2.fromOffset(Main.Size.X.Offset, math.max(savedHeight, 240)) })
            TabContainer.Visible = true
            PagesHolder.Visible = true
            ResizeHandle.Visible = (config.Resizable ~= false)
            MinBtn.Text = "_"
        end
        emitLayoutChanged("SetMinimized")
    end

    track(MinBtn.MouseButton1Click:Connect(function()
        Window:SetMinimized(not isMinimized)
    end))

    track(HideBtn.MouseButton1Click:Connect(function()
        Window:Toggle(false)
        local miniLabel = (FloatingBtn and FloatingBtn.Text ~= "" and FloatingBtn.Text) or "UI"
        Window:Notify({
            Title = title,
            Content = "UI disembunyikan. Tap tombol [" .. miniLabel .. "] atau tekan " .. toggleKey.Name .. ".",
            Type = "Info",
            Duration = 2.2,
        })
    end))
    bindHover(HideBtn, "Element", "ElementHover")
    bindHover(MinBtn, "Element", "ElementHover")
    track(CloseBtn.MouseButton1Click:Connect(function()
        Window:RequestClose()
    end))

    track(UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if not gameProcessed and not UserInputService:GetFocusedTextBox() and input.KeyCode == toggleKey then
            Window:Toggle()
        end
    end))

    -- Tab Builder (v3.7.0: optional tabOpts + exposed Tab.Page / Tab.Button / Tab:SetTitle)
    local onTabSelectedHook = nil
    local rebuildDynamicNavRef = nil
    local syncHeaderDropdownLabelRef = nil
    function Window:CreateTab(tabName, iconId, tabOpts)
        tabOpts = (type(tabOpts) == "table") and tabOpts or {}
        local isTop = theme.Layout == "TopBar"
        local hasIcon = type(iconId) == "string" and iconId ~= ""
        local TabBtn = create("TextButton", {
            Size = isTop and UDim2.new(0, 96, 0, 24) or UDim2.new(1, 0, 0, 32),
            BackgroundColor3 = theme.Element,
            Text = hasIcon and ("   " .. tabName) or tabName,
            TextColor3 = theme.Muted,
            Font = theme.FontSemi,
            TextSize = 12,
            TextWrapped = true,
            AutoButtonColor = false,
            Parent = TabContainer,
        })
        addCorner(TabBtn, theme.ElementRadius)
        TabBtn:SetAttribute("TabLabel", tabName)
        if hasIcon then
            local iconImg = create("ImageLabel", {
                Name = "TabIcon",
                Size = UDim2.fromOffset(16, 16),
                Position = UDim2.new(0, 8, 0.5, -8),
                BackgroundTransparency = 1,
                Image = iconId,
                ImageColor3 = theme.Text,
                Parent = TabBtn,
            })
            bindTheme(iconImg, "ImageColor3", "Text")
        end

        local pageAutoCanvas = tabOpts.AutomaticCanvasSize
        if pageAutoCanvas == nil then
            pageAutoCanvas = (tabOpts.AutoCanvas == false) and Enum.AutomaticSize.None or Enum.AutomaticSize.Y
        end
        local pageScrollEnabled = (tabOpts.ScrollingEnabled ~= false)
        local Page = create("ScrollingFrame", {
            ClipsDescendants = true,
            Name = tabName .. "_Page",
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            ScrollBarThickness = pageScrollEnabled and 3 or 0,
            ScrollingEnabled = pageScrollEnabled,
            ScrollBarImageColor3 = theme.Accent,
            Visible = false,
            AutomaticCanvasSize = pageAutoCanvas,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            Parent = PagesHolder,
        })
        bindTheme(Page, "ScrollBarImageColor3", "Accent")

        local columns = {}
        local colCount = theme.Columns or 1
        if colCount == 2 then
            local LeftCol = create("Frame", {
                Size = UDim2.new(0.5, -5, 0, 0),
                Position = UDim2.fromOffset(0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Parent = Page,
            })
            create("UIListLayout", { Padding = UDim.new(0, 7), Parent = LeftCol , SortOrder = Enum.SortOrder.LayoutOrder })

            local RightCol = create("Frame", {
                Size = UDim2.new(0.5, -5, 0, 0),
                Position = UDim2.new(0.5, 5, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Parent = Page,
            })
            create("UIListLayout", { Padding = UDim.new(0, 7), Parent = RightCol , SortOrder = Enum.SortOrder.LayoutOrder })

            columns = { LeftCol, RightCol }
        else
            create("UIListLayout", { Padding = UDim.new(0, 7), Parent = Page , SortOrder = Enum.SortOrder.LayoutOrder })
            create("UIPadding", { PaddingRight = UDim.new(0, 6), PaddingBottom = UDim.new(0, 8), Parent = Page })
            columns = { Page }
        end

        local tabIndex = #Window.Tabs + 1
        local function selectTab()
            Window.CurrentTabIndex = tabIndex
            for _, t in ipairs(Window.Tabs) do
                t.Page.Visible = false
                tween(t.Button, 0.14, { BackgroundColor3 = theme.Element, TextColor3 = theme.Muted })
            end
            Page.Visible = true
            tween(TabBtn, 0.14, { BackgroundColor3 = theme.Accent, TextColor3 = getReadableTextColor(theme.Accent) })
            if onTabSelectedHook then
                safeCall(onTabSelectedHook, tabIndex, tabName)
            end
        end

        track(TabBtn.MouseButton1Click:Connect(selectTab))
        track(TabBtn.MouseEnter:Connect(function()
            if Window.CurrentTabIndex ~= tabIndex and isAlive(TabBtn) then
                tween(TabBtn, 0.12, { BackgroundColor3 = theme.ElementHover or theme.Card })
            end
        end))
        track(TabBtn.MouseLeave:Connect(function()
            if Window.CurrentTabIndex ~= tabIndex and isAlive(TabBtn) then
                tween(TabBtn, 0.12, { BackgroundColor3 = theme.Element })
            end
        end))
        table.insert(Window.Tabs, { Button = TabBtn, Page = Page, Name = tabName, Icon = iconId, Select = selectTab, Columns = columns })
        if #Window.Tabs == 1 then selectTab() end

        local nextCol = 1
        local function getParentCol(columnIndex)
            if colCount == 1 then return columns[1] end
            if columnIndex == 1 or columnIndex == 2 then
                return columns[columnIndex]
            end
            local chosen = columns[nextCol]
            nextCol = (nextCol == 1) and 2 or 1
            return chosen
        end

        local Tab = {}

        local function attachElements(parentContainer)
            local Container = {}

            function Container:AddSection(text)
                local holder = create("Frame", {
                    Size = UDim2.new(1, 0, 0, 22),
                    BackgroundTransparency = 1,
                    Parent = parentContainer,
                })
                local lbl = create("TextLabel", {
                    Size = UDim2.new(1, -4, 1, 0),
                    Position = UDim2.fromOffset(2, 0),
                    BackgroundTransparency = 1,
                    Text = string.upper(text or "SECTION"),
                    TextColor3 = theme.Accent,
                    Font = theme.FontBold,
                    TextSize = 11,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = holder,
                })
                bindTheme(lbl, "TextColor3", "Accent")
                return holder
            end

            function Container:AddLabel(text)
                local label = create("TextLabel", {
                    Size = UDim2.new(1, 0, 0, 24),
                    BackgroundColor3 = theme.Card,
                    Text = "  " .. (text or ""),
                    TextColor3 = theme.Muted,
                    Font = theme.Font,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = parentContainer,
                })
                addCorner(label, theme.ElementRadius)
                bindTheme(label, "BackgroundColor3", "Card")
                bindTheme(label, "TextColor3", "Muted")
                local api = {}
                function api:Set(newText)
                    label.Text = "  " .. tostring(newText)
                end
                return api
            end

            function Container:AddParagraph(pTitle, pContent)
                local box = create("Frame", {
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = theme.Card,
                    Parent = parentContainer,
                })
                addCorner(box, theme.ElementRadius)
                bindTheme(box, "BackgroundColor3", "Card")
                local pStroke = addStroke(box, theme.Stroke, 1, math.min(theme.StrokeTransparency + 0.15, 0.9))
                bindTheme(pStroke, "Color", "Stroke")
                create("UIListLayout", { Padding = UDim.new(0, 3), Parent = box , SortOrder = Enum.SortOrder.LayoutOrder })
                create("UIPadding", {
                    PaddingTop = UDim.new(0, 8),
                    PaddingBottom = UDim.new(0, 8),
                    PaddingLeft = UDim.new(0, 10),
                    PaddingRight = UDim.new(0, 10),
                    Parent = box,
                })

                local tLbl = create("TextLabel", {
                    Size = UDim2.new(1, 0, 0, 16),
                    BackgroundTransparency = 1,
                    Text = pTitle or "Info",
                    TextColor3 = theme.Text,
                    Font = theme.FontBold,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = box,
                })
                bindTheme(tLbl, "TextColor3", "Text")

                local cLbl = create("TextLabel", {
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Text = pContent or "",
                    TextColor3 = theme.Muted,
                    Font = theme.Font,
                    TextSize = 11,
                    TextWrapped = true,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = box,
                })
                bindTheme(cLbl, "TextColor3", "Muted")

                local api = {}
                function api:Set(newTitle, newContent)
                    if newTitle ~= nil then tLbl.Text = tostring(newTitle) end
                    if newContent ~= nil then cLbl.Text = tostring(newContent) end
                end
                return api
            end

            function Container:AddButton(text, callback, customColor)
                local hasGrad = isGradientSpec(customColor)
                local hasSolid = typeof(customColor) == "Color3"
                local hasColor = hasGrad or hasSolid
                local baseBg = hasGrad and Color3.new(1, 1, 1) or (hasSolid and customColor or theme.Element)
                local hoverBg = hasSolid and customColor:Lerp(Color3.new(1, 1, 1), 0.15) or theme.ElementHover
                local strokeCol = hasGrad and customColor.From or (hasSolid and customColor:Lerp(Color3.new(1, 1, 1), 0.35) or theme.Stroke)

                local btn = create("TextButton", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight),
                    BackgroundColor3 = baseBg,
                    Text = text or "Button",
                    TextColor3 = hasColor and getReadableTextColor(customColor) or theme.Text,
                    Font = theme.FontSemi,
                    TextSize = 12,
                    AutoButtonColor = false,
                    Parent = parentContainer,
                })
                addCorner(btn, theme.ElementRadius)
                local bScale = addScale(btn, 1)
                if hasGrad then
                    addGradient(btn, customColor.From, customColor.To, 0)
                elseif not hasSolid then
                    bindTheme(btn, "BackgroundColor3", "Element")
                    bindTheme(btn, "TextColor3", "Text")
                end
                local bStroke = addStroke(btn, hasGrad and Color3.new(1, 1, 1) or strokeCol, hasColor and 1.3 or 1, hasColor and 0.25 or math.min(theme.StrokeTransparency + 0.15, 0.9))
                if hasGrad then
                    addGradient(bStroke, customColor.To, customColor.From, 45)
                elseif not hasSolid then
                    bindTheme(bStroke, "Color", "Stroke")
                end

                btn.MouseEnter:Connect(function()
                    tween(bStroke, 0.12, { Transparency = 0.05 })
                    if not hasGrad then
                        tween(btn, 0.12, { BackgroundColor3 = hasSolid and hoverBg or theme.ElementHover })
                    end
                end)
                btn.MouseLeave:Connect(function()
                    tween(bStroke, 0.14, { Transparency = hasColor and 0.25 or math.min(theme.StrokeTransparency + 0.15, 0.9) })
                    if not hasGrad then
                        tween(btn, 0.14, { BackgroundColor3 = hasSolid and baseBg or theme.Element })
                    end
                end)
                btn.MouseButton1Click:Connect(function()
                    tween(bScale, 0.07, { Scale = 0.96 })
                    task.delay(0.08, function()
                        if bScale.Parent then
                            tween(bScale, 0.16, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                        end
                    end)
                    safeCall(callback)
                end)
                return btn
            end

            function Container:AddToggle(text, default, callback, flag, customColor)
                local hasGrad = isGradientSpec(customColor)
                local activeColor = (typeof(customColor) == "Color3") and customColor or nil
                local state = default == true
                local fKey = makeFlagKey(flag, "toggle_" .. tostring(text))
                Flags[fKey] = state

                local row = create("Frame", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight),
                    BackgroundColor3 = theme.Element,
                    Parent = parentContainer,
                })
                addCorner(row, theme.ElementRadius)
                bindTheme(row, "BackgroundColor3", "Element")
                local rowStroke = addStroke(
                    row,
                    hasGrad and Color3.new(1, 1, 1) or (activeColor or theme.Accent),
                    state and 1.3 or 1,
                    state and 0.25 or 0.85
                )
                if hasGrad then
                    addGradient(rowStroke, customColor.From, customColor.To, 0)
                elseif not activeColor then
                    bindTheme(rowStroke, "Color", "Accent")
                end

                local lbl = create("TextLabel", {
                    Size = UDim2.new(1, -60, 1, 0),
                    Position = UDim2.fromOffset(12, 0),
                    BackgroundTransparency = 1,
                    Text = text or "Toggle",
                    TextColor3 = state and theme.Text or theme.Muted,
                    Font = theme.Font,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Parent = row,
                })

                local switch = create("TextButton", {
                    Size = UDim2.fromOffset(42, 20),
                    Position = UDim2.new(1, -52, 0.5, -10),
                    BackgroundColor3 = state and (hasGrad and Color3.new(1, 1, 1) or (activeColor or theme.Accent)) or Color3.fromRGB(62, 65, 78),
                    Text = "",
                    AutoButtonColor = false,
                    Parent = row,
                })
                addCorner(switch, 10)
                local swGrad
                if hasGrad then
                    swGrad = addGradient(switch, customColor.From, customColor.To, 0)
                    swGrad.Enabled = state
                elseif not activeColor then
                    bindTheme(switch, "BackgroundColor3", "Accent", function(accent)
                        return state and accent or Color3.fromRGB(62, 65, 78)
                    end)
                end

                local knob = create("Frame", {
                    Size = UDim2.fromOffset(14, 14),
                    Position = state and UDim2.fromOffset(25, 3) or UDim2.fromOffset(3, 3),
                    BackgroundColor3 = Color3.new(1, 1, 1),
                    Parent = switch,
                })
                addCorner(knob, 7)

                local function applyState(trigger)
                    Flags[fKey] = state
                    if hasGrad and swGrad then
                        swGrad.Enabled = state
                    end
                    tween(switch, 0.16, {
                        BackgroundColor3 = state and (hasGrad and Color3.new(1, 1, 1) or (activeColor or theme.Accent)) or Color3.fromRGB(62, 65, 78),
                    })
                    tween(knob, 0.2, {
                        Position = state and UDim2.fromOffset(25, 3) or UDim2.fromOffset(3, 3),
                    }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                    tween(rowStroke, 0.18, {
                        Transparency = state and 0.22 or 0.85,
                        Thickness = state and 1.3 or 1,
                    })
                    tween(lbl, 0.15, { TextColor3 = state and theme.Text or theme.Muted })
                    if trigger then safeCall(callback, state) end
                end

                switch.MouseButton1Click:Connect(function()
                    state = not state
                    applyState(true)
                end)

                local api = {}
                function api:Set(newVal, silent)
                    state = newVal == true
                    applyState(not silent)
                end
                function api:Get() return state end
                FlagControllers[fKey] = api
                return api
            end

            function Container:AddSlider(text, min, max, default, callback, flag, customColor)
                local hasGrad = isGradientSpec(customColor)
                local barColor = (typeof(customColor) == "Color3") and customColor or nil
                min = min or 0
                max = max or 100
                local value = math.clamp(default or min, min, max)
                local fKey = makeFlagKey(flag, "slider_" .. tostring(text))
                Flags[fKey] = value

                local function dynamicColor(rel)
                    if hasGrad then
                        return customColor.From:Lerp(customColor.To, rel)
                    end
                    return barColor or theme.Accent
                end

                local initRel = (max > min) and ((value - min) / (max - min)) or 0
                local row = create("Frame", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight + 14),
                    BackgroundColor3 = theme.Element,
                    Parent = parentContainer,
                })
                addCorner(row, theme.ElementRadius)
                bindTheme(row, "BackgroundColor3", "Element")
                local rowStroke = addStroke(row, dynamicColor(initRel), 1, 0.82)

                local label = create("TextLabel", {
                    Size = UDim2.new(1, -24, 0, 20),
                    Position = UDim2.fromOffset(12, 5),
                    BackgroundTransparency = 1,
                    Text = (text or "Slider") .. ": " .. tostring(value),
                    TextColor3 = theme.Text,
                    Font = theme.Font,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = row,
                })
                bindTheme(label, "TextColor3", "Text")

                local bar = create("Frame", {
                    Size = UDim2.new(1, -24, 0, 8),
                    Position = UDim2.new(0, 12, 1, -16),
                    BackgroundColor3 = Color3.fromRGB(58, 60, 74),
                    Parent = row,
                })
                addCorner(bar, 4)

                local fill = create("Frame", {
                    Size = UDim2.new(initRel, 0, 1, 0),
                    BackgroundColor3 = dynamicColor(initRel),
                    Parent = bar,
                })
                addCorner(fill, 4)
                if not barColor and not hasGrad then
                    bindTheme(fill, "BackgroundColor3", "Accent")
                end
                local thumb = create("Frame", {
                    Size = UDim2.fromOffset(12, 12),
                    Position = UDim2.new(1, -6, 0.5, -6),
                    BackgroundColor3 = Color3.new(1, 1, 1),
                    Parent = fill,
                })
                addCorner(thumb, 6)
                local tStroke = addStroke(thumb, dynamicColor(initRel), 1.6, 0.08)

                local sliding = false
                local function updateFromX(x)
                    local rel = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
                    value = math.floor(min + (max - min) * rel + 0.5)
                    Flags[fKey] = value
                    local col = dynamicColor(rel)
                    fill.Size = UDim2.new(rel, 0, 1, 0)
                    fill.BackgroundColor3 = col
                    tStroke.Color = col
                    rowStroke.Color = col
                    label.Text = (text or "Slider") .. ": " .. tostring(value)
                    safeCall(callback, value)
                end

                track(bar.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        sliding = true
                        tween(thumb, 0.12, { Size = UDim2.fromOffset(16, 16), Position = UDim2.new(1, -8, 0.5, -8) })
                        tween(rowStroke, 0.12, { Transparency = 0.2 })
                        updateFromX(input.Position.X)
                    end
                end))
                track(UserInputService.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        if sliding then
                            sliding = false
                            tween(thumb, 0.14, { Size = UDim2.fromOffset(12, 12), Position = UDim2.new(1, -6, 0.5, -6) })
                            tween(rowStroke, 0.18, { Transparency = 0.82 })
                        end
                    end
                end))
                track(UserInputService.InputChanged:Connect(function(input)
                    if sliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                        updateFromX(input.Position.X)
                    end
                end))

                local api = {}
                function api:Set(val, silent)
                    value = math.clamp(tonumber(val) or min, min, max)
                    Flags[fKey] = value
                    local rel = (max > min) and ((value - min) / (max - min)) or 0
                    local col = dynamicColor(rel)
                    fill.Size = UDim2.new(rel, 0, 1, 0)
                    fill.BackgroundColor3 = col
                    tStroke.Color = col
                    rowStroke.Color = col
                    label.Text = (text or "Slider") .. ": " .. tostring(value)
                    if not silent then safeCall(callback, value) end
                end
                function api:Get() return value end
                FlagControllers[fKey] = api
                return api
            end

            local function createDropdownBase(text, options, isMulti, defaultVal, callback, flag)
                options = options or {}
                local fKey = makeFlagKey(flag, (isMulti and "multi_" or "drop_") .. tostring(text))
                local selectedSingle = (not isMulti) and (defaultVal or options[1] or "None") or nil
                local selectedMap = {}
                if isMulti then
                    if type(defaultVal) == "table" then
                        for _, v in ipairs(defaultVal) do selectedMap[tostring(v)] = true end
                    end
                    Flags[fKey] = {}
                else
                    Flags[fKey] = selectedSingle
                end

                local expanded = false
                local maxListHeight = 140

                local wrapper = create("Frame", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight),
                    BackgroundColor3 = theme.Element,
                    ClipsDescendants = true,
                    Parent = parentContainer,
                })
                addCorner(wrapper, theme.ElementRadius)
                bindTheme(wrapper, "BackgroundColor3", "Element")

                local headerBtn = create("TextButton", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight),
                    BackgroundTransparency = 1,
                    Text = "",
                    Parent = wrapper,
                })

                local function formatTitle()
                    if isMulti then
                        local items = {}
                        for _, o in ipairs(options) do
                            if selectedMap[tostring(o)] then table.insert(items, tostring(o)) end
                        end
                        Flags[fKey] = items
                        local preview = (#items == 0) and "None" or table.concat(items, ", ")
                        return (text or "MultiDropdown") .. ": " .. preview
                    end
                    Flags[fKey] = selectedSingle
                    return (text or "Dropdown") .. ": " .. tostring(selectedSingle)
                end

                local titleLbl = create("TextLabel", {
                    Size = UDim2.new(1, -34, 1, 0),
                    Position = UDim2.fromOffset(12, 0),
                    BackgroundTransparency = 1,
                    Text = formatTitle(),
                    TextColor3 = theme.Text,
                    Font = theme.Font,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Parent = headerBtn,
                })
                bindTheme(titleLbl, "TextColor3", "Text")

                local arrow = create("TextLabel", {
                    Size = UDim2.fromOffset(24, theme.ElementHeight),
                    Position = UDim2.new(1, -28, 0, 0),
                    BackgroundTransparency = 1,
                    Text = "v",
                    TextColor3 = theme.Muted,
                    Font = theme.FontBold,
                    TextSize = 11,
                    Parent = headerBtn,
                })
                bindTheme(arrow, "TextColor3", "Muted")

                local searchBox = create("TextBox", {
                    Size = UDim2.new(1, -12, 0, 24),
                    Position = UDim2.fromOffset(6, theme.ElementHeight + 2),
                    BackgroundColor3 = theme.Card,
                    Text = "",
                    PlaceholderText = "Cari opsi...",
                    PlaceholderColor3 = theme.Muted,
                    TextColor3 = theme.Text,
                    Font = theme.Font,
                    TextSize = 11,
                    ClearTextOnFocus = false,
                    Visible = false,
                    Parent = wrapper,
                })
                addCorner(searchBox, 5)
                bindTheme(searchBox, "BackgroundColor3", "Card")
                bindTheme(searchBox, "TextColor3", "Text")

                local scroll = create("ScrollingFrame", {
                    ClipsDescendants = true,
                    Size = UDim2.new(1, -12, 0, 0),
                    Position = UDim2.fromOffset(6, theme.ElementHeight + 30),
                    BackgroundTransparency = 1,
                    ScrollBarThickness = 2,
                    ScrollBarImageColor3 = theme.Accent,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    CanvasSize = UDim2.new(0, 0, 0, 0),
                    Visible = false,
                    Parent = wrapper,
                })
                bindTheme(scroll, "ScrollBarImageColor3", "Accent")
                create("UIListLayout", { Padding = UDim.new(0, 3), Parent = scroll , SortOrder = Enum.SortOrder.LayoutOrder })

                local visibleCount = 0
                local function applyWrapperSize()
                    if not expanded then
                        searchBox.Visible = false
                        scroll.Visible = false
                        wrapper.Size = UDim2.new(1, 0, 0, theme.ElementHeight)
                    else
                        searchBox.Visible = true
                        scroll.Visible = true
                        local contentH = math.min((visibleCount * 28) + math.max(visibleCount - 1, 0) * 3, maxListHeight)
                        scroll.Size = UDim2.new(1, -12, 0, math.max(contentH, 28))
                        wrapper.Size = UDim2.new(1, 0, 0, theme.ElementHeight + 36 + math.max(contentH, 28))
                    end
                end

                local function rebuild(opts, filter)
                    options = opts or options
                    local q = string.lower(tostring(filter or ""))
                    for _, child in ipairs(scroll:GetChildren()) do
                        if child:IsA("TextButton") then child:Destroy() end
                    end
                    visibleCount = 0
                    for _, opt in ipairs(options) do
                        local labelStr = tostring(opt)
                        if q == "" or string.find(string.lower(labelStr), q, 1, true) then
                            visibleCount += 1
                            local isSelected = isMulti and selectedMap[labelStr] or (opt == selectedSingle)
                            local optBtn = create("TextButton", {
                                Size = UDim2.new(1, -4, 0, 26),
                                BackgroundColor3 = theme.Card,
                                Text = (isMulti and (isSelected and "[x] " or "[ ] ") or "") .. labelStr,
                                TextColor3 = isSelected and theme.Accent or theme.Text,
                                Font = theme.Font,
                                TextSize = 11,
                                TextXAlignment = Enum.TextXAlignment.Left,
                                Parent = scroll,
                            })
                            create("UIPadding", { PaddingLeft = UDim.new(0, 8), Parent = optBtn })
                            addCorner(optBtn, 4)
                            optBtn.MouseButton1Click:Connect(function()
                                if isMulti then
                                    selectedMap[labelStr] = not selectedMap[labelStr]
                                    titleLbl.Text = formatTitle()
                                    rebuild(options, searchBox.Text)
                                    safeCall(callback, Flags[fKey])
                                else
                                    selectedSingle = opt
                                    titleLbl.Text = formatTitle()
                                    expanded = false
                                    arrow.Text = "v"
                                    applyWrapperSize()
                                    rebuild(options, "")
                                    searchBox.Text = ""
                                    safeCall(callback, selectedSingle)
                                end
                            end)
                        end
                    end
                    if expanded then applyWrapperSize() end
                end

                searchBox:GetPropertyChangedSignal("Text"):Connect(function()
                    rebuild(options, searchBox.Text)
                end)

                headerBtn.MouseButton1Click:Connect(function()
                    expanded = not expanded
                    arrow.Text = expanded and "^" or "v"
                    if expanded then rebuild(options, searchBox.Text) end
                    applyWrapperSize()
                end)

                rebuild(options, "")

                local api = {}
                function api:Refresh(newOpts, newDefault)
                    options = newOpts or options
                    if newDefault ~= nil then
                        if isMulti and type(newDefault) == "table" then
                            selectedMap = {}
                            for _, v in ipairs(newDefault) do selectedMap[tostring(v)] = true end
                        elseif not isMulti then
                            selectedSingle = newDefault
                        end
                    end
                    titleLbl.Text = formatTitle()
                    rebuild(options, searchBox.Text)
                end
                function api:Set(val, silent)
                    if isMulti and type(val) == "table" then
                        selectedMap = {}
                        for _, v in ipairs(val) do selectedMap[tostring(v)] = true end
                    elseif not isMulti then
                        selectedSingle = val
                    end
                    titleLbl.Text = formatTitle()
                    rebuild(options, searchBox.Text)
                    if not silent then safeCall(callback, isMulti and Flags[fKey] or selectedSingle) end
                end
                function api:Get()
                    return isMulti and Flags[fKey] or selectedSingle
                end
                FlagControllers[fKey] = api
                return api
            end

            function Container:AddDropdown(text, options, default, callback, flag)
                return createDropdownBase(text, options, false, default, callback, flag)
            end

            function Container:AddMultiDropdown(text, options, defaults, callback, flag)
                return createDropdownBase(text, options, true, defaults, callback, flag)
            end

            function Container:AddInput(text, placeholder, callback, flag)
                local fKey = makeFlagKey(flag, "input_" .. tostring(text))
                Flags[fKey] = ""

                local row = create("Frame", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight + 2),
                    BackgroundColor3 = theme.Element,
                    Parent = parentContainer,
                })
                addCorner(row, theme.ElementRadius)
                bindTheme(row, "BackgroundColor3", "Element")

                local lbl = create("TextLabel", {
                    Size = UDim2.new(0.45, -10, 1, 0),
                    Position = UDim2.fromOffset(12, 0),
                    BackgroundTransparency = 1,
                    Text = text or "Input",
                    TextColor3 = theme.Text,
                    Font = theme.Font,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Parent = row,
                })
                bindTheme(lbl, "TextColor3", "Text")

                local box = create("TextBox", {
                    Size = UDim2.new(0.55, -14, 0, 24),
                    Position = UDim2.new(0.45, 2, 0.5, -12),
                    BackgroundColor3 = theme.Card,
                    Text = "",
                    PlaceholderText = placeholder or "Ketik...",
                    PlaceholderColor3 = theme.Muted,
                    TextColor3 = theme.Text,
                    Font = theme.Font,
                    TextSize = 11,
                    ClearTextOnFocus = false,
                    Parent = row,
                })
                addCorner(box, 5)
                bindTheme(box, "BackgroundColor3", "Card")
                bindTheme(box, "TextColor3", "Text")
                local iStroke = addStroke(box, theme.Stroke, 1, 0.75)
                bindTheme(iStroke, "Color", "Stroke")

                box.FocusLost:Connect(function(enterPressed)
                    Flags[fKey] = box.Text
                    safeCall(callback, box.Text, enterPressed)
                end)

                local api = {}
                function api:Get() return box.Text end
                function api:Set(v, silent)
                    box.Text = tostring(v or "")
                    Flags[fKey] = box.Text
                    if not silent then safeCall(callback, box.Text, false) end
                end
                FlagControllers[fKey] = api
                return api
            end

            function Container:AddKeybind(text, defaultKey, callback, flag)
                local key = defaultKey or "None"
                local binding = false
                local fKey = makeFlagKey(flag, "keybind_" .. tostring(text))
                Flags[fKey] = key

                local row = create("Frame", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight),
                    BackgroundColor3 = theme.Element,
                    Parent = parentContainer,
                })
                addCorner(row, theme.ElementRadius)
                bindTheme(row, "BackgroundColor3", "Element")

                local lbl = create("TextLabel", {
                    Size = UDim2.new(1, -95, 1, 0),
                    Position = UDim2.fromOffset(12, 0),
                    BackgroundTransparency = 1,
                    Text = text or "Keybind",
                    TextColor3 = theme.Text,
                    Font = theme.Font,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = row,
                })
                bindTheme(lbl, "TextColor3", "Text")

                local function keyName(k)
                    if typeof(k) == "EnumItem" then return k.Name end
                    return "None"
                end

                local bindBtn = create("TextButton", {
                    Size = UDim2.fromOffset(78, 22),
                    Position = UDim2.new(1, -88, 0.5, -11),
                    BackgroundColor3 = theme.Card,
                    Text = keyName(key),
                    TextColor3 = theme.Accent,
                    Font = theme.FontSemi,
                    TextSize = 11,
                    Parent = row,
                })
                addCorner(bindBtn, 5)
                bindTheme(bindBtn, "BackgroundColor3", "Card")
                bindTheme(bindBtn, "TextColor3", "Accent")

                bindBtn.MouseButton1Click:Connect(function()
                    binding = true
                    bindBtn.Text = "..."
                end)

                track(UserInputService.InputBegan:Connect(function(input, gameProcessed)
                    if binding and input.UserInputType == Enum.UserInputType.Keyboard then
                        if input.KeyCode == Enum.KeyCode.Backspace or input.KeyCode == Enum.KeyCode.Escape then
                            key = "None"
                        else
                            key = input.KeyCode
                        end
                        Flags[fKey] = key
                        bindBtn.Text = keyName(key)
                        binding = false
                    elseif not gameProcessed and not binding and typeof(key) == "EnumItem" and input.KeyCode == key then
                        safeCall(callback, key)
                    end
                end))

                local api = {}
                function api:Get() return key end
                function api:Set(newKey)
                    key = newKey or "None"
                    Flags[fKey] = key
                    bindBtn.Text = keyName(key)
                end
                FlagControllers[fKey] = api
                return api
            end

            function Container:AddColorPicker(text, defaultColor, callback, flag)
                local color = (typeof(defaultColor) == "Color3") and defaultColor or Color3.fromRGB(88, 101, 242)
                local h, s, v = Color3.toHSV(color)
                local expanded = false
                local fKey = makeFlagKey(flag, "color_" .. tostring(text))
                Flags[fKey] = color

                local wrapper = create("Frame", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight),
                    BackgroundColor3 = theme.Element,
                    ClipsDescendants = true,
                    Parent = parentContainer,
                })
                addCorner(wrapper, theme.ElementRadius)
                bindTheme(wrapper, "BackgroundColor3", "Element")

                local header = create("TextButton", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight),
                    BackgroundTransparency = 1,
                    Text = "",
                    Parent = wrapper,
                })

                local lbl = create("TextLabel", {
                    Size = UDim2.new(1, -60, 1, 0),
                    Position = UDim2.fromOffset(12, 0),
                    BackgroundTransparency = 1,
                    Text = text or "Color",
                    TextColor3 = theme.Text,
                    Font = theme.Font,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = header,
                })
                bindTheme(lbl, "TextColor3", "Text")

                local swatch = create("Frame", {
                    Size = UDim2.fromOffset(32, 18),
                    Position = UDim2.new(1, -44, 0.5, -9),
                    BackgroundColor3 = color,
                    Parent = header,
                })
                addCorner(swatch, 4)
                addStroke(swatch, Color3.new(1, 1, 1), 1, 0.65)

                local pickerBody = create("Frame", {
                    Size = UDim2.new(1, -16, 0, 96),
                    Position = UDim2.fromOffset(8, theme.ElementHeight + 4),
                    BackgroundColor3 = theme.Card,
                    Visible = false,
                    Parent = wrapper,
                })
                addCorner(pickerBody, 6)
                bindTheme(pickerBody, "BackgroundColor3", "Card")

                local rgbLbl = create("TextLabel", {
                    Size = UDim2.new(1, -12, 0, 16),
                    Position = UDim2.fromOffset(8, 6),
                    BackgroundTransparency = 1,
                    Text = string.format("RGB: %d, %d, %d", math.floor(color.R * 255), math.floor(color.G * 255), math.floor(color.B * 255)),
                    TextColor3 = theme.Muted,
                    Font = theme.Font,
                    TextSize = 11,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = pickerBody,
                })

                local function makeBar(labelText, yOff, initial, barColor, onChange)
                    create("TextLabel", {
                        Size = UDim2.fromOffset(16, 16),
                        Position = UDim2.fromOffset(8, yOff - 2),
                        BackgroundTransparency = 1,
                        Text = labelText,
                        TextColor3 = theme.Text,
                        Font = theme.FontBold,
                        TextSize = 10,
                        Parent = pickerBody,
                    })
                    local trackBar = create("Frame", {
                        Size = UDim2.new(1, -38, 0, 10),
                        Position = UDim2.fromOffset(26, yOff + 1),
                        BackgroundColor3 = Color3.fromRGB(52, 54, 68),
                        Parent = pickerBody,
                    })
                    addCorner(trackBar, 5)
                    local fillBar = create("Frame", {
                        Size = UDim2.new(initial, 0, 1, 0),
                        BackgroundColor3 = barColor,
                        Parent = trackBar,
                    })
                    addCorner(fillBar, 5)

                    local dragging = false
                    local function update(x)
                        local rel = math.clamp((x - trackBar.AbsolutePosition.X) / math.max(trackBar.AbsoluteSize.X, 1), 0, 1)
                        fillBar.Size = UDim2.new(rel, 0, 1, 0)
                        onChange(rel)
                    end
                    track(trackBar.InputBegan:Connect(function(input)
                        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                            dragging = true
                            update(input.Position.X)
                        end
                    end))
                    track(UserInputService.InputEnded:Connect(function(input)
                        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                            dragging = false
                        end
                    end))
                    track(UserInputService.InputChanged:Connect(function(input)
                        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                            update(input.Position.X)
                        end
                    end))
                    return fillBar
                end

                local hFill, sFill, vFill
                local function applyColor(trigger)
                    color = Color3.fromHSV(h, s, v)
                    Flags[fKey] = color
                    swatch.BackgroundColor3 = color
                    rgbLbl.Text = string.format("RGB: %d, %d, %d", math.floor(color.R * 255), math.floor(color.G * 255), math.floor(color.B * 255))
                    if trigger then safeCall(callback, color) end
                end

                hFill = makeBar("H", 28, h, Color3.fromHSV(h, 0.9, 1), function(rel)
                    h = rel
                    hFill.BackgroundColor3 = Color3.fromHSV(h, 0.9, 1)
                    applyColor(true)
                end)
                sFill = makeBar("S", 50, s, Color3.fromRGB(210, 210, 230), function(rel)
                    s = rel
                    applyColor(true)
                end)
                vFill = makeBar("V", 72, v, Color3.fromRGB(245, 245, 255), function(rel)
                    v = rel
                    applyColor(true)
                end)

                header.MouseButton1Click:Connect(function()
                    expanded = not expanded
                    pickerBody.Visible = expanded
                    wrapper.Size = UDim2.new(1, 0, 0, expanded and (theme.ElementHeight + 108) or theme.ElementHeight)
                end)

                local api = {}
                function api:Get() return color end
                function api:Set(newColor, silent)
                    if typeof(newColor) ~= "Color3" then return end
                    h, s, v = Color3.toHSV(newColor)
                    hFill.Size = UDim2.new(h, 0, 1, 0)
                    hFill.BackgroundColor3 = Color3.fromHSV(h, 0.9, 1)
                    sFill.Size = UDim2.new(s, 0, 1, 0)
                    vFill.Size = UDim2.new(v, 0, 1, 0)
                    applyColor(not silent)
                end
                FlagControllers[fKey] = api
                return api
            end


            function Container:AddDivider()
                local line = create("Frame", {
                    Size = UDim2.new(1, 0, 0, 1),
                    BackgroundColor3 = theme.Stroke,
                    BackgroundTransparency = math.min(theme.StrokeTransparency + 0.1, 0.85),
                    BorderSizePixel = 0,
                    Parent = parentContainer,
                })
                bindTheme(line, "BackgroundColor3", "Stroke")
                return line
            end

            function Container:AddSpacer(height)
                return create("Frame", {
                    Size = UDim2.new(1, 0, 0, tonumber(height) or 8),
                    BackgroundTransparency = 1,
                    Parent = parentContainer,
                })
            end

            function Container:AddProgressBar(text, initial, maxVal, customColor)
                local progColor = (typeof(customColor) == "Color3") and customColor or nil
                local maxV = math.max(tonumber(maxVal) or 100, 1)
                local curV = math.clamp(tonumber(initial) or 0, 0, maxV)

                local row = create("Frame", {
                    Size = UDim2.new(1, 0, 0, 42),
                    BackgroundColor3 = theme.Element,
                    Parent = parentContainer,
                })
                addCorner(row, theme.ElementRadius)
                bindTheme(row, "BackgroundColor3", "Element")

                local lbl = create("TextLabel", {
                    Size = UDim2.new(1, -24, 0, 18),
                    Position = UDim2.fromOffset(12, 5),
                    BackgroundTransparency = 1,
                    Text = string.format("%s: %d / %d", tostring(text or "Progress"), curV, maxV),
                    TextColor3 = theme.Text,
                    Font = theme.Font,
                    TextSize = 11,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = row,
                })
                bindTheme(lbl, "TextColor3", "Text")

                local barBg = create("Frame", {
                    Size = UDim2.new(1, -24, 0, 8),
                    Position = UDim2.new(0, 12, 1, -15),
                    BackgroundColor3 = theme.Card,
                    Parent = row,
                })
                addCorner(barBg, 4)
                bindTheme(barBg, "BackgroundColor3", "Card")

                local fill = create("Frame", {
                    Size = UDim2.new(curV / maxV, 0, 1, 0),
                    BackgroundColor3 = progColor or theme.Accent,
                    Parent = barBg,
                })
                addCorner(fill, 4)
                if not progColor then
                    bindTheme(fill, "BackgroundColor3", "Accent")
                end

                local api = {}
                function api:Set(val, newMax, customLabel)
                    if newMax then maxV = math.max(tonumber(newMax) or maxV, 1) end
                    curV = math.clamp(tonumber(val) or 0, 0, maxV)
                    tween(fill, 0.15, { Size = UDim2.new(curV / maxV, 0, 1, 0) })
                    lbl.Text = customLabel or string.format("%s: %d / %d", tostring(text or "Progress"), curV, maxV)
                end
                function api:Get() return curV, maxV end
                return api
            end

            function Container:AddStatusBadge(text, initialStatus, badgeColor)
                local row = create("Frame", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight),
                    BackgroundColor3 = theme.Element,
                    Parent = parentContainer,
                })
                addCorner(row, theme.ElementRadius)
                bindTheme(row, "BackgroundColor3", "Element")

                local lbl = create("TextLabel", {
                    Size = UDim2.new(1, -100, 1, 0),
                    Position = UDim2.fromOffset(12, 0),
                    BackgroundTransparency = 1,
                    Text = tostring(text or "Status"),
                    TextColor3 = theme.Text,
                    Font = theme.Font,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = row,
                })
                bindTheme(lbl, "TextColor3", "Text")

                local pill = create("TextLabel", {
                    Size = UDim2.fromOffset(78, 22),
                    Position = UDim2.new(1, -88, 0.5, -11),
                    BackgroundColor3 = badgeColor or theme.Accent,
                    Text = tostring(initialStatus or "OK"),
                    TextColor3 = Color3.new(1, 1, 1),
                    Font = theme.FontBold,
                    TextSize = 10,
                    Parent = row,
                })
                addCorner(pill, 11)

                local api = {}
                function api:Set(newStatus, newColor)
                    pill.Text = tostring(newStatus or "")
                    if typeof(newColor) == "Color3" then
                        tween(pill, 0.15, { BackgroundColor3 = newColor })
                    end
                end
                return api
            end

            function Container:AddStepper(text, min, max, step, default, callback, flag)
                min = tonumber(min) or 0
                max = tonumber(max) or 100
                step = tonumber(step) or 1
                local value = math.clamp(tonumber(default) or min, min, max)
                local fKey = makeFlagKey(flag, "step_" .. tostring(text))
                Flags[fKey] = value

                local row = create("Frame", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight),
                    BackgroundColor3 = theme.Element,
                    Parent = parentContainer,
                })
                addCorner(row, theme.ElementRadius)
                bindTheme(row, "BackgroundColor3", "Element")

                local lbl = create("TextLabel", {
                    Size = UDim2.new(1, -116, 1, 0),
                    Position = UDim2.fromOffset(12, 0),
                    BackgroundTransparency = 1,
                    Text = tostring(text or "Stepper"),
                    TextColor3 = theme.Text,
                    Font = theme.Font,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Parent = row,
                })
                bindTheme(lbl, "TextColor3", "Text")

                local minusBtn = create("TextButton", {
                    Size = UDim2.fromOffset(24, 22),
                    Position = UDim2.new(1, -104, 0.5, -11),
                    BackgroundColor3 = theme.Card,
                    Text = "-",
                    TextColor3 = theme.Text,
                    Font = theme.FontBold,
                    TextSize = 14,
                    Parent = row,
                })
                addCorner(minusBtn, 5)
                bindTheme(minusBtn, "BackgroundColor3", "Card")
                bindTheme(minusBtn, "TextColor3", "Text")

                local valLbl = create("TextLabel", {
                    Size = UDim2.fromOffset(42, 22),
                    Position = UDim2.new(1, -76, 0.5, -11),
                    BackgroundTransparency = 1,
                    Text = tostring(value),
                    TextColor3 = theme.Accent,
                    Font = theme.FontBold,
                    TextSize = 12,
                    Parent = row,
                })
                bindTheme(valLbl, "TextColor3", "Accent")

                local plusBtn = create("TextButton", {
                    Size = UDim2.fromOffset(24, 22),
                    Position = UDim2.new(1, -32, 0.5, -11),
                    BackgroundColor3 = theme.Card,
                    Text = "+",
                    TextColor3 = theme.Text,
                    Font = theme.FontBold,
                    TextSize = 14,
                    Parent = row,
                })
                addCorner(plusBtn, 5)
                bindTheme(plusBtn, "BackgroundColor3", "Card")
                bindTheme(plusBtn, "TextColor3", "Text")

                local function setVal(v, silent)
                    value = math.clamp(v, min, max)
                    Flags[fKey] = value
                    valLbl.Text = tostring(value)
                    if not silent then safeCall(callback, value) end
                end

                minusBtn.MouseButton1Click:Connect(function() setVal(value - step, false) end)
                plusBtn.MouseButton1Click:Connect(function() setVal(value + step, false) end)

                local api = {}
                function api:Get() return value end
                function api:Set(v, silent) setVal(tonumber(v) or min, silent) end
                FlagControllers[fKey] = api
                return api
            end

            function Container:AddNumberInput(text, min, max, default, callback, flag)
                min = tonumber(min) or -math.huge
                max = tonumber(max) or math.huge
                local value = math.clamp(tonumber(default) or 0, min, max)
                local fKey = makeFlagKey(flag, "num_" .. tostring(text))
                Flags[fKey] = value

                local row = create("Frame", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight + 2),
                    BackgroundColor3 = theme.Element,
                    Parent = parentContainer,
                })
                addCorner(row, theme.ElementRadius)
                bindTheme(row, "BackgroundColor3", "Element")

                local lbl = create("TextLabel", {
                    Size = UDim2.new(0.5, -10, 1, 0),
                    Position = UDim2.fromOffset(12, 0),
                    BackgroundTransparency = 1,
                    Text = tostring(text or "Number"),
                    TextColor3 = theme.Text,
                    Font = theme.Font,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = row,
                })
                bindTheme(lbl, "TextColor3", "Text")

                local box = create("TextBox", {
                    Size = UDim2.new(0.5, -14, 0, 24),
                    Position = UDim2.new(0.5, 2, 0.5, -12),
                    BackgroundColor3 = theme.Card,
                    Text = tostring(value),
                    TextColor3 = theme.Accent,
                    Font = theme.FontSemi,
                    TextSize = 11,
                    ClearTextOnFocus = false,
                    Parent = row,
                })
                addCorner(box, 5)
                bindTheme(box, "BackgroundColor3", "Card")
                bindTheme(box, "TextColor3", "Accent")

                box.FocusLost:Connect(function()
                    local parsed = tonumber(box.Text)
                    if parsed and parsed == parsed then
                        value = math.clamp(parsed, min, max)
                    end
                    box.Text = tostring(value)
                    Flags[fKey] = value
                    safeCall(callback, value)
                end)

                local api = {}
                function api:Get() return value end
                function api:Set(v, silent)
                    local parsed = tonumber(v)
                    if parsed and parsed == parsed then
                        value = math.clamp(parsed, min, max)
                    end
                    box.Text = tostring(value)
                    Flags[fKey] = value
                    if not silent then safeCall(callback, value) end
                end
                FlagControllers[fKey] = api
                return api
            end

            function Container:AddConfirmButton(text, confirmText, callback, customColor)
                local baseConfirm = (typeof(customColor) == "Color3") and customColor or nil
                local armed = false
                local btn = create("TextButton", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight),
                    BackgroundColor3 = baseConfirm or theme.Element,
                    Text = tostring(text or "Action"),
                    TextColor3 = baseConfirm and getReadableTextColor(baseConfirm) or theme.Text,
                    Font = theme.FontSemi,
                    TextSize = 12,
                    AutoButtonColor = false,
                    Parent = parentContainer,
                })
                addCorner(btn, theme.ElementRadius)
                if not baseConfirm then
                    bindTheme(btn, "BackgroundColor3", "Element")
                    bindTheme(btn, "TextColor3", "Text")
                end

                btn.MouseButton1Click:Connect(function()
                    if not armed then
                        armed = true
                        btn.Text = tostring(confirmText or "Klik lagi untuk konfirmasi")
                        tween(btn, 0.12, { BackgroundColor3 = Color3.fromRGB(190, 62, 68) })
                        task.delay(3, function()
                            if armed and btn.Parent then
                                armed = false
                                btn.Text = tostring(text or "Action")
                                tween(btn, 0.14, { BackgroundColor3 = theme.Element })
                            end
                        end)
                    else
                        armed = false
                        btn.Text = tostring(text or "Action")
                        tween(btn, 0.12, { BackgroundColor3 = theme.Element })
                        safeCall(callback)
                    end
                end)
                return btn
            end

            function Container:AddSearchBar(placeholder, onQuery)
                local box = create("TextBox", {
                    Size = UDim2.new(1, 0, 0, 30),
                    BackgroundColor3 = theme.Card,
                    Text = "",
                    PlaceholderText = placeholder or "Cari fitur...",
                    PlaceholderColor3 = theme.Muted,
                    TextColor3 = theme.Text,
                    Font = theme.Font,
                    TextSize = 12,
                    ClearTextOnFocus = false,
                    Parent = parentContainer,
                })
                addCorner(box, theme.ElementRadius)
                bindTheme(box, "BackgroundColor3", "Card")
                bindTheme(box, "TextColor3", "Text")
                local sStroke = addStroke(box, theme.Stroke, 1, 0.7)
                bindTheme(sStroke, "Color", "Stroke")

                box:GetPropertyChangedSignal("Text"):Connect(function()
                    local q = string.lower(box.Text)
                    for _, child in ipairs(parentContainer:GetChildren()) do
                        if child ~= box and (child:IsA("Frame") or child:IsA("TextButton") or child:IsA("TextLabel")) then
                            if q == "" then
                                child.Visible = true
                            else
                                local matched = false
                                if child:IsA("TextButton") or child:IsA("TextLabel") then
                                    matched = string.find(string.lower(child.Text), q, 1, true) ~= nil
                                else
                                    for _, desc in ipairs(child:GetDescendants()) do
                                        if desc:IsA("TextLabel") or desc:IsA("TextButton") then
                                            if string.find(string.lower(desc.Text), q, 1, true) then
                                                matched = true
                                                break
                                            end
                                        end
                                    end
                                end
                                child.Visible = matched
                            end
                        end
                    end
                    safeCall(onQuery, box.Text)
                end)
                return box
            end


            function Container:AddKeyValue(keyText, valueText)
                local row = create("Frame", {
                    Size = UDim2.new(1, 0, 0, 28),
                    BackgroundColor3 = theme.Card,
                    Parent = parentContainer,
                })
                addCorner(row, theme.ElementRadius)
                bindTheme(row, "BackgroundColor3", "Card")

                local kLbl = create("TextLabel", {
                    Size = UDim2.new(0.5, -12, 1, 0),
                    Position = UDim2.fromOffset(10, 0),
                    BackgroundTransparency = 1,
                    Text = tostring(keyText or "Key"),
                    TextColor3 = theme.Muted,
                    Font = theme.Font,
                    TextSize = 11,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = row,
                })
                bindTheme(kLbl, "TextColor3", "Muted")

                local vLbl = create("TextLabel", {
                    Size = UDim2.new(0.5, -12, 1, 0),
                    Position = UDim2.new(0.5, 2, 0, 0),
                    BackgroundTransparency = 1,
                    Text = tostring(valueText or "-"),
                    TextColor3 = theme.Text,
                    Font = theme.FontSemi,
                    TextSize = 11,
                    TextXAlignment = Enum.TextXAlignment.Right,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Parent = row,
                })
                bindTheme(vLbl, "TextColor3", "Text")

                local api = {}
                function api:Set(newVal) vLbl.Text = tostring(newVal or "-") end
                return api
            end

            function Container:AddRadioGroup(text, options, default, callback, flag)
                options = options or {}
                local selected = default or options[1]
                local fKey = makeFlagKey(flag, "radio_" .. tostring(text))
                Flags[fKey] = selected

                local row = create("Frame", {
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = theme.Element,
                    Parent = parentContainer,
                })
                addCorner(row, theme.ElementRadius)
                bindTheme(row, "BackgroundColor3", "Element")
                create("UIListLayout", { Padding = UDim.new(0, 6), Parent = row , SortOrder = Enum.SortOrder.LayoutOrder })
                create("UIPadding", {
                    PaddingTop = UDim.new(0, 7),
                    PaddingBottom = UDim.new(0, 7),
                    PaddingLeft = UDim.new(0, 10),
                    PaddingRight = UDim.new(0, 10),
                    Parent = row,
                })

                local titleLbl = create("TextLabel", {
                    Size = UDim2.new(1, 0, 0, 16),
                    BackgroundTransparency = 1,
                    Text = tostring(text or "Pilih"),
                    TextColor3 = theme.Text,
                    Font = theme.Font,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = row,
                })
                bindTheme(titleLbl, "TextColor3", "Text")

                local btnHolder = create("Frame", {
                    Size = UDim2.new(1, 0, 0, 26),
                    BackgroundTransparency = 1,
                    Parent = row,
                })
                create("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, 6),
                    Parent = btnHolder,
                 SortOrder = Enum.SortOrder.LayoutOrder, })

                local buttons = {}
                local function refreshButtons()
                    for opt, b in pairs(buttons) do
                        local active = (opt == selected)
                        tween(b, 0.12, {
                            BackgroundColor3 = active and theme.Accent or theme.Card,
                            TextColor3 = active and getReadableTextColor(theme.Accent) or theme.Muted,
                        })
                    end
                end

                local count = math.max(#options, 1)
                for _, opt in ipairs(options) do
                    local b = create("TextButton", {
                        Size = UDim2.new(1 / count, -4, 1, 0),
                        BackgroundColor3 = (opt == selected) and theme.Accent or theme.Card,
                        Text = tostring(opt),
                        TextColor3 = (opt == selected) and getReadableTextColor(theme.Accent) or theme.Muted,
                        Font = theme.FontSemi,
                        TextSize = 11,
                        AutoButtonColor = false,
                        Parent = btnHolder,
                    })
                    addCorner(b, 5)
                    buttons[opt] = b
                    b.MouseButton1Click:Connect(function()
                        selected = opt
                        Flags[fKey] = selected
                        refreshButtons()
                        safeCall(callback, selected)
                    end)
                end

                local api = {}
                function api:Get() return selected end
                function api:Set(val, silent)
                    selected = val
                    Flags[fKey] = selected
                    refreshButtons()
                    if not silent then safeCall(callback, selected) end
                end
                FlagControllers[fKey] = api
                return api
            end

            function Container:AddRangeSlider(text, min, max, defaultMin, defaultMax, callback, flag, customColor)
                local rangeColor = (typeof(customColor) == "Color3") and customColor or nil
                min = tonumber(min) or 0
                max = tonumber(max) or 100
                local vMin = math.clamp(tonumber(defaultMin) or min, min, max)
                local vMax = math.clamp(tonumber(defaultMax) or max, vMin, max)
                local fKey = makeFlagKey(flag, "range_" .. tostring(text))
                Flags[fKey] = { min = vMin, max = vMax }

                local row = create("Frame", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight + 16),
                    BackgroundColor3 = theme.Element,
                    Parent = parentContainer,
                })
                addCorner(row, theme.ElementRadius)
                bindTheme(row, "BackgroundColor3", "Element")

                local lbl = create("TextLabel", {
                    Size = UDim2.new(1, -24, 0, 18),
                    Position = UDim2.fromOffset(12, 5),
                    BackgroundTransparency = 1,
                    Text = string.format("%s: %d - %d", tostring(text or "Range"), vMin, vMax),
                    TextColor3 = theme.Text,
                    Font = theme.Font,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = row,
                })
                bindTheme(lbl, "TextColor3", "Text")

                local bar = create("Frame", {
                    Size = UDim2.new(1, -24, 0, 8),
                    Position = UDim2.new(0, 12, 1, -17),
                    BackgroundColor3 = Color3.fromRGB(58, 60, 74),
                    Parent = row,
                })
                addCorner(bar, 4)

                local span = math.max(max - min, 1)
                local fill = create("Frame", {
                    Size = UDim2.new((vMax - vMin) / span, 0, 1, 0),
                    Position = UDim2.new((vMin - min) / span, 0, 0, 0),
                    BackgroundColor3 = rangeColor or theme.Accent,
                    Parent = bar,
                })
                addCorner(fill, 4)
                if not rangeColor then
                    bindTheme(fill, "BackgroundColor3", "Accent")
                end

                local function render()
                    Flags[fKey] = { min = vMin, max = vMax }
                    fill.Position = UDim2.new((vMin - min) / span, 0, 0, 0)
                    fill.Size = UDim2.new((vMax - vMin) / span, 0, 1, 0)
                    lbl.Text = string.format("%s: %d - %d", tostring(text or "Range"), vMin, vMax)
                end

                local activeEdge = nil
                local function updateFromX(x)
                    local rel = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
                    local val = math.floor(min + span * rel + 0.5)
                    if activeEdge == "min" then
                        vMin = math.clamp(val, min, vMax)
                    else
                        vMax = math.clamp(val, vMin, max)
                    end
                    render()
                    safeCall(callback, vMin, vMax)
                end

                track(bar.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        local rel = math.clamp((input.Position.X - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
                        local val = min + span * rel
                        activeEdge = (math.abs(val - vMin) <= math.abs(val - vMax)) and "min" or "max"
                        updateFromX(input.Position.X)
                    end
                end))
                track(UserInputService.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        activeEdge = nil
                    end
                end))
                track(UserInputService.InputChanged:Connect(function(input)
                    if activeEdge and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                        updateFromX(input.Position.X)
                    end
                end))

                local api = {}
                function api:Get() return vMin, vMax end
                function api:Set(val, silent)
                    if type(val) == "table" then
                        vMin = math.clamp(tonumber(val.min) or min, min, max)
                        vMax = math.clamp(tonumber(val.max) or max, vMin, max)
                        render()
                        if not silent then safeCall(callback, vMin, vMax) end
                    end
                end
                FlagControllers[fKey] = api
                return api
            end

            function Container:AddToggleKeybind(text, defaultState, defaultKey, callback, flag)
                local state = defaultState == true
                local key = defaultKey or "None"
                local binding = false
                local fKey = makeFlagKey(flag, "togkey_" .. tostring(text))
                Flags[fKey] = state

                local row = create("Frame", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight),
                    BackgroundColor3 = theme.Element,
                    Parent = parentContainer,
                })
                addCorner(row, theme.ElementRadius)
                bindTheme(row, "BackgroundColor3", "Element")

                local lbl = create("TextLabel", {
                    Size = UDim2.new(1, -134, 1, 0),
                    Position = UDim2.fromOffset(12, 0),
                    BackgroundTransparency = 1,
                    Text = tostring(text or "Toggle"),
                    TextColor3 = theme.Text,
                    Font = theme.Font,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Parent = row,
                })
                bindTheme(lbl, "TextColor3", "Text")

                local function keyName(k)
                    return (typeof(k) == "EnumItem") and k.Name or "None"
                end

                local bindBtn = create("TextButton", {
                    Size = UDim2.fromOffset(62, 20),
                    Position = UDim2.new(1, -120, 0.5, -10),
                    BackgroundColor3 = theme.Card,
                    Text = keyName(key),
                    TextColor3 = theme.Accent,
                    Font = theme.FontSemi,
                    TextSize = 10,
                    Parent = row,
                })
                addCorner(bindBtn, 5)
                bindTheme(bindBtn, "BackgroundColor3", "Card")
                bindTheme(bindBtn, "TextColor3", "Accent")

                local switch = create("TextButton", {
                    Size = UDim2.fromOffset(40, 20),
                    Position = UDim2.new(1, -50, 0.5, -10),
                    BackgroundColor3 = state and theme.Accent or Color3.fromRGB(62, 65, 78),
                    Text = "",
                    AutoButtonColor = false,
                    Parent = row,
                })
                addCorner(switch, 10)
                local knob = create("Frame", {
                    Size = UDim2.fromOffset(14, 14),
                    Position = state and UDim2.fromOffset(23, 3) or UDim2.fromOffset(3, 3),
                    BackgroundColor3 = Color3.new(1, 1, 1),
                    Parent = switch,
                })
                addCorner(knob, 7)

                local function apply(trigger)
                    Flags[fKey] = state
                    tween(switch, 0.14, { BackgroundColor3 = state and theme.Accent or Color3.fromRGB(62, 65, 78) })
                    tween(knob, 0.14, { Position = state and UDim2.fromOffset(23, 3) or UDim2.fromOffset(3, 3) })
                    if trigger then safeCall(callback, state, key) end
                end

                switch.MouseButton1Click:Connect(function()
                    state = not state
                    apply(true)
                end)
                bindBtn.MouseButton1Click:Connect(function()
                    binding = true
                    bindBtn.Text = "..."
                end)
                track(UserInputService.InputBegan:Connect(function(input, gp)
                    if binding and input.UserInputType == Enum.UserInputType.Keyboard then
                        key = (input.KeyCode == Enum.KeyCode.Backspace or input.KeyCode == Enum.KeyCode.Escape) and "None" or input.KeyCode
                        bindBtn.Text = keyName(key)
                        binding = false
                    elseif not gp and not binding and typeof(key) == "EnumItem" and input.KeyCode == key then
                        state = not state
                        apply(true)
                    end
                end))

                local api = {}
                function api:Get() return state, key end
                function api:Set(v, silent)
                    state = v == true
                    apply(not silent)
                end
                FlagControllers[fKey] = api
                return api
            end


            function Container:AddHoldButton(text, holdSeconds, callback, customColor)
                holdSeconds = math.max(tonumber(holdSeconds) or 1.2, 0.3)
                local hasColor = typeof(customColor) == "Color3"
                local fillColor = hasColor and customColor or theme.Accent

                local btn = create("TextButton", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight),
                    BackgroundColor3 = theme.Element,
                    Text = "",
                    AutoButtonColor = false,
                    ClipsDescendants = true,
                    Parent = parentContainer,
                })
                addCorner(btn, theme.ElementRadius)
                bindTheme(btn, "BackgroundColor3", "Element")
                addStroke(btn, fillColor, 1, 0.55)

                local progress = create("Frame", {
                    Size = UDim2.new(0, 0, 1, 0),
                    BackgroundColor3 = fillColor,
                    BackgroundTransparency = 0.25,
                    BorderSizePixel = 0,
                    Parent = btn,
                })
                addCorner(progress, theme.ElementRadius)

                local lbl = create("TextLabel", {
                    Size = UDim2.new(1, -12, 1, 0),
                    Position = UDim2.fromOffset(6, 0),
                    BackgroundTransparency = 1,
                    Text = string.find(string.lower(tostring(text or "")), "tahan", 1, true) and tostring(text) or (tostring(text or "Hold Button") .. " (Tahan)"),
                    TextColor3 = theme.Text,
                    Font = theme.FontSemi,
                    TextSize = 12,
                    ZIndex = 2,
                    Parent = btn,
                })

                local holding = false
                local holdToken = 0
                track(btn.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        holding = true
                        holdToken += 1
                        local myToken = holdToken
                        TweenService:Create(progress, TweenInfo.new(holdSeconds, Enum.EasingStyle.Linear), {
                            Size = UDim2.new(1, 0, 1, 0),
                        }):Play()
                        task.delay(holdSeconds, function()
                            if holding and holdToken == myToken and btn.Parent then
                                holding = false
                                progress.Size = UDim2.new(0, 0, 1, 0)
                                lbl.Text = "Selesai!"
                                safeCall(callback)
                                task.delay(0.8, function()
                                    if lbl.Parent then
                                        lbl.Text = string.find(string.lower(tostring(text or "")), "tahan", 1, true) and tostring(text) or (tostring(text or "Hold Button") .. " (Tahan)")
                                    end
                                end)
                            end
                        end)
                    end
                end))
                track(UserInputService.InputEnded:Connect(function(input)
                    if holding and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                        holding = false
                        holdToken += 1
                        tween(progress, 0.14, { Size = UDim2.new(0, 0, 1, 0) })
                    end
                end))
                return btn
            end

            function Container:AddCooldownButton(text, cooldownSeconds, callback, customColor)
                cooldownSeconds = math.max(tonumber(cooldownSeconds) or 3, 0.5)
                local cooling = false
                local baseBg = (typeof(customColor) == "Color3") and customColor or theme.Element
                local btn = create("TextButton", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight),
                    BackgroundColor3 = baseBg,
                    Text = tostring(text or "Action"),
                    TextColor3 = (typeof(customColor) == "Color3") and getReadableTextColor(customColor) or theme.Text,
                    Font = theme.FontSemi,
                    TextSize = 12,
                    AutoButtonColor = false,
                    Parent = parentContainer,
                })
                addCorner(btn, theme.ElementRadius)
                addStroke(btn, theme.Stroke, 1, 0.7)

                btn.MouseButton1Click:Connect(function()
                    if cooling then return end
                    cooling = true
                    safeCall(callback)
                    local remain = math.ceil(cooldownSeconds)
                    task.spawn(function()
                        while remain > 0 and btn.Parent do
                            btn.Text = string.format("%s (%ds)", tostring(text or "Action"), remain)
                            btn.BackgroundColor3 = theme.Card
                            task.wait(1)
                            remain -= 1
                        end
                        if btn.Parent then
                            btn.Text = tostring(text or "Action")
                            btn.BackgroundColor3 = baseBg
                        end
                        cooling = false
                    end)
                end)
                return btn
            end

            function Container:AddCopyButton(text, textToCopy, customColor)
                local baseBg = (typeof(customColor) == "Color3") and customColor or theme.Element
                local btn = create("TextButton", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight),
                    BackgroundColor3 = baseBg,
                    Text = tostring(text or "Copy"),
                    TextColor3 = (typeof(customColor) == "Color3") and getReadableTextColor(customColor) or theme.Text,
                    Font = theme.FontSemi,
                    TextSize = 12,
                    AutoButtonColor = false,
                    Parent = parentContainer,
                })
                addCorner(btn, theme.ElementRadius)
                addStroke(btn, theme.Accent, 1, 0.65, "Accent")

                btn.MouseButton1Click:Connect(function()
                    if type(setclipboard) == "function" then
                        pcall(setclipboard, tostring(textToCopy or ""))
                    end
                    btn.Text = "Copied!"
                    task.delay(1.2, function()
                        if btn.Parent then btn.Text = tostring(text or "Copy") end
                    end)
                end)
                return btn
            end

            function Container:AddCheckbox(text, default, callback, flag, customColor)
                local state = default == true
                local activeColor = (typeof(customColor) == "Color3") and customColor or theme.Accent
                local fKey = makeFlagKey(flag, "chk_" .. tostring(text))
                Flags[fKey] = state

                local row = create("TextButton", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight),
                    BackgroundColor3 = theme.Element,
                    Text = "",
                    AutoButtonColor = false,
                    Parent = parentContainer,
                })
                addCorner(row, theme.ElementRadius)
                bindTheme(row, "BackgroundColor3", "Element")

                local box = create("Frame", {
                    Size = UDim2.fromOffset(18, 18),
                    Position = UDim2.new(0, 12, 0.5, -9),
                    BackgroundColor3 = state and activeColor or theme.Card,
                    Parent = row,
                })
                addCorner(box, 4)
                addStroke(box, state and activeColor or theme.Stroke, 1.2, state and 0.1 or 0.6)

                local mark = create("TextLabel", {
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    Text = state and "✓" or "",
                    TextColor3 = Color3.new(1, 1, 1),
                    Font = theme.FontBold,
                    TextSize = 12,
                    Parent = box,
                })

                local lbl = create("TextLabel", {
                    Size = UDim2.new(1, -46, 1, 0),
                    Position = UDim2.fromOffset(38, 0),
                    BackgroundTransparency = 1,
                    Text = tostring(text or "Checkbox"),
                    TextColor3 = state and theme.Text or theme.Muted,
                    Font = theme.Font,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = row,
                })

                local function apply(trigger)
                    Flags[fKey] = state
                    tween(box, 0.12, { BackgroundColor3 = state and activeColor or theme.Card })
                    mark.Text = state and "✓" or ""
                    tween(lbl, 0.12, { TextColor3 = state and theme.Text or theme.Muted })
                    if trigger then safeCall(callback, state) end
                end

                row.MouseButton1Click:Connect(function()
                    state = not state
                    apply(true)
                end)

                local api = {}
                function api:Get() return state end
                function api:Set(v, silent)
                    state = v == true
                    apply(not silent)
                end
                FlagControllers[fKey] = api
                return api
            end

            function Container:AddSliderInput(text, min, max, default, callback, flag, customColor)
                min = tonumber(min) or 0
                max = tonumber(max) or 100
                local value = math.clamp(tonumber(default) or min, min, max)
                local barColor = (typeof(customColor) == "Color3") and customColor or nil
                local fKey = makeFlagKey(flag, "slin_" .. tostring(text))
                Flags[fKey] = value

                local row = create("Frame", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight + 16),
                    BackgroundColor3 = theme.Element,
                    Parent = parentContainer,
                })
                addCorner(row, theme.ElementRadius)
                bindTheme(row, "BackgroundColor3", "Element")

                local lbl = create("TextLabel", {
                    Size = UDim2.new(1, -82, 0, 18),
                    Position = UDim2.fromOffset(12, 5),
                    BackgroundTransparency = 1,
                    Text = tostring(text or "Value"),
                    TextColor3 = theme.Text,
                    Font = theme.Font,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = row,
                })

                local numBox = create("TextBox", {
                    Size = UDim2.fromOffset(54, 18),
                    Position = UDim2.new(1, -66, 0, 5),
                    BackgroundColor3 = theme.Card,
                    Text = tostring(value),
                    TextColor3 = barColor or theme.Accent,
                    Font = theme.FontSemi,
                    TextSize = 11,
                    ClearTextOnFocus = false,
                    Parent = row,
                })
                addCorner(numBox, 4)

                local bar = create("Frame", {
                    Size = UDim2.new(1, -24, 0, 8),
                    Position = UDim2.new(0, 12, 1, -16),
                    BackgroundColor3 = Color3.fromRGB(58, 60, 74),
                    Parent = row,
                })
                addCorner(bar, 4)

                local span = math.max(max - min, 1)
                local fill = create("Frame", {
                    Size = UDim2.new((value - min) / span, 0, 1, 0),
                    BackgroundColor3 = barColor or theme.Accent,
                    Parent = bar,
                })
                addCorner(fill, 4)

                local function applyVal(v, trigger)
                    value = math.clamp(math.floor(v + 0.5), min, max)
                    Flags[fKey] = value
                    fill.Size = UDim2.new((value - min) / span, 0, 1, 0)
                    numBox.Text = tostring(value)
                    if trigger then safeCall(callback, value) end
                end

                local sliding = false
                local function updateX(x)
                    local rel = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
                    applyVal(min + span * rel, true)
                end

                track(bar.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        sliding = true
                        updateX(input.Position.X)
                    end
                end))
                track(UserInputService.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        sliding = false
                    end
                end))
                track(UserInputService.InputChanged:Connect(function(input)
                    if sliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                        updateX(input.Position.X)
                    end
                end))
                numBox.FocusLost:Connect(function()
                    local parsed = tonumber(numBox.Text)
                    applyVal(parsed or value, true)
                end)

                local api = {}
                function api:Get() return value end
                function api:Set(v, silent) applyVal(tonumber(v) or min, not silent) end
                FlagControllers[fKey] = api
                return api
            end

            function Container:AddAccordion(titleText, defaultOpen)
                local open = defaultOpen == true
                local holder = create("Frame", {
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = theme.Card,
                    Parent = parentContainer,
                })
                addCorner(holder, theme.ElementRadius)
                bindTheme(holder, "BackgroundColor3", "Card")
                addStroke(holder, theme.Stroke, 1, 0.72)

                local hdr = create("TextButton", {
                    Size = UDim2.new(1, 0, 0, 32),
                    BackgroundTransparency = 1,
                    Text = "",
                    Parent = holder,
                })
                create("TextLabel", {
                    Size = UDim2.new(1, -36, 1, 0),
                    Position = UDim2.fromOffset(10, 0),
                    BackgroundTransparency = 1,
                    Text = tostring(titleText or "Section"),
                    TextColor3 = theme.Accent,
                    Font = theme.FontBold,
                    TextSize = 11,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = hdr,
                })
                local chevron = create("TextLabel", {
                    Size = UDim2.fromOffset(22, 32),
                    Position = UDim2.new(1, -26, 0, 0),
                    BackgroundTransparency = 1,
                    Text = open and "-" or "+",
                    TextColor3 = theme.Muted,
                    Font = theme.FontBold,
                    TextSize = 14,
                    Parent = hdr,
                })

                local body = create("Frame", {
                    Size = UDim2.new(1, 0, 0, 0),
                    Position = UDim2.fromOffset(0, 32),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Visible = open,
                    Parent = holder,
                })
                create("UIListLayout", { Padding = UDim.new(0, 6), Parent = body , SortOrder = Enum.SortOrder.LayoutOrder })
                create("UIPadding", {
                    PaddingBottom = UDim.new(0, 8),
                    PaddingLeft = UDim.new(0, 8),
                    PaddingRight = UDim.new(0, 8),
                    Parent = body,
                })

                hdr.MouseButton1Click:Connect(function()
                    open = not open
                    body.Visible = open
                    chevron.Text = open and "-" or "+"
                end)

                return attachElements(body)
            end


            function Container:AddActionDropdown(text, actions)
                actions = actions or {}
                local expanded = false
                local wrapper = create("Frame", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight),
                    BackgroundColor3 = theme.Element,
                    ClipsDescendants = true,
                    Parent = parentContainer,
                })
                addCorner(wrapper, theme.ElementRadius)
                bindTheme(wrapper, "BackgroundColor3", "Element")

                local hdr = create("TextButton", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight),
                    BackgroundTransparency = 1,
                    Text = "  " .. tostring(text or "Actions") .. "  v",
                    TextColor3 = theme.Text,
                    Font = theme.FontSemi,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = wrapper,
                })
                bindTheme(hdr, "TextColor3", "Text")

                local list = create("Frame", {
                    Size = UDim2.new(1, -12, 0, 0),
                    Position = UDim2.fromOffset(6, theme.ElementHeight + 4),
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Parent = wrapper,
                })
                create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = list })

                for i, act in ipairs(actions) do
                    local b = create("TextButton", {
                        Size = UDim2.new(1, 0, 0, 26),
                        LayoutOrder = i,
                        BackgroundColor3 = theme.Card,
                        Text = tostring(act.Name or ("Action " .. i)),
                        TextColor3 = theme.Text,
                        Font = theme.Font,
                        TextSize = 11,
                        Parent = list,
                    })
                    addCorner(b, 5)
                    b.MouseButton1Click:Connect(function()
                        expanded = false
                        wrapper.Size = UDim2.new(1, 0, 0, theme.ElementHeight)
                        safeCall(act.Callback)
                    end)
                end

                hdr.MouseButton1Click:Connect(function()
                    expanded = not expanded
                    local h = theme.ElementHeight
                    if expanded and #actions > 0 then
                        h = theme.ElementHeight + 10 + (#actions * 30)
                    end
                    wrapper.Size = UDim2.new(1, 0, 0, h)
                end)
                return wrapper
            end

            function Container:AddSwatchDropdown(text, swatchMap, defaultName, callback, flag)
                swatchMap = swatchMap or {}
                local names = {}
                for k in pairs(swatchMap) do table.insert(names, k) end
                table.sort(names)
                local selected = defaultName or names[1] or "None"
                local fKey = makeFlagKey(flag, "swatch_" .. tostring(text))
                Flags[fKey] = selected
                local expanded = false

                local wrapper = create("Frame", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight),
                    BackgroundColor3 = theme.Element,
                    ClipsDescendants = true,
                    Parent = parentContainer,
                })
                addCorner(wrapper, theme.ElementRadius)
                bindTheme(wrapper, "BackgroundColor3", "Element")

                local hdr = create("TextButton", {
                    Size = UDim2.new(1, 0, 0, theme.ElementHeight),
                    BackgroundTransparency = 1,
                    Text = "",
                    Parent = wrapper,
                })
                local previewDot = create("Frame", {
                    Size = UDim2.fromOffset(14, 14),
                    Position = UDim2.new(0, 10, 0.5, -7),
                    BackgroundColor3 = swatchMap[selected] or theme.Accent,
                    Parent = hdr,
                })
                addCorner(previewDot, 4)

                local lbl = create("TextLabel", {
                    Size = UDim2.new(1, -44, 1, 0),
                    Position = UDim2.fromOffset(32, 0),
                    BackgroundTransparency = 1,
                    Text = tostring(text or "Color") .. ": " .. tostring(selected),
                    TextColor3 = theme.Text,
                    Font = theme.Font,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = hdr,
                })
                bindTheme(lbl, "TextColor3", "Text")

                local scroll = create("ScrollingFrame", {
                    ClipsDescendants = true,
                    Size = UDim2.new(1, -12, 0, 110),
                    Position = UDim2.fromOffset(6, theme.ElementHeight + 4),
                    BackgroundTransparency = 1,
                    ScrollBarThickness = 2,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    CanvasSize = UDim2.new(0, 0, 0, 0),
                    Parent = wrapper,
                })
                create("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder, Parent = scroll })

                for i, name in ipairs(names) do
                    local col = swatchMap[name]
                    local rowBtn = create("TextButton", {
                        Size = UDim2.new(1, -4, 0, 26),
                        LayoutOrder = i,
                        BackgroundColor3 = theme.Card,
                        Text = "",
                        Parent = scroll,
                    })
                    addCorner(rowBtn, 5)
                    local sw = create("Frame", {
                        Size = UDim2.fromOffset(14, 14),
                        Position = UDim2.new(0, 8, 0.5, -7),
                        BackgroundColor3 = col,
                        Parent = rowBtn,
                    })
                    addCorner(sw, 4)
                    create("TextLabel", {
                        Size = UDim2.new(1, -34, 1, 0),
                        Position = UDim2.fromOffset(28, 0),
                        BackgroundTransparency = 1,
                        Text = name,
                        TextColor3 = theme.Text,
                        Font = theme.Font,
                        TextSize = 11,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Parent = rowBtn,
                    })
                    rowBtn.MouseButton1Click:Connect(function()
                        selected = name
                        Flags[fKey] = name
                        previewDot.BackgroundColor3 = col
                        lbl.Text = tostring(text or "Color") .. ": " .. tostring(selected)
                        expanded = false
                        wrapper.Size = UDim2.new(1, 0, 0, theme.ElementHeight)
                        safeCall(callback, name, col)
                    end)
                end

                hdr.MouseButton1Click:Connect(function()
                    expanded = not expanded
                    wrapper.Size = UDim2.new(1, 0, 0, expanded and (theme.ElementHeight + 120) or theme.ElementHeight)
                end)

                local api = {}
                function api:Get() return selected end
                FlagControllers[fKey] = api
                return api
            end

            return Container




        end

        local defaultApi = attachElements(columns[1])
        for name, fn in pairs(defaultApi) do
            Tab[name] = fn
        end

        function Tab:AddColumn(columnIndex)
            return attachElements(getParentCol(columnIndex))
        end

        function Tab:AddCard(titleText, columnIndex)
            local col = getParentCol(columnIndex)
            local card = create("Frame", {
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundColor3 = theme.Card,
                Parent = col,
            })
            addCorner(card, theme.ElementRadius)
            bindTheme(card, "BackgroundColor3", "Card")
            local cStroke = addStroke(card, theme.Stroke, 1, math.min(theme.StrokeTransparency + 0.15, 0.9))
            bindTheme(cStroke, "Color", "Stroke")

            create("UIListLayout", { Padding = UDim.new(0, 6), Parent = card , SortOrder = Enum.SortOrder.LayoutOrder })
            create("UIPadding", {
                PaddingTop = UDim.new(0, 8),
                PaddingBottom = UDim.new(0, 8),
                PaddingLeft = UDim.new(0, 8),
                PaddingRight = UDim.new(0, 8),
                Parent = card,
            })

            if titleText and titleText ~= "" then
                local cardTitle = create("TextLabel", {
                    LayoutOrder = -100,
                    Size = UDim2.new(1, 0, 0, 18),
                    BackgroundTransparency = 1,
                    Text = string.upper(titleText),
                    TextColor3 = theme.Accent,
                    Font = theme.FontBold,
                    TextSize = 11,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = card,
                })
                bindTheme(cardTitle, "TextColor3", "Accent")
            end

            return attachElements(card)
        end


        Tab.Page = Page
        Tab.Button = TabBtn
        Tab.Columns = columns
        Tab.Index = tabIndex

        function Tab:Select()
            selectTab()
        end

        function Tab:GetName()
            return tabName
        end

        function Tab:SetTitle(newTitle)
            if type(newTitle) ~= "string" then return tabName end
            tabName = newTitle
            local entry = Window.Tabs[tabIndex]
            if entry then entry.Name = newTitle end
            TabBtn:SetAttribute("TabLabel", newTitle)
            if sidebarCollapsed and (currentLayoutMode == "SidebarLeft" or currentLayoutMode == "SidebarRight") then
                TabBtn.Text = string.sub(newTitle, 1, 2)
            elseif hasIcon then
                TabBtn.Text = "   " .. newTitle
            else
                TabBtn.Text = newTitle
            end
            if rebuildDynamicNavRef then safeCall(rebuildDynamicNavRef) end
            if syncHeaderDropdownLabelRef then safeCall(syncHeaderDropdownLabelRef) end
            return tabName
        end

        return Tab

    end


    -- Lock / Pause Overlay
    local LockOverlay = create("Frame", {
        Name = "LockOverlay",
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(10, 10, 14),
        BackgroundTransparency = 0.25,
        Visible = false,
        ZIndex = 50,
        Parent = Main,
    })
    addCorner(LockOverlay, theme.CornerRadius)
    local LockText = create("TextLabel", {
        Size = UDim2.new(1, -40, 0, 48),
        Position = UDim2.new(0, 20, 0.5, -24),
        BackgroundTransparency = 1,
        Text = "Loading...",
        TextColor3 = theme.Text,
        Font = theme.FontBold,
        TextSize = 14,
        TextWrapped = true,
        ZIndex = 51,
        Parent = LockOverlay,
    })
    bindTheme(LockText, "TextColor3", "Text")

    function Window:Lock(state, message)
        LockOverlay.Visible = state == true
        if message then LockText.Text = tostring(message) end
    end

    function Window:SetTitle(newTitle, newSubtitle)
        if newTitle ~= nil then title = tostring(newTitle) end
        if newSubtitle ~= nil then subtitle = tostring(newSubtitle) end
        TitleLabel.Text = subtitle ~= "" and (title .. "  •  " .. subtitle) or title
    end

    function Window:SetFloatingText(newText)
        if not FloatingBtn then return false end
        applyFloatingButtonLabel(FloatingBtn, resolveFloatingText(newText))
        return true
    end

    function Window:SetFloatingButton(visible)
        if not FloatingBtn then return false end
        FloatingBtn.Visible = visible == true
        return FloatingBtn.Visible
    end

    function Window:ResetFloatingPosition()
        if not FloatingBtn then return false end
        FloatingBtn.Position = UDim2.new(0, 20, 0.5, -24)
        return true
    end

    function Window:GetFloatingButton()
        return FloatingBtn
    end

    function Window:Center()
        local w = Main.Size.X.Offset
        local h = Main.Size.Y.Offset
        Main.Position = UDim2.new(0.5, -w / 2, 0.5, -h / 2)
    end

    function Window:SetOpacity(alpha)
        Main.BackgroundTransparency = math.clamp(tonumber(alpha) or 0, 0, 0.7)
    end

    function Window:SetKey(newKeyCode)
        if typeof(newKeyCode) == "EnumItem" then
            toggleKey = newKeyCode
        end
    end

    function Window:ResetFlags()
        pushUndoSnapshot("ResetFlags")
        for k in pairs(Flags) do
            local ctrl = FlagControllers[k]
            if ctrl and ctrl.Set then
                if type(Flags[k]) == "boolean" then
                    safeCall(ctrl.Set, ctrl, false)
                elseif type(Flags[k]) == "table" then
                    safeCall(ctrl.Set, ctrl, {})
                end
            end
        end
        Window:Notify({ Title = "Flags", Content = "Status flag berhasil di-reset.", Duration = 2 })
    end

    function Window:ExportConfigJSON()
        local data = buildConfigPayload()
        local ok, encoded = pcall(HttpService.JSONEncode, HttpService, data)
        if ok then return encoded end
        return nil
    end

    function Window:ImportConfigJSON(jsonStr)
        local ok, data = pcall(HttpService.JSONDecode, HttpService, tostring(jsonStr or ""))
        if not ok or type(data) ~= "table" then return false, "bad_json" end
        pushUndoSnapshot("ConfigImport")
        applyConfigPayload(data)
        return true
    end

    function Window:GetStats()
        local flagCount = 0
        for _ in pairs(Flags) do flagCount += 1 end
        return {
            version = "3.7.0",
            style = styleName,
            tabs = #Window.Tabs,
            flags = flagCount,
            connections = #Connections,
        }
    end

    function Window:GetVersion()
        return "3.7.0"
    end


    function Window:OnDestroy(fn)
        if type(fn) == "function" then table.insert(DestroyHooks, fn) end
    end

    function Window:SetFontSize(mode)
        local delta = 0
        if mode == "Small" then delta = -1
        elseif mode == "Large" then delta = 2 end
        for _, desc in ipairs(Main:GetDescendants()) do
            if desc:IsA("TextLabel") or desc:IsA("TextButton") or desc:IsA("TextBox") then
                local baseSize = desc:GetAttribute("BaseTextSize")
                if not baseSize then
                    baseSize = desc.TextSize
                    desc:SetAttribute("BaseTextSize", baseSize)
                end
                desc.TextSize = math.clamp(baseSize + delta, 9, 20)
            end
        end
    end


    local HeaderGrad = nil
    local GradAnimConn = nil

    function Window:SetReducedMotion(enabled)
        ReducedMotionGlobal = enabled == true
    end

    function Window:SetGradientAccent(colorA, colorB, animate)
        if typeof(colorA) ~= "Color3" or typeof(colorB) ~= "Color3" then return end
        if GradAnimConn then
            GradAnimConn:Disconnect()
            GradAnimConn = nil
        end
        headerAccentLine.BackgroundColor3 = Color3.new(1, 1, 1)
        headerAccentLine.BackgroundTransparency = 0
        if not HeaderGrad then
            HeaderGrad = addGradient(headerAccentLine, colorA, colorB, 0)
        else
            HeaderGrad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, colorA),
                ColorSequenceKeypoint.new(1, colorB),
            })
        end
        theme.Accent = colorA:Lerp(colorB, 0.5)
        applyThemeRefresh()
        if animate then
            local offset = 0
            GradAnimConn = track(RunService.RenderStepped:Connect(function(dt)
                if not HeaderGrad or not HeaderGrad.Parent then return end
                offset = (offset + dt * 45) % 360
                HeaderGrad.Rotation = offset
            end))
        end
    end

    function Window:Confirm(opts)
        opts = opts or {}
        local modal = create("Frame", {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            BackgroundTransparency = 0.45,
            ZIndex = 60,
            Parent = Main,
        })
        addCorner(modal, theme.CornerRadius)
        local box = create("Frame", {
            Size = UDim2.fromOffset(300, 136),
            Position = UDim2.new(0.5, -150, 0.5, -68),
            BackgroundColor3 = theme.Card,
            ZIndex = 61,
            Parent = modal,
        })
        addCorner(box, theme.ElementRadius)
        addStroke(box, theme.Accent, 1.3, 0.25, "Accent")
        create("TextLabel", {
            Size = UDim2.new(1, -24, 0, 24),
            Position = UDim2.fromOffset(12, 10),
            BackgroundTransparency = 1,
            Text = tostring(opts.Title or "Konfirmasi"),
            TextColor3 = theme.Text,
            Font = theme.FontBold,
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 62,
            Parent = box,
        })
        create("TextLabel", {
            Size = UDim2.new(1, -24, 0, 44),
            Position = UDim2.fromOffset(12, 36),
            BackgroundTransparency = 1,
            Text = tostring(opts.Content or "Apakah kamu yakin?"),
            TextColor3 = theme.Muted,
            Font = theme.Font,
            TextSize = 12,
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 62,
            Parent = box,
        })
        local cancelBtn = create("TextButton", {
            Size = UDim2.new(0.5, -16, 0, 30),
            Position = UDim2.new(0, 12, 1, -40),
            BackgroundColor3 = theme.Element,
            Text = tostring(opts.CancelText or "Batal"),
            TextColor3 = theme.Text,
            Font = theme.FontSemi,
            TextSize = 12,
            ZIndex = 62,
            Parent = box,
        })
        addCorner(cancelBtn, 6)
        local okBtn = create("TextButton", {
            Size = UDim2.new(0.5, -16, 0, 30),
            Position = UDim2.new(0.5, 4, 1, -40),
            BackgroundColor3 = theme.Accent,
            Text = tostring(opts.ConfirmText or "Ya"),
            TextColor3 = Color3.new(1, 1, 1),
            Font = theme.FontBold,
            TextSize = 12,
            ZIndex = 62,
            Parent = box,
        })
        addCorner(okBtn, 6)
        cancelBtn.MouseButton1Click:Connect(function()
            modal:Destroy()
            safeCall(opts.OnCancel)
        end)
        okBtn.MouseButton1Click:Connect(function()
            modal:Destroy()
            safeCall(opts.OnConfirm)
        end)
    end

    function Window:Prompt(opts)
        opts = opts or {}
        local modal = create("Frame", {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            BackgroundTransparency = 0.45,
            ZIndex = 60,
            Parent = Main,
        })
        addCorner(modal, theme.CornerRadius)
        local box = create("Frame", {
            Size = UDim2.fromOffset(310, 134),
            Position = UDim2.new(0.5, -155, 0.5, -67),
            BackgroundColor3 = theme.Card,
            ZIndex = 61,
            Parent = modal,
        })
        addCorner(box, theme.ElementRadius)
        addStroke(box, theme.Accent, 1.3, 0.25, "Accent")
        create("TextLabel", {
            Size = UDim2.new(1, -24, 0, 22),
            Position = UDim2.fromOffset(12, 10),
            BackgroundTransparency = 1,
            Text = tostring(opts.Title or "Input"),
            TextColor3 = theme.Text,
            Font = theme.FontBold,
            TextSize = 13,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 62,
            Parent = box,
        })
        local inputBox = create("TextBox", {
            Size = UDim2.new(1, -24, 0, 30),
            Position = UDim2.fromOffset(12, 42),
            BackgroundColor3 = theme.Element,
            Text = tostring(opts.Default or ""),
            PlaceholderText = tostring(opts.Placeholder or "Ketik..."),
            PlaceholderColor3 = theme.Muted,
            TextColor3 = theme.Text,
            Font = theme.Font,
            TextSize = 12,
            ZIndex = 62,
            Parent = box,
        })
        addCorner(inputBox, 6)
        local cancelBtn = create("TextButton", {
            Size = UDim2.new(0.5, -16, 0, 30),
            Position = UDim2.new(0, 12, 1, -40),
            BackgroundColor3 = theme.Element,
            Text = "Batal",
            TextColor3 = theme.Text,
            Font = theme.FontSemi,
            TextSize = 12,
            ZIndex = 62,
            Parent = box,
        })
        addCorner(cancelBtn, 6)
        local submitBtn = create("TextButton", {
            Size = UDim2.new(0.5, -16, 0, 30),
            Position = UDim2.new(0.5, 4, 1, -40),
            BackgroundColor3 = theme.Accent,
            Text = "Kirim",
            TextColor3 = Color3.new(1, 1, 1),
            Font = theme.FontBold,
            TextSize = 12,
            ZIndex = 62,
            Parent = box,
        })
        addCorner(submitBtn, 6)
        cancelBtn.MouseButton1Click:Connect(function() modal:Destroy() end)
        submitBtn.MouseButton1Click:Connect(function()
            local val = inputBox.Text
            modal:Destroy()
            safeCall(opts.OnSubmit, val)
        end)
    end

    local PaletteOpen = false
    function Window:OpenCommandPalette()
        if PaletteOpen then return end
        PaletteOpen = true
        local overlay = create("Frame", {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            BackgroundTransparency = 0.45,
            ZIndex = 70,
            Parent = Main,
        })
        addCorner(overlay, theme.CornerRadius)
        local box = create("Frame", {
            Size = UDim2.fromOffset(320, 220),
            Position = UDim2.new(0.5, -160, 0.5, -110),
            BackgroundColor3 = theme.Card,
            ZIndex = 71,
            Parent = overlay,
        })
        addCorner(box, theme.ElementRadius)
        addStroke(box, theme.Accent, 1.3, 0.25, "Accent")

        local search = create("TextBox", {
            Size = UDim2.new(1, -16, 0, 30),
            Position = UDim2.fromOffset(8, 8),
            BackgroundColor3 = theme.Element,
            Text = "",
            PlaceholderText = "Command Palette (ketik tab / perintah)...",
            PlaceholderColor3 = theme.Muted,
            TextColor3 = theme.Text,
            Font = theme.Font,
            TextSize = 12,
            ZIndex = 72,
            Parent = box,
        })
        addCorner(search, 5)

        local list = create("ScrollingFrame", {
            ClipsDescendants = true,
            Size = UDim2.new(1, -16, 1, -50),
            Position = UDim2.fromOffset(8, 44),
            BackgroundTransparency = 1,
            ScrollBarThickness = 2,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            ZIndex = 72,
            Parent = box,
        })
        create("UIListLayout", { Padding = UDim.new(0, 4), Parent = list , SortOrder = Enum.SortOrder.LayoutOrder })

        local commands = {
            { name = "Toggle Watermark", run = function() Window:SetWatermark(not Watermark.Visible) end },
            { name = "Center Window", run = function() Window:Center() end },
            { name = "Reset Flags", run = function() Window:ResetFlags() end },
            { name = "Style: Minimalist", run = function() Window:SetStyle("Minimalist") end },
            { name = "Style: Cyber", run = function() Window:SetStyle("Cyber") end },
            { name = "Style: Light", run = function() Window:SetStyle("Light") end },
            { name = "Style: Ocean", run = function() Window:SetStyle("Ocean") end },
            { name = "Style: Emerald", run = function() Window:SetStyle("Emerald") end },
            { name = "Close Palette", run = function() end },
        }
        for i, t in ipairs(Window.Tabs) do
            table.insert(commands, 1, {
                name = "Buka Tab: " .. t.Button.Text,
                run = function()
                    Window.CurrentTabIndex = i
                    for _, tabObj in ipairs(Window.Tabs) do
                        tabObj.Page.Visible = false
                        tabObj.Button.BackgroundColor3 = theme.Element
                        tabObj.Button.TextColor3 = theme.Muted
                    end
                    t.Page.Visible = true
                    t.Button.BackgroundColor3 = theme.Accent
                    t.Button.TextColor3 = getReadableTextColor(theme.Accent)
                end,
            })
        end

        local function closePalette()
            PaletteOpen = false
            if overlay.Parent then overlay:Destroy() end
        end

        local function rebuild(q)
            q = string.lower(tostring(q or ""))
            for _, ch in ipairs(list:GetChildren()) do
                if ch:IsA("TextButton") then ch:Destroy() end
            end
            for _, cmd in ipairs(commands) do
                if q == "" or string.find(string.lower(cmd.name), q, 1, true) then
                    local b = create("TextButton", {
                        Size = UDim2.new(1, -4, 0, 26),
                        BackgroundColor3 = theme.Element,
                        Text = "  " .. cmd.name,
                        TextColor3 = theme.Text,
                        Font = theme.Font,
                        TextSize = 11,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        ZIndex = 73,
                        Parent = list,
                    })
                    addCorner(b, 5)
                    b.MouseButton1Click:Connect(function()
                        closePalette()
                        safeCall(cmd.run)
                    end)
                end
            end
        end

        search:GetPropertyChangedSignal("Text"):Connect(function()
            rebuild(search.Text)
        end)
        rebuild("")
        search:CaptureFocus()
    end

    track(UserInputService.InputBegan:Connect(function(input, gp)
        if not gp and not UserInputService:GetFocusedTextBox() and input.KeyCode == Enum.KeyCode.K and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
            Window:OpenCommandPalette()
        end
    end))


    local ColorCycleConn = nil
    local RainbowConn = nil

    local function stopColorLoops()
        if ColorCycleConn then
            ColorCycleConn:Disconnect()
            ColorCycleConn = nil
        end
        if RainbowConn then
            RainbowConn:Disconnect()
            RainbowConn = nil
        end
    end

    function Window:SetColorPreset(preset)
        local cp = (type(preset) == "string") and MenuLib.ColorPresets[preset] or preset
        if type(cp) ~= "table" or typeof(cp.From) ~= "Color3" or typeof(cp.To) ~= "Color3" then
            return false
        end
        stopColorLoops()
        Window:SetGradientAccent(cp.From, cp.To, false)
        return true
    end

    function Window:SetColorCycle(enabled, colorA, colorB, speed)
        stopColorLoops()
        if not enabled then return end
        local cA = (typeof(colorA) == "Color3") and colorA or Color3.fromRGB(59, 130, 246)
        local cB = (typeof(colorB) == "Color3") and colorB or Color3.fromRGB(239, 68, 68)
        local spd = math.max(tonumber(speed) or 0.35, 0.05)
        local t = 0
        local acc = 0
        ColorCycleConn = track(RunService.RenderStepped:Connect(function(dt)
            if not isAlive(Main) then stopColorLoops() return end
            t += dt * spd
            acc += dt
            if acc < 0.05 then return end -- hemat performa (~20Hz)
            acc = 0
            local alpha = (math.sin(t * math.pi) + 1) * 0.5
            local mixed = cA:Lerp(cB, alpha)
            theme.Accent = mixed
            theme.Stroke = mixed
            applyThemeRefresh()
            if HeaderGrad and HeaderGrad.Parent then
                HeaderGrad.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, cA:Lerp(cB, alpha)),
                    ColorSequenceKeypoint.new(1, cB:Lerp(cA, alpha)),
                })
            end
        end))
    end

    function Window:SetRainbowMode(enabled, speed)
        stopColorLoops()
        if not enabled then return end
        local spd = math.max(tonumber(speed) or 0.12, 0.02)
        local hue = 0
        local acc = 0
        RainbowConn = track(RunService.RenderStepped:Connect(function(dt)
            if not isAlive(Main) then stopColorLoops() return end
            hue = (hue + dt * spd) % 1
            acc += dt
            if acc < 0.05 then return end
            acc = 0
            local c1 = Color3.fromHSV(hue, 0.85, 1)
            local c2 = Color3.fromHSV((hue + 0.18) % 1, 0.85, 1)
            theme.Accent = c1
            theme.Stroke = c1
            applyThemeRefresh()
            if HeaderGrad and HeaderGrad.Parent then
                HeaderGrad.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, c1),
                    ColorSequenceKeypoint.new(1, c2),
                })
            end
        end))
    end


    -- ===== LIVE 6 LAYOUT PRESETS & HP/PC UTILITIES (v3.7.0) =====
    local navTempConns = {}
    local function clearNavTempConns()
        for _, c in ipairs(navTempConns) do
            if c and c.Connected then c:Disconnect() end
        end
        navTempConns = {}
    end
    table.insert(DestroyHooks, clearNavTempConns)

    -- Active = true on main scrolling areas so drags/clicks never bleed to camera
    if TabContainer then TabContainer.Active = true; TabContainer.ClipsDescendants = true; TabContainer.ZIndex = 5; syncCanvas(TabContainer) end
    if Header then Header.ZIndex = 10 end
    if PagesHolder then PagesHolder.Active = true end

    -- Responsive Header TabDropdown button (shown only in TabDropdown layout)
    local HeaderTabDD = create("TextButton", {
        Name = "HeaderTabDropdown",
        Size = UDim2.fromOffset(78, 22),
        Position = UDim2.new(1, -174, 0.5, -11),
        BackgroundColor3 = theme.Element,
        Text = "Tabs v",
        TextColor3 = theme.Text,
        Font = theme.FontSemi,
        TextSize = 11,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Visible = false,
        ZIndex = 15,
        Parent = Header,
    })
    addCorner(HeaderTabDD, 5)
    bindTheme(HeaderTabDD, "BackgroundColor3", "Element")
    bindTheme(HeaderTabDD, "TextColor3", "Text")
    bindHover(HeaderTabDD, "Element", "ElementHover")

    local HeaderTabMenu = create("Frame", {
        Name = "HeaderTabMenu",
        Size = UDim2.fromOffset(132, 0),
        Position = UDim2.new(1, -174, 0, theme.HeaderHeight + 2),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = theme.Card,
        Visible = false,
        Active = true,
        ZIndex = 45,
        Parent = Main,
    })
    addCorner(HeaderTabMenu, 6)
    addStroke(HeaderTabMenu, theme.Accent, 1, 0.35, "Accent")
    create("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder, Parent = HeaderTabMenu })
    create("UIPadding", { PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4), Parent = HeaderTabMenu })

    -- QuickGrid Launcher Panel (shown only in QuickGrid layout)
    local QuickGridFrame = create("ScrollingFrame", {
        Name = "QuickGridLauncher",
        ClipsDescendants = true,
        Size = UDim2.new(1, -16, 1, -(theme.HeaderHeight + 16)),
        Position = UDim2.fromOffset(8, theme.HeaderHeight + 8),
        BackgroundTransparency = 1,
        ScrollBarThickness = 2,
        Active = true,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        Visible = false,
        Parent = Main,
    })
    create("UIGridLayout", {
        CellSize = UDim2.new(0.5, -5, 0, 68),
        CellPadding = UDim2.fromOffset(8, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = QuickGridFrame,
    })
    syncCanvas(QuickGridFrame)

    local QuickBackBtn = create("TextButton", {
        Name = "QuickBackBtn",
        Size = UDim2.fromOffset(96, 24),
        Position = UDim2.fromOffset(10, theme.HeaderHeight + 6),
        BackgroundColor3 = theme.Element,
        Text = "< Kembali",
        TextColor3 = theme.Accent,
        Font = theme.FontBold,
        TextSize = 11,
        Visible = false,
        ZIndex = 12,
        Parent = Main,
    })
    addCorner(QuickBackBtn, 6)
    bindTheme(QuickBackBtn, "BackgroundColor3", "Element")
    bindTheme(QuickBackBtn, "TextColor3", "Accent")
    bindHover(QuickBackBtn, "Element", "ElementHover")

    local function syncHeaderDropdownLabel()
        local cur = Window.Tabs[Window.CurrentTabIndex]
        if cur then
            local lbl = cur.Name or cur.Button.Text
            HeaderTabDD.Text = tostring(lbl) .. " v"
        else
            HeaderTabDD.Text = "Tabs v"
        end
    end

    onTabSelectedHook = function()
        syncHeaderDropdownLabel()
    end

    local function selectTabByIndex(idx)
        local t = Window.Tabs[idx]
        if not t then return end
        if t.Select then
            t.Select()
        else
            Window.CurrentTabIndex = idx
            for _, obj in ipairs(Window.Tabs) do
                obj.Page.Visible = false
                tween(obj.Button, 0.14, { BackgroundColor3 = theme.Element, TextColor3 = theme.Muted })
            end
            t.Page.Visible = true
            tween(t.Button, 0.14, { BackgroundColor3 = theme.Accent, TextColor3 = getReadableTextColor(theme.Accent) })
            syncHeaderDropdownLabel()
        end
    end

    local function rebuildDynamicNav()
        clearNavTempConns()
        for _, ch in ipairs(HeaderTabMenu:GetChildren()) do
            if ch:IsA("TextButton") then ch:Destroy() end
        end
        for _, ch in ipairs(QuickGridFrame:GetChildren()) do
            if ch:IsA("TextButton") then ch:Destroy() end
        end
        for i, t in ipairs(Window.Tabs) do
            local labelText = t.Name or t.Button.Text
            local isActive = (i == Window.CurrentTabIndex)
            local mBtn = create("TextButton", {
                Size = UDim2.new(1, 0, 0, 26),
                LayoutOrder = i,
                BackgroundColor3 = isActive and theme.Accent or theme.Element,
                Text = labelText,
                TextColor3 = isActive and getReadableTextColor(theme.Accent) or theme.Text,
                Font = theme.FontSemi,
                TextSize = 11,
                TextWrapped = true,
                ZIndex = 46,
                Parent = HeaderTabMenu,
            })
            addCorner(mBtn, 5)
            table.insert(navTempConns, mBtn.MouseButton1Click:Connect(function()
                HeaderTabMenu.Visible = false
                selectTabByIndex(i)
            end))

            local qTile = create("TextButton", {
                LayoutOrder = i,
                BackgroundColor3 = theme.Card,
                Text = labelText,
                TextColor3 = isActive and theme.Accent or theme.Text,
                Font = theme.FontBold,
                TextSize = 13,
                TextWrapped = true,
                Parent = QuickGridFrame,
            })
            addCorner(qTile, theme.ElementRadius)
            addStroke(qTile, theme.Accent, isActive and 1.6 or 1, isActive and 0.1 or 0.55, "Accent")
            if type(t.Icon) == "string" and t.Icon ~= "" then
                create("ImageLabel", {
                    Size = UDim2.fromOffset(18, 18),
                    Position = UDim2.new(0.5, -9, 0, 8),
                    BackgroundTransparency = 1,
                    Image = t.Icon,
                    ImageColor3 = theme.Accent,
                    Parent = qTile,
                })
            end
            table.insert(navTempConns, qTile.MouseButton1Click:Connect(function()
                if currentLayoutMode ~= "QuickGrid" then return end
                QuickGridFrame.Visible = false
                QuickBackBtn.Visible = true
                PagesHolder.Visible = true
                selectTabByIndex(i)
                emitLayoutChanged("QuickGrid", { ShowingGrid = false, TabIndex = i })
            end))
        end
        syncHeaderDropdownLabel()
    end

    track(HeaderTabDD.MouseButton1Click:Connect(function()
        rebuildDynamicNav()
        HeaderTabMenu.Visible = not HeaderTabMenu.Visible
    end))

    track(QuickBackBtn.MouseButton1Click:Connect(function()
        if currentLayoutMode ~= "QuickGrid" then
            QuickBackBtn.Visible = false
            return
        end
        QuickBackBtn.Visible = false
        PagesHolder.Visible = false
        rebuildDynamicNav()
        QuickGridFrame.Visible = true
        emitLayoutChanged("QuickGrid", { ShowingGrid = true })
    end))
    rebuildDynamicNavRef = rebuildDynamicNav
    syncHeaderDropdownLabelRef = syncHeaderDropdownLabel

    local function tabLabelFor(t, isCollapsed)
        local base = t.Name or t.Button.Text
        if isCollapsed then
            return string.sub(base, 1, 2)
        end
        if type(t.Icon) == "string" and t.Icon ~= "" then
            return "    " .. base
        end
        return base
    end

    local function applyTitleReserve(isDropdownShown)
        TitleLabel.Size = isDropdownShown and UDim2.new(1, -192, 1, 0) or UDim2.new(1, -120, 1, 0)
    end

    local function applyLayout(layoutMode)
        currentLayoutMode = layoutMode or "SidebarLeft"
        HeaderTabMenu.Visible = false
        HeaderTabDD.Visible = false
        QuickGridFrame.Visible = false
        QuickBackBtn.Visible = false
        applyTitleReserve(false)

        local tcList = TabContainer:FindFirstChildOfClass("UIListLayout")
        local h = theme.HeaderHeight
        local sw = sidebarCollapsed and 46 or 132

        if currentLayoutMode == "SidebarLeft" then
            TabContainer.Visible = true
            TabContainer.Size = UDim2.new(0, sw, 1, -(h + 16))
            TabContainer.Position = UDim2.fromOffset(8, h + 8)
            TabContainer.ScrollingDirection = Enum.ScrollingDirection.Y
            TabContainer.AutomaticCanvasSize = Enum.AutomaticSize.Y
            if tcList then
                tcList.FillDirection = Enum.FillDirection.Vertical
                tcList.HorizontalAlignment = Enum.HorizontalAlignment.Left
                tcList.VerticalAlignment = Enum.VerticalAlignment.Top
            end
            for _, t in ipairs(Window.Tabs) do
                t.Button.Size = UDim2.new(1, 0, 0, 32)
                t.Button.Text = tabLabelFor(t, sidebarCollapsed)
            end
            PagesHolder.Visible = true
            PagesHolder.Size = UDim2.new(1, -(sw + 24), 1, -(h + 16))
            PagesHolder.Position = UDim2.fromOffset(sw + 16, h + 8)

        elseif currentLayoutMode == "SidebarRight" then
            TabContainer.Visible = true
            TabContainer.Size = UDim2.new(0, sw, 1, -(h + 16))
            TabContainer.Position = UDim2.new(1, -(sw + 8), 0, h + 8)
            TabContainer.ScrollingDirection = Enum.ScrollingDirection.Y
            TabContainer.AutomaticCanvasSize = Enum.AutomaticSize.Y
            if tcList then
                tcList.FillDirection = Enum.FillDirection.Vertical
                tcList.HorizontalAlignment = Enum.HorizontalAlignment.Left
                tcList.VerticalAlignment = Enum.VerticalAlignment.Top
            end
            for _, t in ipairs(Window.Tabs) do
                t.Button.Size = UDim2.new(1, 0, 0, 32)
                t.Button.Text = tabLabelFor(t, sidebarCollapsed)
            end
            PagesHolder.Visible = true
            PagesHolder.Size = UDim2.new(1, -(sw + 24), 1, -(h + 16))
            PagesHolder.Position = UDim2.fromOffset(8, h + 8)

        elseif currentLayoutMode == "TopTabs" then
            TabContainer.Visible = true
            TabContainer.Size = UDim2.new(1, -16, 0, 34)
            TabContainer.Position = UDim2.fromOffset(8, h + 6)
            TabContainer.ScrollingDirection = Enum.ScrollingDirection.X
            TabContainer.AutomaticCanvasSize = Enum.AutomaticSize.X
            if tcList then
                tcList.FillDirection = Enum.FillDirection.Horizontal
                tcList.HorizontalAlignment = Enum.HorizontalAlignment.Left
                tcList.VerticalAlignment = Enum.VerticalAlignment.Center
            end
            for _, t in ipairs(Window.Tabs) do
                t.Button.Size = UDim2.new(0, 96, 0, 24)
                t.Button.Text = tabLabelFor(t, false)
            end
            PagesHolder.Visible = true
            PagesHolder.Size = UDim2.new(1, -16, 1, -(h + 52))
            PagesHolder.Position = UDim2.fromOffset(8, h + 44)

        elseif currentLayoutMode == "BottomDock" then
            TabContainer.Visible = true
            TabContainer.Size = UDim2.new(1, -24, 0, 36)
            TabContainer.Position = UDim2.new(0, 12, 1, -44)
            TabContainer.ScrollingDirection = Enum.ScrollingDirection.X
            TabContainer.AutomaticCanvasSize = Enum.AutomaticSize.X
            if tcList then
                tcList.FillDirection = Enum.FillDirection.Horizontal
                -- Left alignment prevents Roblox from clipping the leftmost tab on overflow
                tcList.HorizontalAlignment = Enum.HorizontalAlignment.Left
                tcList.VerticalAlignment = Enum.VerticalAlignment.Center
            end
            for _, t in ipairs(Window.Tabs) do
                t.Button.Size = UDim2.new(0, 92, 0, 26)
                t.Button.Text = tabLabelFor(t, false)
            end
            PagesHolder.Visible = true
            PagesHolder.Size = UDim2.new(1, -16, 1, -(h + 58))
            PagesHolder.Position = UDim2.fromOffset(8, h + 8)

        elseif currentLayoutMode == "TabDropdown" then
            TabContainer.Visible = false
            HeaderTabDD.Visible = true
            applyTitleReserve(true)
            rebuildDynamicNav()
            PagesHolder.Visible = true
            PagesHolder.Size = UDim2.new(1, -16, 1, -(h + 16))
            PagesHolder.Position = UDim2.fromOffset(8, h + 8)

        elseif currentLayoutMode == "QuickGrid" then
            TabContainer.Visible = false
            rebuildDynamicNav()
            QuickGridFrame.Visible = true
            QuickBackBtn.Visible = false
            PagesHolder.Visible = false
            PagesHolder.Size = UDim2.new(1, -16, 1, -(h + 46))
            PagesHolder.Position = UDim2.fromOffset(8, h + 38)
        end
    end

    function Window:SetLayout(layoutMode)
        applyLayout(layoutMode)
        emitLayoutChanged("SetLayout")
    end

    function Window:SetSidebarCollapsed(collapsed)
        sidebarCollapsed = collapsed == true
        if currentLayoutMode == "SidebarLeft" or currentLayoutMode == "SidebarRight" then
            applyLayout(currentLayoutMode)
        end
        emitLayoutChanged("SetSidebarCollapsed")
        return sidebarCollapsed
    end

    function Window:SetTabTitle(indexOrName, newTitle)
        if type(newTitle) ~= "string" then return false end
        local idx = tonumber(indexOrName)
        if idx and Window.Tabs[idx] then
            local t = Window.Tabs[idx]
            t.Name = newTitle
            t.Button:SetAttribute("TabLabel", newTitle)
            t.Button.Text = tabLabelFor(t, sidebarCollapsed and (currentLayoutMode == "SidebarLeft" or currentLayoutMode == "SidebarRight"))
            if rebuildDynamicNavRef then safeCall(rebuildDynamicNavRef) end
            if syncHeaderDropdownLabelRef then safeCall(syncHeaderDropdownLabelRef) end
            return true
        end
        for _, t in ipairs(Window.Tabs) do
            if t.Name == indexOrName then
                t.Name = newTitle
                t.Button:SetAttribute("TabLabel", newTitle)
                t.Button.Text = tabLabelFor(t, sidebarCollapsed and (currentLayoutMode == "SidebarLeft" or currentLayoutMode == "SidebarRight"))
                if rebuildDynamicNavRef then safeCall(rebuildDynamicNavRef) end
                if syncHeaderDropdownLabelRef then safeCall(syncHeaderDropdownLabelRef) end
                return true
            end
        end
        return false
    end

    function Window:SetColumns(colCount)
        local n = (tonumber(colCount) == 2) and 2 or 1
        theme.Columns = n
        for _, t in ipairs(Window.Tabs) do
            if t.Columns and #t.Columns == 2 then
                local c1, c2 = t.Columns[1], t.Columns[2]
                if n == 2 then
                    c1.Size = UDim2.new(0.5, -5, 0, 0)
                    c1.Position = UDim2.fromOffset(0, 0)
                    c2.Size = UDim2.new(0.5, -5, 0, 0)
                    c2.Position = UDim2.new(0.5, 5, 0, 0)
                    c2.Visible = true
                else
                    c1.Size = UDim2.new(1, 0, 0, 0)
                    c1.Position = UDim2.fromOffset(0, 0)
                    c2.Visible = false
                end
            end
        end
        return n
    end

    function Window:GetLayout()
        return currentLayoutMode
    end

    function Window:Undo()
        local last = table.remove(UndoHistory)
        if not last then
            Window:Notify({ Title = "Undo", Content = "Tidak ada riwayat untuk dibatalkan.", Duration = 2 })
            return false
        end
        for k, v in pairs(last.flags) do
            Flags[k] = v
            local ctrl = FlagControllers[k]
            if ctrl and ctrl.Set then
                safeCall(ctrl.Set, ctrl, v)
            end
        end
        Window:Notify({ Title = "Undo", Content = "Kembali sebelum: " .. tostring(last.label), Duration = 2 })
        return true
    end

    function Window:BindAction(actionName, keyCode, callback, createTouchButton)
        if not ContextActionService or type(actionName) ~= "string" then return false end
        local fullName = "MenuLib_" .. actionName
        pcall(function() ContextActionService:UnbindAction(fullName) end)
        local ok = pcall(function()
            ContextActionService:BindAction(fullName, function(_, state)
                if state == Enum.UserInputState.Begin and not UserInputService:GetFocusedTextBox() then
                    safeCall(callback)
                end
                return Enum.ContextActionResult.Pass
            end, createTouchButton == true, keyCode)
        end)
        if ok then table.insert(BoundActions, fullName) end
        return ok
    end

    function Window:AttachTooltip(guiObj, tipText)
        if not guiObj or not tipText or tipText == "" then return end
        track(guiObj.MouseEnter:Connect(function()
            local p = UserInputService:GetMouseLocation()
            showTooltipAt(p, tipText)
        end))
        track(guiObj.MouseLeave:Connect(hideTooltip))
        local pressToken = 0
        track(guiObj.InputBegan:Connect(function(inp)
            if inp.UserInputType == Enum.UserInputType.Touch then
                pressToken += 1
                local my = pressToken
                task.delay(0.55, function()
                    if my == pressToken and isAlive(guiObj) then
                        showTooltipAt(inp.Position, tipText)
                    end
                end)
            end
        end))
        track(guiObj.InputEnded:Connect(function(inp)
            if inp.UserInputType == Enum.UserInputType.Touch then
                pressToken += 1
                hideTooltip()
            end
        end))
    end

    function Window:AddThemeTab(tabName)
        local tTab = Window:CreateTab(tabName or "Themes")
        local styleNames = {}
        for k in pairs(MenuLib.Presets) do table.insert(styleNames, k) end
        table.sort(styleNames)

        local palNames = {}
        for k in pairs(MenuLib.ColorPresets) do table.insert(palNames, k) end
        table.sort(palNames)

        local customA = Color3.fromRGB(59, 130, 246)
        local customB = Color3.fromRGB(239, 68, 68)

        tTab:AddSection("Tata Letak (Live)")
        tTab:AddDropdown("Layout (6)", { "SidebarLeft", "SidebarRight", "TopTabs", "BottomDock", "TabDropdown", "QuickGrid" }, currentLayoutMode, function(lMode)
            Window:SetLayout(lMode)
        end)
        tTab:AddToggle("Sidebar Ringkas (HP)", sidebarCollapsed, function(on)
            Window:SetSidebarCollapsed(on)
        end)
        tTab:AddDropdown("Kolom Halaman", { "1 Kolom", "2 Kolom (PC)" }, (theme.Columns == 2) and "2 Kolom (PC)" or "1 Kolom", function(opt)
            Window:SetColumns(opt == "2 Kolom (PC)" and 2 or 1)
        end)
        tTab:AddButton("Undo Config / Reset Terakhir", function()
            Window:Undo()
        end)

        tTab:AddSection("Gaya & Preset Warna")
        tTab:AddDropdown("Gaya Karakter (24)", styleNames, styleName, function(chosen)
            Window:SetStyle(chosen)
        end)
        tTab:AddDropdown("Preset Warna (8)", palNames, "RedBlue", function(pName)
            local p = MenuLib.ColorPresets[pName]
            if p then
                customA, customB = p.From, p.To
                Window:SetColorPreset(p)
            end
        end)

        tTab:AddSection("Warna Otomatis (Live)")
        tTab:AddToggle("Auto Cycle (Biru <-> Merah)", false, function(on)
            Window:SetColorCycle(on, customA, customB, 0.35)
        end)
        tTab:AddToggle("Rainbow (Semua Warna)", false, function(on)
            Window:SetRainbowMode(on, 0.12)
        end)
        tTab:AddColorPicker("Warna 1 (Custom)", customA, function(c)
            customA = c
            Window:SetGradientAccent(customA, customB, false)
        end)
        tTab:AddColorPicker("Warna 2 (Custom)", customB, function(c)
            customB = c
            Window:SetGradientAccent(customA, customB, false)
        end)
        return tTab
    end

    function Window:GetSidebarCollapsed()
        return sidebarCollapsed
    end

    function Window:SetDropShadow(enabled)
        dropShadowEnabled = enabled == true
        DropShadowFrame.Visible = dropShadowEnabled and Main.Visible
        return dropShadowEnabled
    end

    function Window:SetGlassBlur(enabled, blurSize)
        glassBlurEnabled = enabled == true
        local Lighting = nil
        pcall(function() Lighting = game:GetService("Lighting") end)
        if not Lighting then return false end
        if glassBlurEnabled then
            if not GlassBlurObj or not GlassBlurObj.Parent then
                pcall(function()
                    GlassBlurObj = Instance.new("BlurEffect")
                    GlassBlurObj.Name = "MenuLibBlur_" .. slug
                    GlassBlurObj.Parent = Lighting
                end)
            end
            if GlassBlurObj then
                GlassBlurObj.Size = tonumber(blurSize) or 10
                GlassBlurObj.Enabled = Main.Visible
            end
        elseif GlassBlurObj then
            GlassBlurObj.Enabled = false
        end
        return glassBlurEnabled
    end

    function Window:SetWallpaper(assetId, transparency)
        local id = tostring(assetId or "")
        if id == "" then
            WallpaperImage.Visible = false
            WallpaperImage.Image = ""
            return false
        end
        WallpaperImage.Image = id
        WallpaperImage.ImageTransparency = math.clamp(tonumber(transparency) or 0.86, 0, 1)
        WallpaperImage.Visible = true
        return true
    end

    function Window:SetUISound(enabled, soundId)
        uiSoundEnabled = enabled == true
        if uiSoundEnabled and (not uiSoundObj or not uiSoundObj.Parent) then
            local ss = nil
            pcall(function() ss = game:GetService("SoundService") end)
            if ss then
                pcall(function()
                    uiSoundObj = Instance.new("Sound")
                    uiSoundObj.Name = "MenuLibClickSFX"
                    uiSoundObj.SoundId = soundId or "rbxassetid://6895079853"
                    uiSoundObj.Volume = 0.28
                    uiSoundObj.Parent = ss
                end)
            end
        elseif uiSoundObj and soundId then
            uiSoundObj.SoundId = soundId
        end
        return uiSoundEnabled
    end

    function Window:PlayUISound()
        if uiSoundEnabled and uiSoundObj and uiSoundObj.Parent then
            pcall(function() uiSoundObj:Play() end)
        end
    end

    function Window:SetFontPreset(fontName)
        local fp = MenuLib.FontPresets[fontName]
        if not fp then return false end
        currentFontPresetName = fontName
        theme.Font = fp.Font
        theme.FontBold = fp.FontBold
        theme.FontSemi = fp.FontSemi
        applyThemeRefresh()
        return true
    end

    function Window:SetLayerOpacity(layer, opacity)
        local tr = math.clamp(1 - (tonumber(opacity) or 1), 0, 0.92)
        if layer == "Main" then
            Main.BackgroundTransparency = tr
        elseif layer == "Header" then
            Header.BackgroundTransparency = tr
        elseif layer == "Sidebar" and TabContainer then
            TabContainer.BackgroundTransparency = tr
        elseif layer == "Card" then
            for _, d in ipairs(Main:GetDescendants()) do
                if d:IsA("Frame") and d.Name == "Card" then
                    d.BackgroundTransparency = tr
                end
            end
        end
        return 1 - tr
    end

    function Window:ExportThemeJSON()
        local payload = {
            _MenuLib_ThemeVersion = "3.7.0",
            Style = styleName,
            Font = currentFontPresetName,
            Accent = serializeValue(theme.Accent),
            Stroke = serializeValue(theme.Stroke),
            Bg = serializeValue(theme.Bg),
            Header = serializeValue(theme.Header),
            Card = serializeValue(theme.Card),
            Element = serializeValue(theme.Element),
            Text = serializeValue(theme.Text),
            Muted = serializeValue(theme.Muted),
            CornerRadius = theme.CornerRadius,
            ElementRadius = theme.ElementRadius,
        }
        local ok, encoded = pcall(HttpService.JSONEncode, HttpService, payload)
        return ok and encoded or nil
    end

    function Window:ImportThemeJSON(jsonStr)
        local ok, data = pcall(HttpService.JSONDecode, HttpService, tostring(jsonStr or ""))
        if not ok or type(data) ~= "table" then return false, "bad_json" end
        for _, key in ipairs({ "Accent", "Stroke", "Bg", "Header", "Card", "Element", "Text", "Muted" }) do
            if data[key] then
                local c = deserializeValue(data[key])
                if typeof(c) == "Color3" then theme[key] = c end
            end
        end
        if type(data.CornerRadius) == "number" then theme.CornerRadius = data.CornerRadius end
        if type(data.ElementRadius) == "number" then theme.ElementRadius = data.ElementRadius end
        if data.Font and MenuLib.FontPresets[data.Font] then
            Window:SetFontPreset(data.Font)
        else
            applyThemeRefresh()
        end
        return true
    end

    function Window:SetAutoSave(enabled, name)
        autoSaveEnabled = enabled == true
        if name and name ~= "" then autoSaveName = tostring(name) end
        return autoSaveEnabled
    end

    function Window:TriggerAutoSave()
        if not autoSaveEnabled or not hasFS() then return end
        autoSaveToken += 1
        local myToken = autoSaveToken
        task.delay(2.0, function()
            if myToken == autoSaveToken and Alive then
                Window:SaveConfig(autoSaveName, true)
            end
        end)
    end

    function Window:AddConfigTab(tabName)
        local cTab = Window:CreateTab(tabName or "Config")
        local cfgName = autoSaveName or "default"
        local jsonBuf = ""

        cTab:AddSection("Manajemen Config (" .. configFolder .. ")")
        cTab:AddInput("Nama Config", cfgName, function(val)
            if val and val ~= "" then cfgName = val end
        end)
        local list = Window:ListConfigs()
        if #list == 0 then list = { "default" } end
        cTab:AddDropdown("Daftar Config", list, list[1], function(chosen)
            cfgName = chosen
        end)
        cTab:AddButton("Save Config", function()
            Window:SaveConfig(cfgName)
        end)
        cTab:AddButton("Load Config", function()
            Window:LoadConfig(cfgName)
        end)
        cTab:AddButton("Delete Config", function()
            Window:DeleteConfig(cfgName)
        end)
        cTab:AddToggle("Auto Save (Debounce 2s)", autoSaveEnabled, function(on)
            Window:SetAutoSave(on, cfgName)
        end)

        cTab:AddSection("Backup & JSON")
        cTab:AddButton("Undo Perubahan Terakhir", function()
            Window:Undo()
        end)
        cTab:AddButton("Reset Flags", function()
            Window:ResetFlags()
        end)
        cTab:AddButton("Export JSON (Clipboard)", function()
            local j = Window:ExportConfigJSON()
            if j and type(setclipboard) == "function" then
                pcall(setclipboard, j)
                Window:Notify({ Title = "Export", Content = "JSON disalin ke clipboard.", Duration = 2.5 })
            elseif j then
                jsonBuf = j
                Window:Notify({ Title = "Export", Content = "JSON siap (" .. #j .. " byte).", Duration = 2.5 })
            end
        end)
        cTab:AddInput("Paste JSON untuk Import", "", function(txt)
            jsonBuf = txt
        end)
        cTab:AddButton("Import JSON", function()
            if jsonBuf ~= "" then
                local ok = Window:ImportConfigJSON(jsonBuf)
                Window:Notify({ Title = "Import", Content = ok and "Config JSON berhasil dimuat." or "JSON tidak valid.", Duration = 2.5 })
            end
        end)
        return cTab
    end

    if config.AutoLoad then
        task.defer(function()
            if Alive and hasFS() then
                Window:LoadConfig(config.AutoLoadName or "default")
            end
        end)
    end

    return Window




end

return MenuLib
