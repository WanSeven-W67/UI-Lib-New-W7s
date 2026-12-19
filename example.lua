--[[
    Contoh lengkap MenuLib v3.0.0
    Menampilkan gradasi dinamis (Merah -> Biru), border menyala saat hover/ON,
    animasi bounce knob, Command Palette (Ctrl+K), Modal Confirm/Prompt,
    dan semua command utama.
]]

-- Saat sudah di-upload ke GitHub, ganti baris ini dengan:
-- local MenuLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/USERNAME/REPO/main/MenuLib.lua"))()
local MenuLib = require(script.Parent.MenuLib)

local RedBlue = {
    From = Color3.fromRGB(239, 68, 68),
    To = Color3.fromRGB(59, 130, 246),
}

local Window = MenuLib:CreateWindow({
    Title = "My Script Hub",
    Subtitle = "v3.0",
    Style = "Cyber", -- Minimalist | Cyber | Mobile | Dashboard | Light | Ocean | Emerald | Sunset | Rose
    ConfigFolder = "MyHubConfigs",
    ToggleKey = Enum.KeyCode.RightControl,
    AutoScale = true,
    Resizable = true,
    Watermark = true,
    ReducedMotion = false,
})

-- Aktifkan gradasi animasi merah -> biru pada garis header
Window:SetGradientAccent(RedBlue.From, RedBlue.To, true)

local MainTab = Window:CreateTab("Main")

local Left = MainTab:AddCard("Kontrol Dinamis", 1)
Left:AddParagraph("MenuLib v3.0.0", "Tekan Ctrl+K untuk Command Palette, RightControl untuk buka/tutup UI.")
Left:AddStatusBadge("Library", "READY", Color3.fromRGB(34, 197, 94))
Left:AddDivider()

Left:AddButton("Tombol Gradasi (Merah -> Biru)", function()
    Window:Notify({
        Title = "Berhasil",
        Content = "Border menyala & animasi tekan aktif!",
        Type = "Success",
        Duration = 3,
    })
end, RedBlue)

Left:AddToggle("Toggle Border Glow", false, function(on)
    print("Toggle status:", on)
end, "glow_toggle", RedBlue)

Left:AddSlider("Slider Gradasi Dinamis", 0, 100, 50, function(val)
    print("Slider value:", val)
end, "dyn_speed", RedBlue)

Left:AddConfirmButton("Reset Semua", "Klik lagi!", function()
    Window:ResetFlags()
end, Color3.fromRGB(239, 68, 68))

local Right = MainTab:AddCard("Komponen Lain", 2)
Right:AddToggleKeybind("Toggle + Keybind", false, Enum.KeyCode.F, function(on, key)
    print("ToggleKeybind:", on, key)
end, "tk_demo")

Right:AddRangeSlider("Range Min-Max", 0, 100, 20, 80, function(a, b)
    print("Range:", a, b)
end, "range_demo", Color3.fromRGB(249, 115, 22))

Right:AddStepper("Jumlah Step", 0, 20, 1, 5, function(v)
    print("Stepper:", v)
end, "step_demo")

Right:AddRadioGroup("Target Mode", { "Near", "Low", "All" }, "Near", function(choice)
    print("Radio:", choice)
end, "radio_demo")

Right:AddDropdown("Mode", { "Normal", "Cepat", "Otomatis", "Ringan" }, "Normal", function(v)
    print("Dropdown:", v)
end, "mode_demo")

Right:AddMultiDropdown("Filter", { "Player", "NPC", "Boss", "Chest" }, { "NPC" }, function(list)
    print("Multi:", table.concat(list, ", "))
end, "multi_demo")

Right:AddButton("Buka Modal Confirm", function()
    Window:Confirm({
        Title = "Konfirmasi",
        Content = "Jalankan aksi contoh ini?",
        OnConfirm = function()
            Window:Notify({ Title = "Confirm", Content = "Dikonfirmasi!", Type = "Info" })
        end,
    })
end)

Right:AddButton("Buka Command Palette (Ctrl+K)", function()
    Window:OpenCommandPalette()
end)

-- Tab Settings
local SettingsTab = Window:CreateTab("Settings")
local ThemeCard = SettingsTab:AddCard("Tema & Performa", 1)
ThemeCard:AddDropdown("Preset Style", {
    "Minimalist", "Cyber", "Mobile", "Dashboard",
    "Light", "Ocean", "Emerald", "Sunset", "Rose"
}, "Cyber", function(style)
    Window:SetStyle(style)
end)
ThemeCard:AddRadioGroup("Ukuran Font", { "Small", "Normal", "Large" }, "Normal", function(sz)
    Window:SetFontSize(sz)
end)
ThemeCard:AddToggle("Reduced Motion", false, function(on)
    Window:SetReducedMotion(on)
end)
ThemeCard:AddToggle("Watermark", true, function(on)
    Window:SetWatermark(on)
end)

local ConfigCard = SettingsTab:AddCard("Config & Utility", 2)
local cfgInput = ConfigCard:AddInput("Nama Config", "default")
ConfigCard:AddButton("Save Config", function()
    Window:SaveConfig(cfgInput:Get() ~= "" and cfgInput:Get() or "default")
end)
ConfigCard:AddButton("Load Config", function()
    Window:LoadConfig(cfgInput:Get() ~= "" and cfgInput:Get() or "default")
end)
ConfigCard:AddButton("Tutup UI", function()
    Window:Destroy()
end, Color3.fromRGB(190, 62, 68))
