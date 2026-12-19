# MenuLib — Roadmap 210 Ide Fitur & Peningkatan

Daftar **210 ide konkret** untuk mengembangkan `MenuLib` secara bertahap tanpa bikin file utama berat atau rawan error. Fitur yang sudah ada di **v2.1.0** ditandai `[x]`.

## 1. Layout & Navigasi (15)
1. [x] Sidebar kiri untuk daftar Tab (`Minimalist`, `Cyber`, `Dashboard`)
2. [x] Top bar tab horizontal scroll (`Mobile`)
3. [x] Layout 2 kolom grid (`Dashboard`)
4. [x] Auto `UIScale` berdasarkan ukuran layar (`ViewportSize`)
5. [x] Resize handle di pojok kanan bawah window
6. [x] `Window:Center()` untuk reset posisi ke tengah
7. [x] `Tab:Select()` untuk pindah tab lewat kode
8. [ ] Sidebar collapsible (mode ikon saja)
9. [ ] Kategori/group header di dalam Sidebar
10. [ ] Sub-tab di dalam satu Tab
11. [ ] Breadcrumb indikator `Tab > Section` di header
12. [ ] Drag & drop urutan Tab
13. [ ] Layout 3 kolom untuk monitor ultrawide
14. [ ] Split view (dua tab tampil berdampingan)
15. [ ] Tombol pin window (selalu paling depan / `ZIndex` tinggi)

## 2. Komponen Input & Kontrol (15)
16. [x] Button standar dengan hover/click tween
17. [x] Two-click Confirm Button (`AddConfirmButton`)
18. [x] Toggle switch dengan animasi knob
19. [x] Slider mouse & touch
20. [x] Stepper numerik `- / +` (`AddStepper`)
21. [x] TextBox Input (`AddInput`)
22. [x] Number Input clamped (`AddNumberInput`)
23. [x] Dropdown dengan search & scroll
24. [x] Multi-Dropdown dengan checkbox & search
25. [x] Color Picker HSV + preview RGB
26. [x] Keybind rebind + reset (`Backspace`/`Esc` = `None`)
27. [x] Range Slider (dua knob: min & max sekaligus)
28. [x] Radio Group (pilih satu dari tombol sejajar)
29. [ ] Segmented Control / pill switch
30. [x] Toggle + Keybind gabungan dalam satu baris

## 3. Elemen Visual & Display (15)
31. [x] Section header (`AddSection`)
32. [x] Label dinamis (`AddLabel`)
33. [x] Paragraph multi-baris (`AddParagraph`)
34. [x] Divider horizontal (`AddDivider`)
35. [x] Spacer vertikal (`AddSpacer`)
36. [x] Progress Bar dinamis (`AddProgressBar`)
37. [x] Status Badge pill (`AddStatusBadge`)
38. [ ] Image / Banner card (`ImageLabel` dengan aspect ratio)
39. [ ] Icon pack bawaan (Lucide/SVG sprite sheet)
40. [ ] Badge angka notifikasi pada tombol Tab
41. [ ] Sparkline / mini grafik garis untuk FPS atau ping
42. [ ] Table view sederhana (kolom & baris scroll)
43. [x] Key-Value card (misal info player/server rapi)
44. [ ] Code / Log Viewer monospace dengan scroll
45. [ ] Avatar thumbnail card (`GetUserThumbnailAsync`)

## 4. Notifikasi & Dialog (15)
46. [x] Toast notification di pojok kanan bawah
47. [x] Auto-fade in/out dengan durasi kustom
48. [x] Overlay lock/pause (`Window:Lock`)
49. [x] Tipe toast (`Info`, `Success`, `Warning`, `Error`)
50. [ ] Toast dengan tombol aksi (`Undo`, `Open`)
51. [x] Progress bar countdown di bagian bawah toast
52. [ ] Batas maksimum toast tampil bersamaan (queue)
53. [ ] Posisi toast bisa dipilih (kanan bawah / atas / kiri)
54. [ ] Modal konfirmasi popup (Ya / Batal)
55. [ ] Modal input prompt cepat
56. [ ] Announcement banner tipis di bawah header
57. [x] Mute notifikasi saat mode fokus
58. [ ] Riwayat notifikasi (log panel)
59. [ ] Sound effect opsional saat toast muncul
60. [ ] Deduplikasi toast dengan pesan identik

