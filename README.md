# MenuLib — UI Library Roblox (v3.6.1)

UI Library Roblox (Luau) **single-file** tanpa ketergantungan eksternal, siap di-`loadstring` dari GitHub raw. Dirancang untuk **HP (Delta Android) & PC** dengan **6 preset layout live**, **24 gaya karakter**, **8 preset campuran warna**, **9 font preset**, **auto-kontras teks**, **Drop Shadow / Glass Blur / Wallpaper / SFX opsional**, **sistem Save/Config lengkap** (`AutoLoad`, `AutoSave`, `PerGame`, backup `.bak`, `Undo`), dan **Multi-Instance Safe**.

## Struktur Repo

```text
roblox-ui-lib/
├── MenuLib.lua         # File utama single-file (v3.6.1)
├── example.lua         # Contoh penggunaan lengkap fitur v3.6.1
├── test_menulib.lua    # Skrip uji in-game otomatis (HP & PC, cek F9)
├── validate_menulib.py # Validator blok, delimiter & regresi otomatis
├── CHANGELOG.md        # Riwayat perubahan versi (s/d v3.6.1)
├── ROADMAP_200.md      # Daftar 210+ ide pengembangan (sinkron v3.6.1)
├── README.md           # Dokumentasi ini
└── .gitignore
```

## Cara Pakai (`loadstring`)

```lua
local MenuLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/WanSeven-W67/UI-Lib-New-W7s/main/MenuLib.lua"))()

local Win = MenuLib:CreateWindow({
    Title = "My Script Hub",
    Subtitle = "v3.6.1",
    Style = "CloudSoft",      -- default: "Minimalist" (24 preset + RegisterStyle)
    ColorPreset = "RedBlue",  -- opsional: 8 preset warna atau { From = Color3, To = Color3 }
    ToggleKey = Enum.KeyCode.RightControl,
    AutoScale = true,
    Resizable = true,
    Watermark = true,
    UnlockMouse = true,       -- Modal cursor unlock untuk game PC first-person
    PerGame = true,           -- pisah folder config per game.PlaceId
    AutoLoad = false,         -- true untuk muat config otomatis saat inject
    AutoLoadName = "default",
    ReducedMotion = false,
    ReplaceExisting = true,   -- set false jika 2 window berjudul sama ingin dibuka bareng
})

-- Tambah tab pengaturan tema & config lengkap dalam 1 baris:
Win:AddThemeTab("Themes")
Win:AddConfigTab("Config")
```

## 6 Preset Layout Live (`Window:SetLayout`)

`SidebarLeft`, `SidebarRight`, `TopTabs`, `BottomDock`, `TabDropdown`, `QuickGrid` — ditambah `Window:SetSidebarCollapsed(bool)` (mode ringkas HP) dan `Window:SetColumns(1 | 2)` (Split View PC).

## 24 Preset Gaya Karakter (`Style`) + Custom

- **Umum & Modern:** `Minimalist`, `Mobile`, `Dashboard`, `Light`, `Ocean`, `Emerald`, `Sunset`, `Rose`
- **Hacking & Teknis:** `Cyber`, `CRT_Matrix`, `BlueprintTech`, `SlimeBio`
- **Tegas & Retro:** `BrutalSharp`, `RetroArcade`, `ComicPop`
- **Lembut & Estetik:** `CloudSoft`, `VelvetBlossom`, `ArcticGlass`, `CoffeeHouse`, `PaperSketch`
- **Gelap, Mewah & Unik:** `BloodEclipse`, `Vaporwave`, `SteampunkBrass`, `RoyalVelvet`
- **Custom Style:** `MenuLib:RegisterStyle("NamaGaya", { Accent = ..., Bg = ... })`

## 8 Preset Campuran Warna (`ColorPreset`) & 9 Font Preset

