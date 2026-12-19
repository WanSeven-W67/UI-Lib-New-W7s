--[[
    test_menulib.lua — Skrip Uji Menyeluruh MenuLib v3.6.0 (HP / Delta Android & PC)
    Cara pakai:
      1. Upload MenuLib.lua v3.6.0 ke repo GitHub kamu (atau ganti RAW_URL di bawah).
      2. Jalankan script ini di Roblox executor (Delta / PC).
      3. Buka Console (F9) untuk melihat laporan [PASS] / [FAIL].
]]

local RAW_URL = "https://raw.githubusercontent.com/WanSeven-W67/UI-Lib-New-W7s/main/MenuLib.lua"
local MenuLib = loadstring(game:HttpGet(RAW_URL))()

local passed, failed = 0, 0
local function check(name, cond, detail)
    if cond then
        passed += 1
        print("[PASS] " .. name)
    else
        failed += 1
        warn("[FAIL] " .. name .. (detail and (" — " .. tostring(detail)) or ""))
    end
end

-- 1. Uji RegisterStyle (tema custom baru)
local regOk = MenuLib:RegisterStyle("W7sCustomTest", {
    Accent = Color3.fromRGB(255, 200, 40), -- sengaja terang untuk tes auto-kontras!
    Bg = Color3.fromRGB(16, 18, 26),
    Card = Color3.fromRGB(24, 28, 40),
    CornerRadius = 10,
    ElementRadius = 6,
})
check("MenuLib:RegisterStyle", regOk and MenuLib.Presets.W7sCustomTest ~= nil)

-- 2. Buat Window dengan opsi baru v3.6.0
local Win = MenuLib:CreateWindow({
    Title = "MenuLib Test v3.6.0",
    Subtitle = "HP & PC Audit",
    Style = "Minimalist",
    PerGame = true,
    AutoLoad = false,
    UnlockMouse = true,
    FloatingText = "TEST",
})
check("CreateWindow", Win ~= nil)

local stats = Win:GetStats()
check("Version == 3.6.0", stats.version == "3.6.0", "got " .. tostring(stats.version))

-- 3. Tab Demo + Card + Tooltip + Ikon opsional
local TabMain = Win:CreateTab("Main", "rbxassetid://6034509993")
local Card1 = TabMain:AddCard("Kontrol Uji (Judul Wajib di Atas)", 1)
Card1:AddToggle("Test Toggle", false, function(v)
    print("Toggle:", v)
end)
Card1:AddSlider("Test Slider", 0, 100, 45, function(v)
    print("Slider:", v)
end)
local infoBtn = Card1:AddButton("Cek Tooltip (Hover PC / Tahan HP)", function()
    Win:Notify({ Title = "Info", Content = "Tooltip aktif saat hover / tahan!", Duration = 2.5 })
end)
if infoBtn and typeof(infoBtn) == "Instance" then
    Win:AttachTooltip(infoBtn, "Contoh tooltip lintas HP & PC!")
end

-- 4. Uji 6 Live Layouts + Sidebar Collapsed + 2 Kolom
for _, lay in ipairs({ "SidebarLeft", "SidebarRight", "TopTabs", "BottomDock", "TabDropdown", "QuickGrid", "SidebarLeft" }) do
    Win:SetLayout(lay)
    check("SetLayout(" .. lay .. ")", Win:GetLayout() == lay)
    task.wait(0.08)
end
check("SetSidebarCollapsed(true)", Win:SetSidebarCollapsed(true) == true)
task.wait(0.08)
check("SetSidebarCollapsed(false)", Win:SetSidebarCollapsed(false) == false)
check("SetColumns(2)", Win:SetColumns(2) == 2)
task.wait(0.08)
check("SetColumns(1)", Win:SetColumns(1) == 1)

-- 5. Uji Visual Baru (Font, DropShadow, GlassBlur, Auto-Contrast, LayerOpacity)
check("SetFontPreset(RobotoMono)", Win:SetFontPreset("RobotoMono") == true)
task.wait(0.05)
check("SetFontPreset(Gotham)", Win:SetFontPreset("Gotham") == true)
check("SetDropShadow(true)", Win:SetDropShadow(true) == true)
check("SetGlassBlur(true, 8)", Win:SetGlassBlur(true, 8) == true)
task.wait(0.15)
check("SetGlassBlur(false)", Win:SetGlassBlur(false) == false)
check("SetLayerOpacity(Main, 0.92)", Win:SetLayerOpacity("Main", 0.92) > 0.8)

-- Ganti ke tema custom beraksen terang (cek teks tab aktif tetap kontras)
Win:SetStyle("W7sCustomTest")
task.wait(0.1)
Win:SetStyle("Minimalist")

-- 6. Uji Theme JSON Round-Trip
local themeJson = Win:ExportThemeJSON()
check("ExportThemeJSON", type(themeJson) == "string" and #themeJson > 10)
local impThemeOk = Win:ImportThemeJSON(themeJson)
check("ImportThemeJSON", impThemeOk == true)

-- 7. Uji Config JSON Round-Trip + Undo
local cfgJson = Win:ExportConfigJSON()
check("ExportConfigJSON (has _MenuLib_Version)", type(cfgJson) == "string" and string.find(cfgJson, "_MenuLib_Version") ~= nil)
local impCfgOk = Win:ImportConfigJSON(cfgJson)
check("ImportConfigJSON", impCfgOk == true)
check("Undo after Import", Win:Undo() == true)

-- 8. Uji ContextActionService BindAction
local casOk = Win:BindAction("TestPing", Enum.KeyCode.P, function()
    Win:Notify({ Title = "CAS", Content = "Aksi Keybind P jalan!", Duration = 2 })
end, false)
check("BindAction (CAS)", casOk == true)

-- 9. Tambah Tab Themes & Config siap pakai
Win:AddThemeTab("Themes")
Win:AddConfigTab("Config")

Win:Notify({
    Title = "MenuLib Test Selesai",
    Content = string.format("PASS: %d | FAIL: %d (Cek F9)", passed, failed),
    Duration = 5,
})
print(string.format("=== TEST RESULT: PASS=%d FAIL=%d ===", passed, failed))
