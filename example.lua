--[[
    Contoh lengkap MenuLib v3.6.4 (HP & PC Edition)
    Menampilkan: 6 layout live, 24 gaya karakter + RegisterStyle,
    9 font preset, auto-kontras, DropShadow, GlassBlur, Wallpaper,
    Tooltip lintas platform, AutoSave/AutoLoad/PerGame, Undo,
    AddThemeTab(), dan AddConfigTab().
]]

-- URL raw GitHub repo kamu:
-- local MenuLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/WanSeven-W67/UI-Lib-New-W7s/main/MenuLib.lua"))()
local MenuLib = require(script.Parent.MenuLib)

local RedBlue = MenuLib.ColorPresets.RedBlue

local Win = MenuLib:CreateWindow({
    Title = "My Script Hub",
    Subtitle = "v3.6.4",
    Style = "CloudSoft",
    ColorPreset = "RedBlue",
    ToggleKey = Enum.KeyCode.RightControl,
    AutoScale = true,
    Resizable = true,
    Watermark = true,
    UnlockMouse = true,
    PerGame = true,
    AutoLoad = false,
    ReducedMotion = false,
})

Win:SetDropShadow(true)

-- Tab 1: Tombol & Toggle (dengan ikon opsional)
local MainTab = Win:CreateTab("Main", "rbxassetid://6034509993")
local Left = MainTab:AddCard("Tombol & Toggle", 1)

Left:AddParagraph("MenuLib v3.6.4", "Tekan Ctrl+K untuk Command Palette, RightControl untuk buka/tutup UI.")
Left:AddStatusBadge("Status", "READY", Color3.fromRGB(34, 197, 94))
Left:AddDivider()

local gBtn = Left:AddButton("Tombol Gradasi", function()
    Win:Notify({ Title = "Button", Content = "Tombol gradasi aktif!", Type = "Success", Duration = 2.5 })
end, RedBlue)
if gBtn and typeof(gBtn) == "Instance" then
    Win:AttachTooltip(gBtn, "Hover di PC atau tahan di HP untuk melihat tooltip!")
end

Left:AddHoldButton("Hold Button (1.5s)", 1.5, function()
    Win:Notify({ Title = "Hold", Content = "Berhasil ditahan!", Type = "Info", Duration = 2 })
end, Color3.fromRGB(16, 185, 129))

Left:AddCooldownButton("Cooldown Button (3s)", 3, function()
    Win:Notify({ Title = "Cooldown", Content = "Tunggu 3 detik...", Type = "Warning", Duration = 2 })
end, Color3.fromRGB(249, 115, 22))

Left:AddCopyButton("Copy Link Repo", "https://raw.githubusercontent.com/WanSeven-W67/UI-Lib-New-W7s/main/MenuLib.lua")

Left:AddConfirmButton("Reset Flags", "Klik lagi!", function()
    Win:ResetFlags()
end, Color3.fromRGB(239, 68, 68))

Left:AddToggle("Auto Farm", false, function(on)
    print("Auto Farm:", on)
end, "auto_farm", RedBlue)

Left:AddToggleKeybind("Toggle + Keybind", false, Enum.KeyCode.F, function(on, key)
    print("ToggleKeybind:", on, key)
end, "tk_demo")

Left:AddCheckbox("Checkbox Contoh", true, function(on)
    print("Checkbox:", on)
end, "chk_demo")

-- Tab 2: Slider & Pilihan
local CtrlTab = Win:CreateTab("Controls")
local Right = CtrlTab:AddCard("Slider, Pilihan & Input", 1)

local Prog = Right:AddProgressBar("Progress", 50, 100, RedBlue)
Right:AddSlider("Slider Gradasi", 0, 100, 50, function(v)
    Prog:Set(v, 100)
end, "sl_grad", RedBlue)

Right:AddSliderInput("Slider + Angka", 16, 120, 32, function(v)
    print("SliderInput:", v)
end, "sl_in")

Right:AddRangeSlider("Range Min-Max", 0, 100, 20, 80, function(a, b)
    print("Range:", a, b)
end, "rng_demo", Color3.fromRGB(249, 115, 22))

Right:AddStepper("Stepper", 0, 20, 1, 5, function(v)
    print("Stepper:", v)
end, "step_demo")

Right:AddDropdown("Dropdown", { "Normal", "Cepat", "Otomatis", "Ringan" }, "Normal", function(v)
    print("Dropdown:", v)
end, "drop_demo")

Right:AddMultiDropdown("Multi-Dropdown", { "Player", "NPC", "Boss", "Chest" }, { "NPC" }, function(list)
    print("Multi:", table.concat(list, ", "))
end, "multi_demo")

Right:AddRadioGroup("Radio Group", { "Near", "Low", "All" }, "Near", function(v)
    print("Radio:", v)
end, "radio_demo")

local Acc = Right:AddAccordion("Input & Keybind", false)
Acc:AddInput("Nama", "Ketik...", function(txt) print("Input:", txt) end, "inp_demo")
Acc:AddNumberInput("Angka (1-100)", 1, 100, 10, function(n) print("Number:", n) end, "num_demo")
Acc:AddKeybind("Hotkey (Esc = None)", Enum.KeyCode.G, function(k) print("Keybind:", k.Name) end, "key_demo")

-- Tab 3 & 4: Tema & Config siap pakai (masing-masing 1 baris!)
Win:AddThemeTab("Themes")
Win:AddConfigTab("Config")

Win:Notify({
    Title = "MenuLib v" .. Win:GetStats().version,
    Content = "Siap dipakai: 6 layout, 24 gaya, tooltip & config lengkap!",
    Type = "Success",
    Duration = 3,
})
