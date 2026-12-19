# MenuLib — UI Library Roblox (v3.2.0)

UI Library Roblox (Luau) **single-file** tanpa ketergantungan eksternal, siap di-`loadstring` dari GitHub raw. Mendukung **24 gaya karakter**, **8 preset campuran warna**, **warna otomatis (Auto Cycle & Rainbow)**, dan **Multi-Instance Safe** (aman dipakai beberapa script berbeda sekaligus).

## Struktur Repo

```text
roblox-ui-lib/
├── MenuLib.lua     # File utama single-file (v3.2.0)
├── example.lua     # Contoh penggunaan lengkap semua fitur v3.2.0
├── CHANGELOG.md    # Riwayat perubahan versi
├── ROADMAP_200.md  # Daftar 210 ide pengembangan
├── README.md       # Dokumentasi ini
└── .gitignore
```

## Cara Pakai (`loadstring`)

```lua
local MenuLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/WanSeven-W67/UI-Lib-New-W7s/main/MenuLib.lua"))()

local Win = MenuLib:CreateWindow({
    Title = "My Script Hub",
    Subtitle = "v3.2.0",
    Style = "CloudSoft",      -- default: "Minimalist" (24 preset tersedia)
    ColorPreset = "RedBlue",  -- opsional: 8 preset warna atau { From = Color3, To = Color3 }
    ToggleKey = Enum.KeyCode.RightControl,
    AutoScale = true,
    Resizable = true,
    Watermark = true,
    ReducedMotion = false,
    ReplaceExisting = true,   -- set false jika 2 window berjudul sama ingin dibuka bareng
})

-- Tambah tab pengaturan tema lengkap dalam 1 baris:
Win:AddThemeTab("Themes")
```

## 24 Preset Gaya Karakter (`Style`)

- **Umum & Modern:** `Minimalist`, `Mobile`, `Dashboard`, `Light`, `Ocean`, `Emerald`, `Sunset`, `Rose`
- **Hacking & Teknis:** `Cyber`, `CRT_Matrix`, `BlueprintTech`, `SlimeBio`
- **Tegas & Retro:** `BrutalSharp`, `RetroArcade`, `ComicPop`
- **Lembut & Estetik:** `CloudSoft`, `VelvetBlossom`, `ArcticGlass`, `CoffeeHouse`, `PaperSketch`
- **Gelap, Mewah & Unik:** `BloodEclipse`, `Vaporwave`, `SteampunkBrass`, `RoyalVelvet`

## 8 Preset Campuran Warna (`ColorPreset`)

`RedBlue`, `PinkViolet`, `AmberGold`, `EmeraldCyan`, `CrimsonDark`, `IceIndigo`, `LimeTeal`, `CoralRose`

## Warna Otomatis & Kontrol Tema Live

```lua
Win:SetStyle("VelvetBlossom")
Win:SetColorPreset("PinkViolet")
Win:SetAccent(Color3.fromRGB(0, 229, 255))
Win:SetGradientAccent(Color3.fromRGB(239, 68, 68), Color3.fromRGB(59, 130, 246), true)

-- Warna berubah otomatis bolak-balik (misal Biru <-> Merah pelan-pelan)
Win:SetColorCycle(true, Color3.fromRGB(59, 130, 246), Color3.fromRGB(239, 68, 68), 0.35)

-- Warna berputar otomatis melewati semua warna (HSV Rainbow)
Win:SetRainbowMode(true, 0.12)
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
| `AddRadioGroup(text, opts, def, cb, flag?)` | Pilihan tombol sejajar |
| `AddInput(text, placeholder, cb, flag?)` | Input teks |
| `AddNumberInput(text, min, max, def, cb, flag?)` | Input angka ter-clamp |
| `AddKeybind(text, defaultKey, cb, flag?)` | Rebind hotkey (`Backspace`/`Esc` = `None`) |
| `AddColorPicker(text, color3, cb, flag?)` | Color picker HSV + preview RGB |
| `AddAccordion(title, defaultOpen?)` | Sub-panel buka/tutup (`+`/`-`) |
| `AddSearchBar(placeholder, onQuery?)` | Filter elemen di dalam Tab |

## Method Window & Utility

| Method | Fungsi |
| :--- | :--- |
| `Win:AddThemeTab(name?)` | Buat tab tema lengkap otomatis (24 gaya, 8 warna, auto cycle, rainbow, picker) |
| `Win:Notify({ Title, Content, Type, Duration })` | Toast (`Info`/`Success`/`Warning`/`Error`) + countdown bar |
| `Win:SetNotifyMuted(bool)` | Mute/unmute toast |
| `Win:Confirm({ Title, Content, OnConfirm, OnCancel })` | Modal popup konfirmasi |
| `Win:Prompt({ Title, Placeholder, OnSubmit })` | Modal popup input |
| `Win:OpenCommandPalette()` | Command Palette (`Ctrl+K`) |
| `Win:SaveConfig(name)` / `LoadConfig(name)` / `DeleteConfig(name)` / `ListConfigs()` | Config JSON per folder unik window |
| `Win:ExportConfigJSON()` / `ImportConfigJSON(str)` / `ResetFlags()` | Export/import string JSON & reset flags |
| `Win:SetFontSize("Small"\|"Normal"\|"Large")` / `SetOpacity(a)` / `SetReducedMotion(bool)` | Ukuran font, transparansi, mode ringan |
| `Win:SetTitle(t, s?)` / `SetKey(kc)` / `SetWatermark(bool)` / `Center()` / `Lock(bool, msg?)` | Kontrol window |
| `Win:Toggle(state?)` / `Destroy()` / `OnDestroy(fn)` / `GetStats()` / `GetVersion()` | Lifecycle & statistik |

## Multi-Instance Safe

Dua script berbeda yang sama-sama memuat `MenuLib` otomatis aman tanpa bertabrakan:
- `ScreenGui` diberi nama unik `MenuLib_<slug_judul>`.
- Folder config dipisah otomatis ke `MenuLibConfigs/<slug_judul>`.
- Posisi window & watermark di-*cascade* otomatis (`+28px` / `+32px`) dan `DisplayOrder` naik otomatis.
- Disarankan membedakan `ToggleKey` antar script (misal `RightControl` vs `RightShift`).
