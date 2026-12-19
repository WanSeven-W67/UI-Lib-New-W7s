# roblox-ui-lib (v2.0)

UI Library Roblox (Luau) **single-file** tanpa ketergantungan eksternal, dengan **4 preset desain** dan sistem komponen lengkap siap `loadstring` dari GitHub.

- **`Minimalist`** — Gelap modern (gaya Fluent/Rayfield), sudut halus, sidebar kiri.
- **`Cyber`** — Hitam pekat dengan garis tepi neon kontras tinggi & font monospace.
- **`Mobile`** — Ukuran ringkas, tab horizontal di atas, tombol besar untuk sentuhan, tombol *floating* aktif otomatis.
- **`Dashboard`** — Layout 2 kolom (*grid*) dengan *card/section* rapi untuk banyak fitur.

## Fitur Baru di v2.0

- **Config Save / Load / Delete / List** (`Flags` + JSON via `writefile` / `readfile`)
- **Multi-Dropdown** (checkbox) & **Dropdown dengan Search + Scroll**
- **Color Picker (HSV)** lengkap dengan preview RGB
- **Paragraph** (judul + teks deskripsi multi-baris)
- **Live Theme & Accent Switcher** (`Window:SetStyle`, `Window:SetAccent`)
- **Auto `UIScale`** untuk layar HP/kecil + **Resize Handle** di pojok kanan bawah
- **Watermark Status Bar** (FPS, Ping, Jam)
- **Keybind Reset** (`Backspace` / `Escape` = `None`)
- **Stabilitas**: semua callback dibungkus `pcall` dan seluruh koneksi event (drag, resize, slider, keybind, color picker, watermark) otomatis di-*disconnect* saat `Window:Destroy()`

## Cara Pakai (`loadstring`)

```lua
local MenuLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/USERNAME/REPO/main/MenuLib.lua"))()

local Window = MenuLib:CreateWindow({
    Title = "My Script Hub",
    Subtitle = "v2.0",
    Style = "Minimalist", -- "Minimalist" | "Cyber" | "Mobile" | "Dashboard"
    ConfigFolder = "MyHubConfigs",
    ToggleKey = Enum.KeyCode.RightControl,
    AutoScale = true,
    Resizable = true,
    Watermark = true,
})
```

## Referensi API

| Method | Fungsi |
| :--- | :--- |
| `AddSection(text)` | Judul pemisah kelompok fitur |
| `AddLabel(text)` | Label satu baris (`:Set`) |
| `AddParagraph(title, content)` | Kotak info multi-baris (`:Set`) |
| `AddButton(text, cb)` | Tombol dengan hover/click tween |
| `AddToggle(text, default, cb, flag?)` | Switch on/off (`:Set`, `:Get`) |
| `AddSlider(text, min, max, default, cb, flag?)` | Slider mouse & touch (`:Set`, `:Get`) |
| `AddDropdown(text, opts, default, cb, flag?)` | Dropdown + search & scroll (`:Refresh`, `:Set`, `:Get`) |
| `AddMultiDropdown(text, opts, defaults, cb, flag?)` | Multi-select + search & scroll (`:Refresh`, `:Set`, `:Get`) |
| `AddInput(text, placeholder, cb, flag?)` | Kotak input teks (`:Set`, `:Get`) |
| `AddKeybind(text, defaultKey, cb, flag?)` | Rebind hotkey, `Backspace`/`Esc` = `None` (`:Set`, `:Get`) |
| `AddColorPicker(text, color3, cb, flag?)` | Picker HSV dengan preview RGB (`:Set`, `:Get`) |
| `Window:SetStyle(name)` / `Window:SetAccent(c3)` | Ganti tema/aksen secara live |
| `Window:SetWatermark(bool, customText?)` | Aktifkan/matikan watermark FPS/Ping/Jam |
| `Window:SaveConfig(name)` / `LoadConfig(name)` / `DeleteConfig(name)` / `ListConfigs()` | Kelola config JSON |
| `Window:Notify({ Title, Content, Duration })` | Notifikasi toast kanan bawah |
| `Window:Toggle(state?)` / `Window:Destroy()` | Sembunyikan / tampilkan / hapus UI & bersihkan listener |

## Push ke GitHub

```bash
git init
git add .
git commit -m "Release MenuLib v2.0"
git branch -M main
git remote add origin https://github.com/USERNAME/REPO.git
git push -u origin main
```
