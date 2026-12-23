## [3.7.0] - FloatingBtn Patch (2026-12-23)
### Fixed & Added
- **`makeDraggable` (Delta Android / Touch & PC):** menambah guard drag tunggal, `UserInputService.InputEnded`, pembersihan `activeEndedConn` di `DestroyHooks`, `ClampToViewport = true` untuk tombol mini, dan fallback `handle.Activated` dengan `tapDebounce` (`0.25s`) + `lastDragEndAt` agar tap selalu hide/buka menu tanpa double-toggle.
- **Custom Nama & Auto-Pill `FloatingBtn`:** mendukung alias `FloatingText`, `MiniText`, `ToggleText`, `FloatingTitle`, `FloatingButtonText`, dan `ButtonText`; fallback otomatis inisial `Title`; auto-resize lingkaran (`<= 3` char) vs pill (`62-144px` x `42px`); toast `HideBtn` dinamis sesuai teks tombol mini.
- **API Live Tombol Mini:** `Window:SetFloatingText(text)`, `Window:SetFloatingButton(visible)`, `Window:ResetFloatingPosition()`, dan `Window:GetFloatingButton()`.

## [3.7.0] - 2026-12-22
### Changed & Added
- **`makeDraggable` ramah sentuh & anti double-toggle:** memisahkan threshold `Mouse` (`8px`) vs `Touch` (`15px`, dapat diatur lewat `config.TouchDragThreshold` / `config.MouseDragThreshold`), menambah debounce tap `0.25s`, dan menyematkan atribut `FloatingToggle:SetAttribute("MenuLibManagedTap", true)` agar wrapper luar tidak mengikat `Activated` ganda.
- **`ConfirmOnClose` (dialog konfirmasi `CloseBtn`):** default aktif otomatis pada perangkat sentuh (`config.ConfirmOnClose` bisa dioverride `true`/`false`, plus `Window:SetConfirmOnClose(bool)` dan `Window:RequestClose()`). Klik tombol `X` membuka modal `Batal` / `Tutup` bertema aktif sebelum memanggil `Window:Destroy()`.
- **Event resmi `Window:OnLayoutChanged(fn)` (bebas double-fire):** `SetLayout`, `SetSidebarCollapsed`, `SetMinimized`, dan navigasi `QuickGrid` memicu satu emitter `emitLayoutChanged(reason, extra)` (mengembalikan fungsi unsubscribe dan dibersihkan otomatis saat `Destroy()`). `SetSidebarCollapsed` kini memanggil helper internal `applyLayout` langsung tanpa memicu `SetLayout` dua kali.
- **Isolasi `AutoScale`:** `MainScale.Scale` dihitung dari `autoFactor * externalScale` melalui `Window:SetAutoScale(bool)`, `Window:SetScale(n)`, dan `Window:GetScale()` sehingga skala manual skrip luar tidak bentrok dengan `ViewportSize`.
- **Upgrade `CreateTab`:** mengekspos `Tab.Page`, `Tab.Button`, `Tab.Columns`, dan `Tab.Index` langsung pada objek `Tab`, mendukung `tabOpts` (`AutoCanvas = false`, `AutomaticCanvasSize`, `ScrollingEnabled`) untuk tab dengan `ScrollingFrame` bersarang, serta menambah `Tab:SetTitle(newTitle)` dan `Window:SetTabTitle(indexOrName, newTitle)` untuk ganti bahasa dinamis.

## [3.6.4] - 2026-12-19
### Fixed
- **`FloatingBtn` & `makeDraggable` (HP Delta Touch & PC):** Menambahkan parameter `onTap` dengan drag threshold `8px` serta penanganan `UserInputState.Cancel` di `makeDraggable`, menaikkan `FloatingBtn.ZIndex = 50` (`Active = true`, `AutoButtonColor = false`), dan menghapus listener `MouseButton1Click` duplikat agar tap tombol bulat kecil selalu membuka/menyembunyikan menu dengan andal (termasuk setelah menekan tombol `Hide`).

# Changelog — MenuLib