## 5. Tema & Kustomisasi (15)
61. [x] Preset `Minimalist`
62. [x] Preset `Cyber`
63. [x] Preset `Mobile`
64. [x] Preset `Dashboard`
65. [x] Live `Window:SetStyle(name)`
66. [x] Live `Window:SetAccent(color3)`
67. [x] Live `Window:SetOpacity(alpha)`
68. [x] Preset `Light` (mode terang)
69. [x] Preset `Ocean`, `Sunset`, `Emerald`, `Rose`
70. [ ] Theme Editor UI bawaan (simpan tema ke JSON)
71. [ ] Gradient accent (`UIGradient`) opsional di header
72. [ ] Blur backdrop opsional (`Lighting.BlurEffect`)
73. [x] Ukuran font global (`Small`, `Normal`, `Large`)
74. [ ] Border radius global preset (`Sharp`, `Rounded`, `Pill`)
75. [ ] High-contrast accessibility mode

## 6. Config, Flags & Persistensi (15)
76. [x] Centralized `Window.Flags` registry
77. [x] `SaveConfig(name)` via JSON
78. [x] `LoadConfig(name)` + auto update UI
79. [x] `DeleteConfig(name)` & `ListConfigs()`
80. [x] `ExportConfigJSON()` string export
81. [x] `ImportConfigJSON(jsonStr)` string import
82. [x] `ResetFlags()`
83. [x] Serializer `Color3` & `Enum.KeyCode`
84. [ ] Auto-save config tiap perubahan (debounce)
85. [ ] Auto-load config `"autoload"` saat start
86. [ ] Config per `game.PlaceId` otomatis
87. [ ] Versioned config migration (`_schemaVersion`)
88. [ ] Diff preview sebelum overwrite config
89. [ ] Backup config otomatis `.bak`
90. [ ] Import/export Base64 share code

## 7. Mobile & Touch UX (15)
91. [x] Floating draggable toggle button
92. [x] Top horizontal scrolling tabs
93. [x] Touch drag pada Slider & Color Picker
94. [x] Larger tap targets (`ElementHeight = 42`)
95. [ ] Lock posisi floating button agar tidak tergeser
96. [ ] Double-tap floating button untuk minimize cepat
97. [ ] Snap floating button ke tepi layar otomatis
98. [ ] Gesture swipe kanan/kiri untuk pindah Tab
99. [ ] Safe-area padding untuk notch layar HP
100. [ ] Toggle ukuran tombol floating (`S/M/L`)
101. [ ] Mode landscape & portrait otomatis
102. [ ] Haptic/visual ripple feedback saat tap
103. [ ] Hide floating button saat mengetik di TextBox
104. [ ] On-screen mini keypad untuk slider presisi
105. [ ] Long-press elemen untuk reset ke default

## 8. Interaksi & Keyboard (15)
106. [x] Toggle visibility keybind (`RightControl`)
107. [x] `Window:SetKey(newKeyCode)`
108. [x] Reset keybind ke `None` (`Backspace`/`Esc`)
109. [ ] Keyboard navigation (`Tab` / `Arrow` / `Enter`)
110. [ ] Command Palette (`Ctrl+K`) untuk cari semua fitur
111. [ ] Global search lintas semua Tab
112. [ ] Deteksi konflik keybind ganda
113. [ ] Mode Keybind: `Toggle`, `Hold`, `Always`
114. [ ] Hotkey untuk langsung buka Tab tertentu (`Alt+1..9`)
115. [ ] Quick-hide / panic keybind
116. [ ] Tooltip hover dengan delay 400ms
117. [ ] Context menu klik kanan (Copy flag, Reset default)
118. [ ] Undo/Redo stack untuk perubahan slider/toggle
119. [ ] Scroll wheel zoom halus pada `UIScale`
120. [ ] Shift+Drag slider untuk mode presisi halus

