#!/usr/bin/env python3
"""Automated static & regression validator for MenuLib (Lua / Luau)."""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
MENU = ROOT / "MenuLib.lua"
EXAMPLE = ROOT / "example.lua"
TEST = ROOT / "test_menulib.lua"


def lex_lua(text: str):
    i, n = 0, len(text)
    line = 1
    opens = {"(": ")", "{": "}", "[": "]"}
    closes = {")": "(", "}": "{", "]": "["}
    dstack = []
    words = []
    while i < n:
        c = text[i]
        if c == "\n":
            line += 1
            i += 1
            continue
        if c == "-" and i + 1 < n and text[i + 1] == "-":
            if i + 3 < n and text[i + 2] == "[":
                m = re.match(r"\[(=*)\[", text[i + 2:])
                if m:
                    ep = "]" + m.group(1) + "]"
                    idx = text.find(ep, i + 2 + len(m.group(0)))
                    if idx == -1:
                        return False, f"Unclosed long comment at line {line}", []
                    line += text[i:idx + len(ep)].count("\n")
                    i = idx + len(ep)
                    continue
            idx = text.find("\n", i)
            i = n if idx == -1 else idx
            continue
        if c == "[":
            m = re.match(r"\[(=*)\[", text[i:])
            if m:
                ep = "]" + m.group(1) + "]"
                idx = text.find(ep, i + len(m.group(0)))
                if idx == -1:
                    return False, f"Unclosed long string at line {line}", []
                line += text[i:idx + len(ep)].count("\n")
                i = idx + len(ep)
                continue
        if c in ("'", '"'):
            q = c
            i += 1
            while i < n:
                if text[i] == "\\":
                    i += 2
                    continue
                if text[i] == q:
                    i += 1
                    break
                if text[i] == "\n":
                    line += 1
                i += 1
            continue
        if c in opens:
            dstack.append((c, line))
        elif c in closes:
            if not dstack or dstack[-1][0] != closes[c]:
                return False, f"Unmatched delimiter '{c}' at line {line}", []
            dstack.pop()
        if c.isalpha() or c == "_":
            j = i
            while j < n and (text[j].isalnum() or text[j] == "_"):
                j += 1
            prev = text[i - 1] if i > 0 else ""
            if prev not in (".", ":"):
                words.append((text[i:j], line))
            i = j
            continue
        i += 1
    if dstack:
        return False, f"Unclosed delimiter {dstack[-1]}", []
    return True, "delims=OK", words


def check_blocks(path: Path):
    text = path.read_text(encoding="utf-8")
    ok, msg, words = lex_lua(text)
    if not ok:
        return False, msg
    stack = []
    opens = closes = 0
    for w, ln in words:
        if w in ("function", "if", "for", "while", "do", "repeat"):
            if w == "do" and stack and stack[-1][0] in ("for", "while"):
                stack[-1] = ("do", ln)
                continue
            stack.append((w, ln))
            opens += 1
        elif w == "end":
            closes += 1
            if not stack:
                return False, f"Extra end at line {ln}"
            stack.pop()
        elif w == "until":
            closes += 1
            if not stack or stack[-1][0] != "repeat":
                return False, f"Extra until at line {ln}"
            stack.pop()
    if stack:
        return False, f"Unclosed block {stack[-1]} (opens={opens}, closes={closes})"
    return True, f"lines={len(text.splitlines())}, opens={opens}, closes={closes}, {msg}"