- **ColorPreset:** `RedBlue`, `PinkViolet`, `AmberGold`, `EmeraldCyan`, `CrimsonDark`, `IceIndigo`, `LimeTeal`, `CoralRose`
- **FontPreset:** `Gotham`, `SourceSans`, `RobotoMono`, `Code`, `Arcade`, `FredokaOne`, `Merriweather`, `Oswald`, `Ubuntu`

## Visual, Efek & Kontrol Tema Live (v3.6.1)

```lua
Win:SetStyle("VelvetBlossom")
Win:SetColorPreset("PinkViolet")
Win:SetFontPreset("RobotoMono")
Win:SetAccent(Color3.fromRGB(0, 229, 255))
Win:SetGradientAccent(Color3.fromRGB(239, 68, 68), Color3.fromRGB(59, 130, 246), true)
Win:SetColorCycle(true, Color3.fromRGB(59, 130, 246), Color3.fromRGB(239, 68, 68), 0.35)
Win:SetRainbowMode(true, 0.12)

-- Kedalaman visual opsional:
Win:SetDropShadow(true)
Win:SetGlassBlur(true, 10)
Win:SetWallpaper("rbxassetid://...", 0.86)
Win:SetLayerOpacity("Main", 0.92) -- "Main" | "Header" | "Sidebar" | "Card"
Win:SetUISound(true)

-- Export / Import tema custom:
local themeJson = Win:ExportThemeJSON()
Win:ImportThemeJSON(themeJson)
```

## Referensi Komponen API

Sebagian besar komponen mendukung warna solid (`Color3`) **atau** gradasi dinamis (`{ From = Color3, To = Color3 }`).

| Method | Fungsi |
| :--- | :--- |
| `AddSection(text)` / `AddDivider()` / `AddSpacer(h)` | Struktur & pemisah |
| `AddLabel(text)` / `AddParagraph(title, content)` | Teks 1 baris / multi-baris (`:Set`) |
| `AddKeyValue(key, val)` / `AddStatusBadge(text, status, c3?)` | Info pasangan & badge status |
| `AddProgressBar(text, init, max, color?)` | Progress bar (`:Set`, `:Get`) |
| `AddButton(text, cb, color?)` | Tombol hover, border glow & animasi tekan |
| `AddHoldButton(text, sec, cb, color?)` | Tahan tombol sampai bar penuh |
| `AddCooldownButton(text, sec, cb, color?)` | Tombol dengan countdown cooldown |
| `AddCopyButton(text, copyText, color?)` | Salin ke clipboard (`setclipboard`) |
| `AddConfirmButton(text, confirmText, cb, color?)` | Tombol konfirmasi 2x klik |
| `AddToggle(text, default, cb, flag?, color?)` | Switch on/off, border glow & knob bounce |
| `AddToggleKeybind(text, default, key, cb, flag?)` | Toggle + hotkey satu baris |
| `AddCheckbox(text, default, cb, flag?, color?)` | Checkbox klasik |
| `AddSlider(text, min, max, def, cb, flag?, color?)` | Slider warna dinamis + knob pop |
| `AddSliderInput(text, min, max, def, cb, flag?, color?)` | Slider + input angka |
| `AddRangeSlider(text, min, max, dMin, dMax, cb, flag?, color?)` | Slider 2 nilai min–max |
| `AddStepper(text, min, max, step, def, cb, flag?)` | Kontrol `- / +` |
| `AddDropdown(text, opts, def, cb, flag?)` | Dropdown + search & scroll |
| `AddMultiDropdown(text, opts, defs, cb, flag?)` | Multi-select + search & scroll |
| `AddActionDropdown(text, actions)` | Dropdown menu aksi cepat |
| `AddSwatchDropdown(text, swatchMap, def, cb)` | Dropdown dengan preview kotak warna |
| `AddRadioGroup(text, opts, def, cb, flag?)` | Pilihan tombol sejajar |
| `AddInput(text, placeholder, cb, flag?)` | Input teks |
| `AddNumberInput(text, min, max, def, cb, flag?)` | Input angka ter-clamp |
| `AddKeybind(text, defaultKey, cb, flag?)` | Rebind hotkey (`Backspace`/`Esc` = `None`) |
| `AddColorPicker(text, color3, cb, flag?)` | Color picker HSV + preview RGB |
| `AddAccordion(title, defaultOpen?)` | Sub-panel buka/tutup (`+`/`-`) |
| `AddSearchBar(placeholder, onQuery?)` | Filter elemen di dalam Tab |

