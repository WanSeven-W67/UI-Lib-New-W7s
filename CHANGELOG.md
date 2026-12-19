# Changelog — MenuLib

## v3.3.0
- **Fix Live Style Switch (`SetStyle`):** sekarang ikut mengubah `UICorner.CornerRadius` (sudut tajam `0px` vs bulat `18px`), ketebalan `UIStroke`, dan `Font` secara langsung — bukan cuma warnanya saja.
- **Minimize vs Hide vs Kill GUI:**
  - Tombol **`_`** = **Minimize** (melipat window ke header bar saja; tap **`+`** untuk membuka lagi).
  - Tombol **`H`** = **Hide** (menyembunyikan window; selalu bisa dibuka lagi lewat **tombol bulat `UI`** di HP atau keybind `RightControl` di PC).
  - Tombol **`X`** merah = **Kill GUI** (`Window:Destroy()`).
- **Mobile Friendly:** tombol bulat *floating* (`UI`) sekarang aktif otomatis agar pengguna HP tidak pernah terkunci tanpa keyboard.
- **Watermark** dipindah ke bawah topbar Roblox (`y = 56`) dan bisa di-drag.
- **Fix label ganda** `"(Tahan) (Tahan)"` pada `AddHoldButton`.

## v3.2.0
- Menambahkan **15 gaya karakter baru** (total **24 preset**): `BrutalSharp`, `CRT_Matrix`, `CloudSoft`, `VelvetBlossom`, `BloodEclipse`, `RetroArcade`, `BlueprintTech`, `CoffeeHouse`, `ArcticGlass`, `Vaporwave`, `ComicPop`, `SteampunkBrass`, `SlimeBio`, `RoyalVelvet`, `PaperSketch`.
- Menambahkan **8 preset campuran warna** (`MenuLib.ColorPresets`): `RedBlue`, `PinkViolet`, `AmberGold`, `EmeraldCyan`, `CrimsonDark`, `IceIndigo`, `LimeTeal`, `CoralRose`.
- Menambahkan `Window:SetColorPreset()`, `Window:SetColorCycle(bool, colorA, colorB, speed)` (2 warna bolak-balik), `Window:SetRainbowMode(bool, speed)` (HSV semua warna), dan `Window:AddThemeTab(name?)`.

## v3.1.0
- **Multi-Instance Safe:** nama `ScreenGui` otomatis unik per judul (`MenuLib_<slug>`), folder config terpisah (`MenuLibConfigs/<slug>`), `DisplayOrder` bertingkat, serta posisi window & watermark otomatis *cascade*.
- Menambahkan komponen baru: `AddHoldButton`, `AddCooldownButton`, `AddCopyButton`, `AddCheckbox`, `AddSliderInput`, dan `AddAccordion`.

## v3.0.0
- Menambahkan cheat-sheet command penggunaan lengkap di bagian atas `MenuLib.lua`.
- Menambahkan dukungan **gradasi dinamis (`UIGradient`)**, **border menyala saat hover/ON**, **animasi bounce knob (`EasingStyle.Back`)**, dan **press scale** pada tombol.
- Menambahkan `Window:SetGradientAccent()`, `Window:SetReducedMotion()`, `Window:Confirm()`, `Window:Prompt()`, dan `Window:OpenCommandPalette()` (`Ctrl+K`).

## v2.2.1
- Menambahkan parameter warna kustom opsional (`Color3`) pada tombol, toggle, slider, range slider, confirm button, dan progress bar + knob bulat pada slider.

## v2.2.0
- Menambahkan 5 preset tema (`Light`, `Ocean`, `Emerald`, `Sunset`, `Rose`).
- Upgrade toast notification dengan `Type` (`Info`/`Success`/`Warning`/`Error`), bar countdown, dan `SetNotifyMuted`.
- Menambahkan `AddRangeSlider`, `AddRadioGroup`, `AddToggleKeybind`, `AddKeyValue`, `SetFontSize`, dan `OnDestroy`.

## v2.1.0
- Menambahkan `AddDivider`, `AddSpacer`, `AddProgressBar`, `AddStatusBadge`, `AddStepper`, `AddNumberInput`, `AddConfirmButton`, `AddSearchBar`.
- Menambahkan `Lock`, `SetTitle`, `Center`, `SetOpacity`, `SetKey`, `ResetFlags`, `ExportConfigJSON`, `ImportConfigJSON`, `GetStats`, `GetVersion`, `Tab:Select`, `Tab:GetName`.

## v2.0.0
- Menambahkan sistem `Flags` & Config JSON (`SaveConfig`/`LoadConfig`/`DeleteConfig`/`ListConfigs`), `AddMultiDropdown`, Search+Scroll pada Dropdown, `AddColorPicker` (HSV), `AddParagraph`, `Watermark`, `AutoScale`, `ResizeHandle`, `SetStyle`/`SetAccent`, `pcall` safety, dan full connection cleanup.

## v1.0.0
- Rilis awal single-file dengan 4 preset (`Minimalist`, `Cyber`, `Mobile`, `Dashboard`).