## v3.6.4 (Bug Hunter Deep Fix: 3-State StrokeRole, Gradient Contrast, All ScrollingFrames Clip, Safe FS, Unified FloatingBtn)
- **3-state `StrokeRole` (`"Accent"` | `"Custom"` | `"Default"`):** `addStroke()` kini mendukung parameter ke-5 `role`. 9 border beraksen ditandai `"Accent"` agar tidak lagi tertimpa `theme.Stroke`, sedangkan border `"Custom"` tetap aman.
- **`getReadableTextColor` mendukung gradasi & diperluas:** otomatis menghitung titik tengah `From:Lerp(To, 0.5)` untuk warna gradasi, dan mengganti teks putih *hardcode* di `CommandPalette`, `AddButton`, `AddConfirmButton`, `AddRadioGroup`, serta tombol aksi.
- **`ClipsDescendants = true` di seluruh `ScrollingFrame`:** menutup celah *bleed-over* pada Delta Android di semua 7 `ScrollingFrame` tersisa.
- **`safeIsFile` & `safeIsFolder`:** seluruh 4 panggilan `isfile()`/`isfolder()` kini terbungkus `pcall`.
- **Konsistensi `FloatingBtn` & cleanup koneksi utama:** `FloatingBtn` kini memanggil `Window:Toggle()` (ikut menyinkronkan `ModalUnlockBtn`, `DropShadowFrame`, dan `hideTooltip()`); `FloatingBtn`, `MinBtn`, dan `HideBtn` dibungkus `track(...)`.
- **Sinkron versi penuh:** `Window:GetVersion()` diperbaiki dari `"3.4.0"` ke `"3.6.4"` dan seluruh teks versi lama di `MenuLib.lua` disinkronkan.

## v3.6.2 (Fix Visual Overlap Video Test HP: ClipsDescendants, Inner Stroke Color, QuickGrid Guard, ZIndex)
- **Fix konten tembus di belakang `BottomDock`:** menambahkan `ClipsDescendants = true` dan `ZIndex = 2` pada kedua definisi `PagesHolder` serta `ClipsDescendants = true` / `ZIndex = 5` pada `TabContainer`.
- **Fix warna border dalam nyangkut (misal hijau `CRT_Matrix` saat pindah ke `Minimalist`):** `applyShapeAndFont()` kini ikut menyinkronkan `desc.Color = theme.Stroke` pada seluruh `UIStroke` anak.
- **Fix `< Kembali` & `QuickGridFrame` bentrok di layout lain:** menambahkan guard `currentLayoutMode ~= "QuickGrid"` pada klik `qTile` & `QuickBackBtn` serta offset `PagesHolder` ke `h + 38` di mode `QuickGrid`.
- **Fix `syncCanvas` bentrok `AutomaticCanvasSize` di Delta Android:** `syncCanvas` tidak menimpa `CanvasSize` saat `AutomaticCanvasSize` aktif.
- **Fix spasi `TabIcon` saat ganti layout:** helper `tabLabelFor(t, isCollapsed)` menjaga jarak teks tab saat ada ikon `rbxassetid://`.

## v3.6.1 (Hotfix Forward-Reference `bindTheme` + Validator Scope Check)
- **Fix crash `CreateWindow` baris `855` (`attempt to call a nil value`):** memindahkan deklarasi `local function bindTheme(...)` ke atas `TooltipFrame` sebelum baris `bindTheme(TooltipFrame, ...)` dan `bindTheme(TooltipLabel, ...)` dipanggil.
- **Upgrade `validate_menulib.py`:** menambahkan pemindai otomatis *forward-reference* untuk mendeteksi seluruh `local function` yang dipanggil sebelum baris deklarasinya.

## v3.6.0 (Theme/Visual Upgrade + Full Save/Config + `test_menulib.lua`)
- **Fix typo `theme.FontRegular` -> `theme.Font`** pada `TooltipLabel`.
- **Auto-kontras teks (`getReadableTextColor`)**: warna teks tab aktif & menu dropdown otomatis gelap saat aksen terang (seperti `AmberGold`, `CloudSoft`, atau `Rainbow`).
- **Efek visual & kustomisasi tema baru:** `Window:SetDropShadow(bool)`, `Window:SetGlassBlur(bool, size)`, `Window:SetWallpaper(assetId, transparency)`, `Window:SetUISound(bool, soundId)`, `Window:SetFontPreset(fontName)` (9 font preset), `Window:SetLayerOpacity(layer, opacity)`.
- **Custom Theme Sharing:** `MenuLib:RegisterStyle(name, styleTable)`, `Window:ExportThemeJSON()`, `Window:ImportThemeJSON(jsonStr)`.
- **Save/Config Lengkap:** `_MenuLib_Version = "3.6.0"`, backup `.bak` otomatis sebelum overwrite & fallback jika JSON korup, `config.PerGame = true` (pisah per `PlaceId`), `config.AutoLoad = true`, `Window:SetAutoSave(bool, name)` (debounce 2s), simpan penuh `Style`, `Layout`, `Columns`, `Font`, `SidebarCollapsed`, `Accent`, `Opacity`, `WinPos`, `WinSize`, `DropShadow`, `GlassBlur`.
- **Tab Config siap pakai:** `Window:AddConfigTab(name?)` (input nama, dropdown daftar file, Save/Load/Delete, Auto Save, Undo, Reset, Export/Import JSON clipboard).
- **Skrip uji in-game:** `test_menulib.lua` untuk pengujian otomatis di HP (Delta Android) & PC via F9 console.