## Method Window, Save & Utility

| Method | Fungsi |
| :--- | :--- |
| `Win:CreateTab(name, iconId?)` | Buat tab baru dengan ikon `rbxassetid://` opsional |
| `Win:AddThemeTab(name?)` | Tab tema lengkap (6 layout, ringkas HP, 1/2 kolom, 24 gaya, 8 warna, auto cycle, rainbow, picker, Undo) |
| `Win:AddConfigTab(name?)` | Tab manajemen config lengkap (Save/Load/Delete, Auto Save 2s, Undo, Reset, Export/Import JSON) |
| `Win:SetLayout(mode)` / `GetLayout()` | Ganti layout live (`SidebarLeft`, `SidebarRight`, `TopTabs`, `BottomDock`, `TabDropdown`, `QuickGrid`) |
| `Win:SetSidebarCollapsed(bool)` / `SetColumns(1\|2)` | Mode sidebar ringkas HP & Split View 2 kolom PC |
| `Win:AttachTooltip(guiObj, text)` | Tooltip lintas platform (PC hover + HP long-press `0.55s`) |
| `Win:BindAction(name, keyCode, cb, touchBtn?)` | Action keybind berbasis `ContextActionService` (auto-unbind saat `Destroy`) |
| `Win:SaveConfig(name, silent?)` / `LoadConfig(name)` | Simpan/muat lengkap (flags + layout + style + font + posisi + ukuran + backup `.bak`) |
| `Win:SetAutoSave(bool, name?)` / `TriggerAutoSave()` | Auto-save dengan debounce `2.0s` |
| `Win:Undo()` / `ResetFlags()` | Batalkan perubahan config/reset terakhir |
| `Win:ExportConfigJSON()` / `ImportConfigJSON(str)` | Export/import string JSON lengkap dengan `_MenuLib_Version` |
| `Win:Notify({ Title, Content, Type, Duration })` | Toast (`Info`/`Success`/`Warning`/`Error`) + countdown bar |
| `Win:Confirm(...)` / `Prompt(...)` / `OpenCommandPalette()` | Modal konfirmasi, input, & `Ctrl+K` |
| `Win:SetFontSize(...)` / `SetOpacity(a)` / `SetReducedMotion(bool)` | Skala teks, transparansi, & mode ringan |
| `Win:Toggle(state?)` / `Destroy()` / `OnDestroy(fn)` / `GetStats()` | Lifecycle & statistik (`version == "3.6.1"`) |

## Pengujian Otomatis

- **Validator statis (PC/Python):** jalankan `python3 validate_menulib.py` untuk mengecek keseimbangan blok/delimiter dan **44 cek regresi**.
- **Tes in-game Roblox (HP & PC):** jalankan `test_menulib.lua` setelah meng-upload `MenuLib.lua` v3.6.1 ke GitHub, lalu lihat hasil `[PASS]/[FAIL]` di Console `F9`.

## Multi-Instance Safe

Dua script berbeda yang sama-sama memuat `MenuLib` otomatis aman tanpa bertabrakan:
- `ScreenGui` diberi nama unik `MenuLib_<slug_judul>` dengan `DeviceSafeInsets` (aman dari poni/notch HP).
- Folder config dipisah otomatis ke `MenuLibConfigs/<slug_judul>` (plus `/place_<PlaceId>` jika `PerGame = true`).
- Posisi window & watermark di-*cascade* otomatis (`+28px` / `+32px`) dan `DisplayOrder` naik otomatis.