## 9. Search & Filter (15)
121. [x] Search bar bawaan di Dropdown
122. [x] Search bar bawaan di Multi-Dropdown
123. [x] `AddSearchBar` untuk filter elemen dalam Tab
124. [ ] Case-insensitive + fuzzy match di search
125. [ ] Highlight teks kata kunci yang cocok
126. [ ] Tombol `X` clear cepat di setiap search box
127. [ ] Empty-state label ("Tidak ada hasil")
128. [ ] Filter hanya fitur yang sedang aktif (`On`)
129. [ ] Pin / Favorite fitur ke Tab khusus "Favorites"
130. [ ] Tag kategori per elemen (`Combat`, `Visual`, `Misc`)
131. [ ] Riwayat pencarian terakhir
132. [ ] Debounce input search untuk list besar
133. [ ] Regex filter opsional untuk mode dev
134. [ ] Multi-Dropdown: tombol `Select All` / `Clear All`
135. [ ] Sortir opsi dropdown (A–Z, Z–A, default)

## 10. Watermark & Telemetry Lokal (15)
136. [x] Watermark top-left dengan FPS, Ping, Jam
137. [x] `Window:SetWatermark(bool, customText?)`
138. [x] `Window:GetStats()` (tabs, flags, connections, style)
139. [ ] Drag posisi watermark + snap ke 4 sudut
140. [ ] Opsi tampilkan nama game / `PlaceId`
141. [ ] Opsi tampilkan memori Lua (`gcinfo()`)
142. [ ] Opsi tampilkan jumlah player di server
143. [ ] Keybind List HUD (menampilkan keybind yang aktif)
144. [ ] Mini compact mode (strip 1 baris di atas layar)
145. [ ] Target indicator card opsional
146. [ ] Uptime session timer (`00:12:34`)
147. [ ] Indikator warna ping (hijau / kuning / merah)
148. [ ] Custom formatter function untuk watermark
149. [ ] Sembunyikan watermark saat screenshot mode
150. [ ] Refresh rate watermark yang bisa diatur

## 11. Animasi & Polish (15)
151. [x] Smooth tween pada toggle, button, tab, toast
152. [ ] Animasi fade/scale saat UI dibuka & ditutup
153. [ ] Ripple effect melingkar saat klik button
154. [ ] Spring/bounce easing preset opsional
155. [ ] Toggle "Reduced Motion" (matikan animasi untuk HP kentang)
156. [ ] Smooth scrolling inertia custom
157. [ ] Glow border pulse tipis di preset `Cyber`
158. [ ] Indikator aktif vertikal yang geser antar Tab
159. [ ] Skeleton loading shimmer untuk data async
160. [ ] Micro-shake feedback saat input tidak valid
161. [ ] Smooth height tween non-jitter di dalam Card
162. [ ] Fade transparan tipis saat window tidak fokus
163. [ ] Transisi silang (crossfade) saat pindah halaman Tab
164. [ ] Animated spinner di `Window:Lock`
165. [ ] Custom tween speed global (`Fast` / `Normal` / `Off`)

## 12. Stabilitas & Keamanan Runtime (15)
166. [x] Safe callback wrapper (`pcall` + `warn`)
167. [x] Tracking seluruh koneksi event untuk `Destroy()`
168. [x] Safe `getGuiParent()` fallback (`gethui` -> `CoreGui` -> `PlayerGui`)
169. [x] Auto-cleanup instance GUI lama saat reload
170. [ ] Rate-limiter / cooldown pada tombol anti spam-click
171. [ ] Debounce callback slider untuk operasi berat
172. [ ] Error banner opsional di UI saat callback gagal
173. [ ] Guard nil-safe di semua method publik
174. [ ] Strict type check helper dengan pesan error jelas
175. [ ] Graceful fallback bila `HttpService` / FS diblokir
176. [ ] Single-instance lock (`getgenv().MenuLibInstance`)
177. [x] Event hook `OnDestroy` / `OnFlagChanged`
178. [ ] Safe clamp untuk semua input numerik (`NaN` / `inf`)
179. [ ] Timeout wrapper untuk callback async panjang
180. [ ] Zero-warning strict Luau mode (`--!strict` ready)