## v3.5.0 (HP & PC Precision Patch — All 20 Fixes)
- **Input & Kontrol:** `Active = true` di `Main`, `Header`, `TabContainer`, `PagesHolder`, `HeaderTabMenu`, dan `QuickGridLauncher`; `ModalCursorUnlock` (`Modal = true` opsional via `config.UnlockMouse ~= false`) untuk bebasin kursor di game PC *first-person*; guard `UserInputService:GetFocusedTextBox()` di hotkey toggle & `Ctrl+K`; helper `bindHover` di tombol header/navigasi; `Window:BindAction(name, keyCode, cb, createTouchButton)` berbasis `ContextActionService` (otomatis unbind saat `Destroy()`).
- **Layar, Safe Area & Layout:** `IgnoreGuiInset = false` + `ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets` (aman di `pcall`); reservasi lebar `TitleLabel` saat `HeaderTabDD` aktif (`-192` vs `-120`) + `TextTruncate`; fix `BottomDock` memakai `HorizontalAlignment.Left` agar tab paling kiri tidak terpotong; layout ke-6 `SidebarRight` + `Window:SetSidebarCollapsed(bool)`; live `Window:SetColumns(1 | 2)`.
- **UX & Persistensi:** ikon opsional `CreateTab(tabName, iconId)` (`ImageLabel`); `Window:AttachTooltip(guiObj, text)` (PC hover + HP long-press `0.55s`); persistensi `_MenuLib_Layout`, `_MenuLib_Style`, dan `_MenuLib_Columns` di `SaveConfig`/`LoadConfig` dan `ExportConfigJSON`/`ImportConfigJSON`; snapshot & `Window:Undo()` sebelum `ResetFlags`/`LoadConfig`/`ImportConfigJSON`.
- **Stabilitas & Validasi:** sinkronisasi `HeaderTabDD` satu jalur (`onTabSelectedHook`); `clearNavTempConns()` + `track(...)` untuk seluruh listener navigasi dinamis; guard `isAlive(inst)` (`IsDescendantOf(ScreenGui)`) pada loop `ColorCycle`/`Rainbow`; `TextWrapped = true` pada teks tab/menu/tile/tooltip; `syncCanvas(scrollFrame)` fallback berbasis `AbsoluteContentSize`; validator otomatis `validate_menulib.py`.

## v3.4.0
- **Fix urutan judul `AddCard`:** seluruh 13 `UIListLayout` sekarang memakai `SortOrder = Enum.SortOrder.LayoutOrder`, `cardTitle.LayoutOrder = -100`, dan auto-increment `LayoutOrder` untuk setiap elemen di dalam container sehingga judul **selalu di paling atas**.
- **Fix `FontRole` & `UIStroke` sync:** atribut `FontRole` (`bold`/`semi`/`regular`) disimpan sebelum font diubah, sehingga pindah ke `CRT_Matrix`/`BloodEclipse` lalu kembali ke gaya lain tetap mempertahankan ketebalan huruf. Seluruh `UIStroke` di dalam window ikut menyesuaikan ketebalan & transparansi gaya aktif.
- **5 Preset Tata Letak Live (`Window:SetLayout`):** `SidebarLeft`, `TopTabs`, `BottomDock`, `TabDropdown`, dan `QuickGrid` — langsung tersedia di dropdown `Layout (5)` pada `Window:AddThemeTab()`.
- **Dropdown baru:** `AddActionDropdown(text, actions)` (menu aksi cepat) dan `AddSwatchDropdown(text, swatchMap, default, cb)` (dropdown dengan kotak warna preview).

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