def main():
    failures = []
    for p in (MENU, EXAMPLE, TEST):
        ok, info = check_blocks(p)
        print(f"[{'PASS' if ok else 'FAIL'}] {p.name}: {info}")
        if not ok:
            failures.append(f"{p.name}: {info}")

    src = MENU.read_text(encoding="utf-8")
    required_checks = [
        ("v3.7.0 header", "MenuLib v3.7.0"),
        ("No theme.FontRegular typo", "theme.FontRegular" not in src),
        ("getReadableTextColor helper", "local function getReadableTextColor("),
        ("MenuLib:RegisterStyle", "function MenuLib:RegisterStyle("),
        ("FontPresets table", "MenuLib.FontPresets = {"),
        ("SetDropShadow API", "function Window:SetDropShadow("),
        ("SetGlassBlur API", "function Window:SetGlassBlur("),
        ("SetWallpaper API", "function Window:SetWallpaper("),
        ("SetUISound API", "function Window:SetUISound("),
        ("SetFontPreset API", "function Window:SetFontPreset("),
        ("SetLayerOpacity API", "function Window:SetLayerOpacity("),
        ("ExportThemeJSON API", "function Window:ExportThemeJSON("),
        ("ImportThemeJSON API", "function Window:ImportThemeJSON("),
        ("PerGame configFolder", "config.PerGame"),
        ("AutoLoad startup", "config.AutoLoad"),
        ("SetAutoSave API", "function Window:SetAutoSave("),
        ("AddConfigTab API", "function Window:AddConfigTab("),
        ("PagesHolder ClipsDescendants", src.count("ClipsDescendants = true") >= 8),
        ("3-state StrokeRole in applyShapeAndFont", 'sRole == "Accent"' in src and 'sRole ~= "Custom"' in src),
        ("Accent strokes tagged (9)", src.count(', "Accent")') >= 9),
        ("Gradient-safe getReadableTextColor", "bgColor.From:Lerp(bgColor.To, 0.5)" in src),
        ("safeIsFile / safeIsFolder helpers", "local function safeIsFile(" in src and "local function safeIsFolder(" in src),
        ("FloatingBtn uses makeDraggable onTap Window:Toggle()", "makeDraggable(FloatingBtn, FloatingBtn, function()\n            Window:Toggle()" in src),
        ("FloatingBtn ZIndex = 50", "ZIndex = 50," in src),
        ("makeDraggable touchThreshold & Cancel", "touchThreshold" in src and "UserInputState.Cancel" in src),
        ("GetVersion returns 3.7.0", 'return "3.7.0"' in src),
        ("No stale 3.4.0/3.5.0 in MenuLib.lua", "3.4.0" not in src and "v3.5.0" not in src),
        ("QuickGrid mode guard", src.count('if currentLayoutMode ~= "QuickGrid"') >= 2),
        ("tabLabelFor icon padding helper", "local function tabLabelFor(" in src),
        ("Schema version 3.7.0", '_MenuLib_Version = "3.7.0"'),
        ("Backup .bak support", '".bak"'),
        ("GetStats version 3.7.0", 'version = "3.7.0"'),
        ("MenuLibManagedTap anti double-toggle", 'MenuLibManagedTap'),
        ("ConfirmOnClose dialog", 'ConfirmOnClose'),
        ("RequestClose API", 'function Window:RequestClose'),
        ("OnLayoutChanged API", 'function Window:OnLayoutChanged'),
        ("applyLayout helper (no double-fire)", 'local function applyLayout'),
        ("Isolated AutoScale SetScale API", 'function Window:SetScale'),
        ("Tab:SetTitle API", 'function Tab:SetTitle'),
        ("Window:SetTabTitle API", 'function Window:SetTabTitle'),

        ("Active = true", "Active = true"),
        ("ModalCursorUnlock", "ModalCursorUnlock"),
        ("GetFocusedTextBox guard", "UserInputService:GetFocusedTextBox()"),
        ("bindHover helper", "local function bindHover("),
        ("ContextActionService BindAction", "function Window:BindAction("),
        ("ScreenInsets DeviceSafeInsets", "Enum.ScreenInsets.DeviceSafeInsets"),
        ("HeaderTabDD Title reserve", "applyTitleReserve(true)"),
        ("BottomDock left alignment", "tcList.HorizontalAlignment = Enum.HorizontalAlignment.Left"),
        ("SidebarRight layout", 'currentLayoutMode == "SidebarRight"'),
        ("SetSidebarCollapsed", "function Window:SetSidebarCollapsed("),
        ("SetColumns live 1/2", "function Window:SetColumns("),
        ("Tab Icon ImageLabel", 'Name = "TabIcon"'),
        ("AttachTooltip API", "function Window:AttachTooltip("),
        ("Config persists layout/style/cols", "_MenuLib_Layout"),
        ("Undo API", "function Window:Undo("),
        ("Unified tab selection hook", "onTabSelectedHook"),
        ("Tracked dynamic nav cleanup", "clearNavTempConns"),
        ("isAlive IsDescendantOf guard", "inst:IsDescendantOf(ScreenGui)"),
        ("syncCanvas AbsoluteContentSize", "list.AbsoluteContentSize"),
        ("Regression guard: AddCard LayoutOrder=-100", "LayoutOrder = -100"),
        ("Regression guard: FontRole", "FontRole"),
        ("Regression guard: DestroyHooks", "local DestroyHooks = {}"),
        ("Regression guard: shared buildConfigPayload", len(re.findall(r"local data = buildConfigPayload\(\)", src)) == 2),
        ("Regression guard: shared applyConfigPayload", len(re.findall(r"\n\s+applyConfigPayload\(data\)", src)) == 2),
    ]
    for label, cond in required_checks:
        ok = cond if isinstance(cond, bool) else (cond in src)
        print(f"[{'PASS' if ok else 'FAIL'}] {label}")
        if not ok:
            failures.append(label)


    # Forward-reference check: no local function called before its first declaration
    src_lines = src.splitlines()
    local_defs = {}
    for ln_i, ln_txt in enumerate(src_lines, 1):
        m = re.match(r"^\s*local function (\w+)\s*\(", ln_txt)
        if m:
            local_defs.setdefault(m.group(1), []).append(ln_i)
    fwd_issues = []
    for fn_name, dlines in sorted(local_defs.items()):
        first_def = dlines[0]
        pat = re.compile(r"\b" + re.escape(fn_name) + r"\s*\(")
        for ln_i in range(1, first_def):
            ln_txt = src_lines[ln_i - 1]
            if ln_txt.strip().startswith("--"):
                continue
            if pat.search(ln_txt) and f"local function {fn_name}" not in ln_txt:
                fwd_issues.append(f"{fn_name}() at L{ln_i} before def L{first_def}")
    ok_fwd = len(fwd_issues) == 0
    print(f"[{'PASS' if ok_fwd else 'FAIL'}] Zero forward-reference local calls" + ("" if ok_fwd else f" ({fwd_issues})"))
    if not ok_fwd:
        failures.extend(fwd_issues)

    if failures:
        print(f"\nFAILED ({len(failures)} checks): {failures}")
        sys.exit(1)
    print("\nALL VALIDATION CHECKS PASSED!")


if __name__ == "__main__":
    main()