## 13. Performa & Optimasi (15)
181. [x] `AutomaticCanvasSize` ringan tanpa polling per frame
182. [x] Update watermark dibatasi per 0.5 detik
183. [ ] Virtualized scrolling untuk dropdown 500+ item
184. [ ] Lazy-build halaman Tab (dibuat saat pertama dibuka)
185. [ ] Object pooling untuk toast notification
186. [ ] Cache `Color3` & `UDim2` yang sering dipakai
187. [ ] Batch theme refresh untuk ratusan elemen
188. [ ] Throttle resize event saat drag handle
189. [ ] Destroy otomatis UI anak saat tab dihapus
190. [ ] Minimalisasi nested `UIStroke` / `ClipsDescendants`
191. [ ] Benchmark helper (ukur waktu render window)
192. [ ] Nonaktifkan efek blur saat FPS < 30
193. [ ] Reuse instance tombol di dropdown `Refresh()`
194. [ ] Opsi matikan `RenderStepped` watermark saat idle
195. [ ] Memory footprint audit helper

## 14. Developer Experience & Dokumentasi (15)
196. [x] Single-file `MenuLib.lua` siap `loadstring`
197. [x] `example.lua` lengkap
198. [x] `README.md` dengan tabel API & panduan `git push`
199. [x] `Window:GetVersion()`
200. [x] `Window:SetTitle(title, subtitle?)`
201. [ ] `Tab:AddPreset(name)` template cepat (Movement, Visual, Config)
202. [ ] Plugin / Extension hook (`MenuLib:RegisterElement`)
203. [ ] Localization table (`id` / `en`) untuk teks bawaan UI
204. [ ] Luau type definitions (`.d.luau` / exported types)
205. [ ] Unit test harness ringan untuk serializer config
206. [ ] Theme generator web mini (copy-paste Color3)
207. [ ] Changelog otomatis (`CHANGELOG.md`)
208. [ ] GitHub Actions untuk syntax check Luau (`selene` / `stylua`)
209. [ ] Semantic Versioning & tag rilis GitHub
210. [ ] Starter template repo terpisah untuk pengguna baru

## Status Sinkronisasi (v3.6.4)
- [x] `Active = true` di container utama & `ModalCursorUnlock` (PC cursor unlock)
- [x] Guard `UserInputService:GetFocusedTextBox()` pada hotkey toggle & `Ctrl+K`
- [x] `DeviceSafeInsets` & `IgnoreGuiInset = false` untuk safe area HP
- [x] 6 Layout Live (`SidebarLeft`, `SidebarRight`, `TopTabs`, `BottomDock`, `TabDropdown`, `QuickGrid`)
- [x] Sidebar ringkas HP (`SetSidebarCollapsed`) & Split View 2 kolom live (`SetColumns`)
- [x] Fix `BottomDock` (`HorizontalAlignment.Left`) & reservasi `TitleLabel` saat `HeaderTabDD` aktif
- [x] Ikon tab opsional (`ImageLabel` / `rbxassetid://`) & `AttachTooltip` (hover PC / tahan HP)
- [x] Helper `bindHover`, `isAlive` (`IsDescendantOf`), `syncCanvas` (`AbsoluteContentSize`), & `ContextActionService` (`BindAction`)
- [x] Auto-kontras teks (`getReadableTextColor`), `SetDropShadow`, `SetGlassBlur`, `SetWallpaper`, `SetUISound`, `SetFontPreset`, `SetLayerOpacity`
- [x] `MenuLib:RegisterStyle`, `ExportThemeJSON`, `ImportThemeJSON`
- [x] Save/Config lengkap: `_MenuLib_Version = "3.6.4"`, `PerGame`, `AutoLoad`, `SetAutoSave`, backup `.bak`, `Undo`, & `AddConfigTab`
- [x] Validator otomatis `validate_menulib.py` & skrip uji in-game `test_menulib.lua`
