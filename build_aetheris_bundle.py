#!/usr/bin/env python3
"""
Build Aetheris True Single-File Bundle
Replicates Novoline's EXACT architecture:
- Global scope: forward declare helpers & modules -> module definitions -> lookup tables -> helper implementations -> entry point IIFE
- Entry point IIFE at end: creates local _aeL, injects helpers, initializes modules
Output: public/Aetheris.lua
"""

import os
import re
from pathlib import Path

SRC_DIR = Path("src")
OUTPUT_PATH = Path("public/Aetheris.lua")

def read_module(path):
    full_path = SRC_DIR / f"{path}.luau"
    if full_path.exists():
        return full_path.read_text(encoding="utf-8")
    return None

def m2f(p):
    return "_aeL_module_" + p.replace("/", "_").replace(".", "_").replace("-", "_")

# Read all modules
print("Reading modules from src/...")
modules = {}
for luau_file in SRC_DIR.rglob("*.luau"):
    rel_path = luau_file.relative_to(SRC_DIR).with_suffix("")
    path_str = str(rel_path).replace("\\", "/")
    content = luau_file.read_text(encoding="utf-8")
    modules[path_str] = content
    print(f"  {path_str}")

print(f"Found {len(modules)} modules")

# Categorize modules
feature_modules = [p for p in modules if p.startswith("features/")]
command_modules = [p for p in modules if p.startswith("commands/")]
ui_modules = [p for p in modules if p.startswith("ui/") and not p.startswith("ui/islandKinds/")]
island_kind_modules = [p for p in modules if p.startswith("ui/islandKinds/")]
tab_modules = [p for p in modules if p.startswith("tabs/")]
deck_modules = [p for p in modules if p.startswith("decks/")]
panel_modules = [p for p in modules if p.startswith("panels/")]
core_modules = [p for p in modules if p.startswith("core/")]

print(f"  features: {len(feature_modules)}")
print(f"  commands: {len(command_modules)}")
print(f"  ui: {len(ui_modules)}")
print(f"  islandKinds: {len(island_kind_modules)}")
print(f"  tabs: {len(tab_modules)}")
print(f"  decks: {len(deck_modules)}")
print(f"  panels: {len(panel_modules)}")
print(f"  core: {len(core_modules)}")

# ============================================================
# GLOBAL REPLACEMENTS - apply to ALL module content
# ============================================================
global_replacements = [
    ("_nvL", "_aeL"),
    ("NV_ASSETS", "AE_ASSETS"),
    ("Novoline", "Aetheris"),
    ("_nv_session", "_ae_session"),
    ("_nv_safeWrite", "_ae_safeWrite"),
    ("_nv_rawWrite", "_ae_rawWrite"),
    ("_nv_haptic", "_ae_haptic"),
    ("_nv_setIcon", "_ae_setIcon"),
    ("_G._nv_", "_G._ae_"),
    ("_nv_version", "_ae_version"),
    ("_nv_profileStore", "_ae_profileStore"),
    ("_nv_prof", "_ae_prof"),
    ("_nv_popC", "_ae_popC"),
    ("_nv_islandAlert", "_ae_islandAlert"),
    ("_nv_islandAlerts", "_ae_islandAlerts"),
    ("_nv_charSet", "_ae_charSet"),
    ("_nv_charStop", "_ae_charStop"),
    ("_nv_charUserId", "_ae_charUserId"),
    ("_nv_themeColor", "_ae_themeColor"),
    ("_nv_themeActive", "_ae_themeActive"),
    ("_nv_tone", "_ae_tone"),
    ("_nv_glowT", "_ae_glowT"),
    ("_nv_lazyFluent", "_ae_lazyFluent"),
    ("_nv_cmdIcon", "_ae_cmdIcon"),
    ("_nv_runWithPanelHint", "_ae_runWithPanelHint"),
    ("_nv_autoOpenPanels", "_ae_autoOpenPanels"),
    ("_nv_ensureEffectPanel", "_ae_ensureEffectPanel"),
    ("_nv_bindsEnabled", "_ae_bindsEnabled"),
    ("_nv_binds", "_ae_binds"),
    ("_nv_autoexec", "_ae_autoexec"),
    ("_nv_selfThumbs", "_ae_selfThumbs"),
    ("_nv_thumbFor", "_ae_thumbFor"),
    ("_nv_setThumb", "_ae_setThumb"),
    ("_nv_refreshSelfThumbs", "_ae_refreshSelfThumbs"),
    ("_nv_stageGui", "_ae_stageGui"),
    ("_nv_profileRuntime", "_ae_profileRuntime"),
    ("_nv_openPlayer", "_ae_openPlayer"),
    ("_nv_execCmd", "_ae_execCmd"),
    ("_nvFireBoundCmd", "_aeFireBoundCmd"),
    ("_nv_keybindListening", "_ae_keybindListening"),
    ("_nv_notifEnabled", "_ae_notifEnabled"),
    ("_nv_notify", "_ae_notify"),
    ("_nv_assist", "_ae_assist"),
    # Novoline URL replacements
    ("novoline.pro/applemusic", "raw.githubusercontent.com/GrowAGarden2/Aetheris/main/assets/applemusic"),
    ("novoline.pro/purchase", "raw.githubusercontent.com/GrowAGarden2/Aetheris/main/docs/purchase"),
    ("novoline.pro/api/suggested", "raw.githubusercontent.com/GrowAGarden2/Aetheris/main/api/suggested"),
    ("https://novoline.pro", "https://raw.githubusercontent.com/GrowAGarden2/Aetheris/main"),
    ("gitlab.com/PrismSoftworks/novoline", "github.com/GrowAGarden2/Aetheris"),
    ("PrismSoftworks/novoline", "GrowAGarden2/Aetheris"),
    ("PrismSoftworks", "Aetheris"),
    ("discord.gg/prismsoftworks", "discord.gg/aetheris"),
    ("https://discord.gg/prismsoftworks", "https://discord.gg/aetheris"),
]

# Entry point specific _nv replacements
entry_point_nv_replacements = [
    ("_nv_env", "_ae_env"),
    ("_nv_tags", "_ae_tags"),
    ("_nv_accentColorSequence", "_ae_accentColorSequence"),
    ("_nv_safety", "_ae_safety"),
    ("_nvClear", "_aeClear"),
    ("_nv_createTabFrame", "_ae_createTabFrame"),
    ("_nv_ensureTabBuilt", "_ae_ensureTabBuilt"),
    ("_nv_unloadTab", "_ae_unloadTab"),
    ("_nv_unloadOtherTabs", "_ae_unloadOtherTabs"),
    ("_nvMakeSliderSwitch", "_aeMakeSliderSwitch"),
    ("_nvN", "_aeN"),
    ("_nvAny", "_aeAny"),
    ("_nv_shared", "_ae_shared"),
    ("_nvShow", "_aeShow"),
    ("_nvHide", "_aeHide"),
    ("_nv_assetFile", "_ae_assetFile"),
    ("_nv_rawWrite", "_ae_rawWrite"),
    ("_nv_safeWrite", "_ae_safeWrite"),
    ("_nvShared", "_aeShared"),
    ("_nvHttpGet", "_aeHttpGet"),
    ("_nvColorGradients", "_aeColorGradients"),
    ("_nvThemeName", "_aeThemeName"),
    ("_nvCornerGlows", "_aeCornerGlows"),
    ("_nvPageGlowHosts", "_aePageGlowHosts"),
    ("_nvSeedPalette", "_aeSeedPalette"),
    ("_nvTextLock", "_aeTextLock"),
    ("_nvTextLockState", "_aeTextLockState"),
]

def replace_requires_in_module(content, path):
    """Replace require() calls with inlined function calls."""

    # Core module special cases
    if path == "core/moduleManager":
        content = content.replace('return require(script.Parent.Parent.features[name])',
            'return _aeL_require_feature(name)')
        content = content.replace('return require(script.Parent.Parent.features[c])',
            'return _aeL_require_feature(c)')
    elif path == "tabs/commands":
        content = content.replace('require("../commands/"..a)', f'{m2f("commands/chat")}(a)')
        content = content.replace('require("../commands/finalize")', f'{m2f("commands/finalize")}()')
        content = content.replace('require("../commands/plugins")', f'{m2f("commands/plugins")}()')

    # require on instance (PlayerModule) - replace with LOCAL helper function
    content = content.replace('require(_nvL.lp:WaitForChild("PlayerScripts", 2):WaitForChild("PlayerModule", 2))',
                              '_aeL_requirePlayerModule()')
    content = content.replace('require(_nvL.lp:WaitForChild("PlayerScripts", 2):WaitForChild("PlayerModule"))',
                              '_aeL_requirePlayerModule()')
    content = content.replace('require(_aeL.lp:WaitForChild("PlayerScripts", 2):WaitForChild("PlayerModule", 2))',
                              '_aeL_requirePlayerModule()')
    content = content.replace('require(_aeL.lp:WaitForChild("PlayerScripts", 2):WaitForChild("PlayerModule"))',
                              '_aeL_requirePlayerModule()')

    # pcall(require, _nvL.lp.PlayerScripts:WaitForChild("PlayerModule", 5):WaitForChild("ControlModule", 5))
    content = content.replace('pcall(require, _nvL.lp.PlayerScripts:WaitForChild("PlayerModule", 5):WaitForChild("ControlModule", 5))',
                              'pcall(function() return _aeL_requirePlayerModule():WaitForChild("ControlModule") end)')
    content = content.replace('pcall(require, _aeL.lp.PlayerScripts:WaitForChild("PlayerModule", 5):WaitForChild("ControlModule", 5))',
                              'pcall(function() return _aeL_requirePlayerModule():WaitForChild("ControlModule") end)')

    # Static requires for core modules
    for cm in core_modules:
        name = cm.split("/")[-1]
        func = m2f(cm)
        content = content.replace(f'require("./core/{name}")', f'{func}()')
        content = content.replace(f'require"./core/{name}"', f'{func}()')
        content = content.replace(f'require("./core/{name}")', f'{func}()')

    # Static requires for features
    for fm in feature_modules:
        name = fm.split("/")[-1]
        func = m2f(fm)
        content = content.replace(f'require("./features/{name}")', f'{func}()')
        content = content.replace(f'require"./features/{name}"', f'{func}()')

    # Static requires for UI
    for um in ui_modules:
        name = um.split("/")[-1]
        func = m2f(um)
        content = content.replace(f'require("./ui/{name}")', f'{func}()')
        content = content.replace(f'require"./ui/{name}"', f'{func}()')

    # Static requires for islandKinds
    for ik in island_kind_modules:
        name = ik.split("/")[-1]
        func = m2f(ik)
        content = content.replace(f'require("./ui/islandKinds/{name}")', f'{func}()')
        content = content.replace(f'require"./ui/islandKinds/{name}"', f'{func}()')
        content = content.replace(f'require("./islandKinds/{name}")', f'{func}()')
        content = content.replace(f'require"./islandKinds/{name}"', f'{func}()')

    # Static requires for tabs
    for tm in tab_modules:
        name = tm.split("/")[-1]
        func = m2f(tm)
        content = content.replace(f'require("./tabs/{name}")', f'{func}()')
        content = content.replace(f'require"./tabs/{name}"', f'{func}()')

    # Static requires for decks
    for dm in deck_modules:
        name = dm.split("/")[-1]
        func = m2f(dm)
        content = content.replace(f'require("./decks/{name}")', f'{func}()')
        content = content.replace(f'require"./decks/{name}"', f'{func}()')
        content = content.replace(f'require("../decks/{name}")', f'{func}()')
        content = content.replace(f'require"../decks/{name}"', f'{func}()')

    # Static requires for panels
    for pm in panel_modules:
        name = pm.split("/")[-1]
        func = m2f(pm)
        content = content.replace(f'require("./panels/{name}")', f'{func}()')
        content = content.replace(f'require"./panels/{name}"', f'{func}()')
        content = content.replace(f'require("../panels/{name}")', f'{func}()')
        content = content.replace(f'require"../panels/{name}"', f'{func}()')

    # Static requires for commands
    for cm in command_modules:
        name = cm.split("/")[-1]
        func = m2f(cm)
        content = content.replace(f'require("./commands/{name}")', f'{func}()')
        content = content.replace(f'require"./commands/{name}"', f'{func}()')
        content = content.replace(f'require("../commands/{name}")', f'{func}()')
        content = content.replace(f'require"../commands/{name}"', f'{func}()')

    # Module-specific static requires
    if path == "ui/assistant":
        content = content.replace('require("./sourceMap")', f'{m2f("ui/sourceMap")}()')
    if path == "ui/dynamicIsland":
        content = content.replace('require("./islandCards")', f'{m2f("ui/islandCards")}()')
        content = content.replace('require("./islandBar")', f'{m2f("ui/islandKinds/alert")}()')
        content = content.replace('require("./islandRow")', f'{m2f("ui/islandRow")}()')
        for ik in island_kind_modules:
            name = ik.split("/")[-1]
            func = m2f(ik)
            content = content.replace(f'require("./islandKinds/{name}")', f'{func}()')
    if path == "features/reanimation":
        content = content.replace('require("./reanimTricks")', f'{m2f("features/reanimTricks")}()')
        content = content.replace('require("./reanimPair")', f'{m2f("features/reanimPair")}()')
        content = content.replace('require("./reanimMimic")', f'{m2f("features/reanimMimic")}()')
        content = content.replace('require("./reanimBlend")', f'{m2f("features/reanimBlend")}()')
    if path == "features/animationSuite":
        content = content.replace('require("./keyframeRecorder")', f'{m2f("features/keyframeRecorder")}()')
    if path == "features/reanimMimic":
        content = content.replace('require("./keyframeRecorder")', f'{m2f("features/keyframeRecorder")}()')
    if path == "features/reanimPair":
        content = content.replace('require("./keyframeRecorder")', f'{m2f("features/keyframeRecorder")}()')
    if path == "panels/reanim":
        content = content.replace('require("../features/keyframeRecorder")', f'{m2f("features/keyframeRecorder")}()')
    if path == "panels/animBundle":
        content = content.replace("require('../features/keyframeRecorder')", f'{m2f("features/keyframeRecorder")}()')
    if path == "panels/reanimLayout":
        content = content.replace("require('../features/keyframeRecorder')", f'{m2f("features/keyframeRecorder")}()')
    if path == "tabs/commands":
        content = content.replace('require("../ui/listPanel")', f'{m2f("ui/listPanel")}()')
    if path == "commands/utility":
        content = content.replace('require("../core/calc")', f'{m2f("core/calc")}()')
        content = content.replace('require("../core/suggestRank")', f'{m2f("core/suggestRank")}()')
    if path == "ui/menu":
        content = content.replace('require("./deckShell")', f'{m2f("ui/deckShell")}()')
        content = content.replace('require("./assistant")', f'{m2f("ui/assistant")}()')
        content = content.replace('require("./themeScene")', f'{m2f("ui/themeScene")}()')
        content = content.replace('require("./widgets")', f'{m2f("ui/widgets")}()')
        content = content.replace('require("../decks/home")', f'{m2f("decks/home")}()')
        content = content.replace('require("../decks/commands")', f'{m2f("decks/commands")}()')
    if path == "ui/suggested":
        content = content.replace('require("../core/suggestRank")', f'{m2f("core/suggestRank")}()')

    # Dynamic feature/command requires
    content = content.replace('require("./features/"..k)', '_aeL_require_feature(k)')
    content = content.replace('require("./features/" .. k)', '_aeL_require_feature(k)')
    content = content.replace('require("./commands/"..n)', '_aeL_require_command(n)')
    content = content.replace('require("./commands/" .. n)', '_aeL_require_command(n)')

    # require(pm) where pm is a PlayerModule instance (dynamic)
    content = content.replace('require(pm)', '_aeL_requirePlayerModule()')
    content = content.replace('pm and require(pm)', 'pm and _aeL_requirePlayerModule()')

    # require(mod) where mod is a ModuleScript instance (dynamic) - use dedicated ModuleScript helper (LOCAL)
    content = content.replace('require(mod)', '_aeL_requireModuleScript(mod)')

    # Commented dynamic requires
    content = content.replace('-- require(pm) - dynamic PlayerModule require', '_aeL_requirePlayerModule()')
    content = content.replace('-- require(mod) - dynamic module require', '_aeL_requireModuleScript(mod)')

    return content

# ============================================================
# BUILD THE BUNDLE - NOVELINE ARCHITECTURE
# ============================================================

bundle = '''--[[
    Aetheris - True Single File Bundle (no require)
    All modules inlined as local functions
    Preserves Aetheris's exact initialization flow
    Prefix: ;
]]

'''

# 1. FORWARD DECLARE HELPER FUNCTIONS AND REGISTRY TABLES (global scope)
# Use registry TABLES instead of individual locals to avoid 200-local limit
print("Forward declaring registry tables and helpers...")
all_module_paths = sorted([p for p in modules.keys() if p != "init"])

# Forward declare registry tables (7 tables instead of 189 locals)
bundle += "-- Forward declarations for registry tables\n"
bundle += "local _aeL_feature_modules\n"
bundle += "local _aeL_command_modules\n"
bundle += "local _aeL_ui_modules\n"
bundle += "local _aeL_islandKind_modules\n"
bundle += "local _aeL_tab_modules\n"
bundle += "local _aeL_deck_modules\n"
bundle += "local _aeL_panel_modules\n"
bundle += "local _aeL_core_modules\n"
bundle += "\n"

# Forward declare helper functions (10 helpers)
bundle += "-- Forward declarations for helper functions (must be before module definitions)\n"
bundle += "local _aeL_require_feature\n"
bundle += "local _aeL_require_command\n"
bundle += "local _aeL_require_ui\n"
bundle += "local _aeL_require_islandKind\n"
bundle += "local _aeL_require_tab\n"
bundle += "local _aeL_require_deck\n"
bundle += "local _aeL_require_panel\n"
bundle += "local _aeL_require_core\n"
bundle += "local _aeL_requirePlayerModule\n"
bundle += "local _aeL_requireModuleScript\n"
bundle += "\n"

# Initialize registry tables as empty tables (before module definitions so helpers can reference them)
bundle += "-- Initialize registry tables as empty tables\n"
bundle += "_aeL_feature_modules = {}\n"
bundle += "_aeL_command_modules = {}\n"
bundle += "_aeL_ui_modules = {}\n"
bundle += "_aeL_islandKind_modules = {}\n"
bundle += "_aeL_tab_modules = {}\n"
bundle += "_aeL_deck_modules = {}\n"
bundle += "_aeL_panel_modules = {}\n"
bundle += "_aeL_core_modules = {}\n"
bundle += "\n"

# Module factories will be assigned to registry tables later - no individual forward declarations needed
# This avoids the 200 local limit (189 modules + 10 helpers + 7 tables = 206, but tables hold the factories)

# 2. ALL MODULES AS LOCAL FUNCTIONS (global scope) - DEFINED BEFORE LOOKUP TABLES
# Assign directly to registry tables to avoid 200 local limit
print("Inlining all modules (definitions)...")

for path in all_module_paths:
    content = modules[path]
    func_name = m2f(path)

    # Apply require replacements within the module
    content = replace_requires_in_module(content, path)

    # Apply global variable replacements
    for old, new in global_replacements:
        content = content.replace(old, new)

    # Apply _nv_ -> _ae_ replacements to module
    content = content.replace("_nvL", "_aeL")
    content = content.replace("_G._nv_", "_G._ae_")
    content = content.replace("Novoline", "Aetheris")
    content = content.replace("NV_ASSETS", "AE_ASSETS")

    # Apply entry point nv replacements to modules too
    for old, new in entry_point_nv_replacements:
        content = content.replace(old, new)

    # Additional specific _nv globals in modules
    content = content.replace("_nvQuietNotify", "_aeQuietNotify")
    content = content.replace("_G._nvQuietNotify", "_G._aeQuietNotify")
    content = content.replace("_nv_execCmd", "_ae_execCmd")
    content = content.replace("_G._nv_execCmd", "_G._ae_execCmd")

    # Determine which registry table this module belongs to
    if path.startswith("features/"):
        registry = "_aeL_feature_modules"
        key = path.split("/")[-1]
    elif path.startswith("commands/"):
        registry = "_aeL_command_modules"
        key = path.split("/")[-1]
    elif path.startswith("ui/islandKinds/"):
        registry = "_aeL_islandKind_modules"
        key = path.split("/")[-1]
    elif path.startswith("ui/"):
        registry = "_aeL_ui_modules"
        key = path.split("/")[-1]
    elif path.startswith("tabs/"):
        registry = "_aeL_tab_modules"
        key = path.split("/")[-1]
    elif path.startswith("decks/"):
        registry = "_aeL_deck_modules"
        key = path.split("/")[-1]
    elif path.startswith("panels/"):
        registry = "_aeL_panel_modules"
        key = path.split("/")[-1]
    elif path.startswith("core/"):
        registry = "_aeL_core_modules"
        key = path.split("/")[-1]
    else:
        registry = "_aeL_core_modules"
        key = path.split("/")[-1]

    # Add module function - assigned to registry table
    bundle += f"-- Module: {path}\n"
    bundle += f"local {func_name} = function()\n"
    bundle += content
    bundle += f"\nend\n"
    bundle += f"{registry}[\"{key}\"] = {func_name}\n\n"

# 3. HELPER FUNCTION IMPLEMENTATIONS (assigned to forward-declared locals)
print("Building helper function implementations...")

# Feature require helper
bundle += "-- Helper: feature module require\n"
bundle += "function _aeL_require_feature(name) local func = _aeL_feature_modules[name] if func then return func() end return nil end\n\n"

# Command require helper
bundle += "-- Helper: command module require\n"
bundle += "function _aeL_require_command(name) local func = _aeL_command_modules[name] if func then return func() end return nil end\n\n"

# UI require helper
bundle += "-- Helper: UI module require\n"
bundle += "function _aeL_require_ui(name) local func = _aeL_ui_modules[name] if func then return func() end return nil end\n\n"

# IslandKind require helper
bundle += "-- Helper: IslandKind module require\n"
bundle += "function _aeL_require_islandKind(name) local func = _aeL_islandKind_modules[name] if func then return func() end return nil end\n\n"

# Tab require helper
bundle += "-- Helper: tab module require\n"
bundle += "function _aeL_require_tab(name) local func = _aeL_tab_modules[name] if func then return func() end return nil end\n\n"

# Deck require helper
bundle += "-- Helper: deck module require\n"
bundle += "function _aeL_require_deck(name) local func = _aeL_deck_modules[name] if func then return func() end return nil end\n\n"

# Panel require helper
bundle += "-- Helper: panel module require\n"
bundle += "function _aeL_require_panel(name) local func = _aeL_panel_modules[name] if func then return func() end return nil end\n\n"

# Core require helper
bundle += "-- Helper: core module require\n"
bundle += "function _aeL_require_core(name) local func = _aeL_core_modules[name] if func then return func() end return nil end\n\n"

# PlayerModule require helper
bundle += "-- Helper: PlayerModule require\n"
bundle += "function _aeL_requirePlayerModule()\n"
bundle += '    local lp = game:GetService("Players").LocalPlayer\n'
bundle += '    if not lp then lp = game:GetService("Players").PlayerAdded:Wait() end\n'
bundle += '    local pm = lp:WaitForChild("PlayerScripts", 2):WaitForChild("PlayerModule")\n'
bundle += "    return require(pm)\n"
bundle += "end\n\n"

# ModuleScript require helper (for Roblox ModuleScript instances like VoiceChatServiceManager)
bundle += "-- Helper: ModuleScript instance require (for Roblox built-in ModuleScripts)\n"
bundle += "function _aeL_requireModuleScript(mod)\n"
bundle += "    if typeof(mod) == \"Instance\" and mod:IsA(\"ModuleScript\") then\n"
bundle += "        return require(mod)\n"
bundle += "    end\n"
bundle += "    return nil\n"
bundle += "end\n\n"

# 5. ENTRY POINT IIFE (at the end, like Aetheris)
print("Building entry point IIFE...")

init_content = modules["init"]

# Replace _nvL with _aeL throughout
init_content = init_content.replace("_nvL", "_aeL")
init_content = init_content.replace("NV_ASSETS", "AE_ASSETS")
init_content = init_content.replace("Novoline", "Aetheris")
init_content = init_content.replace("_nv_session", "_ae_session")
init_content = init_content.replace("_nv_safeWrite", "_ae_safeWrite")
init_content = init_content.replace("_nv_rawWrite", "_ae_rawWrite")
init_content = init_content.replace("_nv_haptic", "_ae_haptic")
init_content = init_content.replace("_nv_setIcon", "_ae_setIcon")

# Replace all _nv_ globals with _ae_ globals in init
init_content = init_content.replace("_G._nv_", "_G._ae_")
init_content = init_content.replace("_nv_version", "_ae_version")
init_content = init_content.replace("_nv_profileStore", "_ae_profileStore")
init_content = init_content.replace("_nv_prof", "_ae_prof")
init_content = init_content.replace("_nv_popC", "_ae_popC")
init_content = init_content.replace("_nv_islandAlert", "_ae_islandAlert")
init_content = init_content.replace("_nv_islandAlerts", "_ae_islandAlerts")
init_content = init_content.replace("_nv_charSet", "_ae_charSet")
init_content = init_content.replace("_nv_charStop", "_ae_charStop")
init_content = init_content.replace("_nv_charUserId", "_ae_charUserId")
init_content = init_content.replace("_nv_themeColor", "_ae_themeColor")
init_content = init_content.replace("_nv_themeActive", "_ae_themeActive")
init_content = init_content.replace("_nv_tone", "_ae_tone")
init_content = init_content.replace("_nv_glowT", "_ae_glowT")
init_content = init_content.replace("_nv_lazyFluent", "_ae_lazyFluent")
init_content = init_content.replace("_nv_cmdIcon", "_ae_cmdIcon")
init_content = init_content.replace("_nv_runWithPanelHint", "_ae_runWithPanelHint")
init_content = init_content.replace("_nv_autoOpenPanels", "_ae_autoOpenPanels")
init_content = init_content.replace("_nv_ensureEffectPanel", "_ae_ensureEffectPanel")
init_content = init_content.replace("_nv_bindsEnabled", "_ae_bindsEnabled")
init_content = init_content.replace("_nv_binds", "_ae_binds")
init_content = init_content.replace("_nv_autoexec", "_ae_autoexec")
init_content = init_content.replace("_nv_selfThumbs", "_ae_selfThumbs")
init_content = init_content.replace("_nv_thumbFor", "_ae_thumbFor")
init_content = init_content.replace("_nv_setThumb", "_ae_setThumb")
init_content = init_content.replace("_nv_refreshSelfThumbs", "_ae_refreshSelfThumbs")
init_content = init_content.replace("_nv_stageGui", "_ae_stageGui")
init_content = init_content.replace("_nv_profileRuntime", "_ae_profileRuntime")
init_content = init_content.replace("_nv_openPlayer", "_ae_openPlayer")
init_content = init_content.replace("_nv_execCmd", "_ae_execCmd")
init_content = init_content.replace("_nvFireBoundCmd", "_aeFireBoundCmd")
init_content = init_content.replace("_nvFireBoundCmd", "_aeFireBoundCmd")
init_content = init_content.replace("_nv_keybindListening", "_ae_keybindListening")
init_content = init_content.replace("_nv_notifEnabled", "_ae_notifEnabled")
init_content = init_content.replace("_nv_setThumb", "_ae_setThumb")
init_content = init_content.replace("_nv_notify", "_ae_notify")
init_content = init_content.replace("_nv_assist", "_ae_assist")

# Replace entry point local _nv_ functions/variables with _ae_
for old, new in entry_point_nv_replacements:
    init_content = init_content.replace(old, new)

# Comprehensive regex: replace all remaining _nvXxx patterns (where X is uppercase or underscore)
def replace_nv_prefix(match):
    full = match.group(0)
    if full.startswith('_nvL') or full.startswith('_nv_'):
        return full
    return '_ae' + full[3:]

# Apply to _G._nvXxx patterns
init_content = re.sub(r'_G\._nv([A-Z_]\w*)', r'_G._ae\1', init_content)
# Apply to local _nvXxx patterns
init_content = re.sub(r'\blocal\s+_nv([A-Z_]\w*)', r'local _ae\1', init_content)
# Apply to function _nvXxx patterns
init_content = re.sub(r'\bfunction\s+_nv([A-Z_]\w*)', r'function _ae\1', init_content)
# Apply to standalone _nvXxx references (but not _nvL or _nv_)
init_content = re.sub(r'(?<!_)(?<!nvL)(?<!nv_)_nv([A-Z_]\w*)', r'_ae\1', init_content)

# Additional specific _nv globals that may not match the pattern
init_content = init_content.replace('_nvQuietNotify', '_aeQuietNotify')
init_content = init_content.replace('_G._nvQuietNotify', '_G._aeQuietNotify')

# Replace core module requires - use registry helper
for cm in core_modules:
    name = cm.split("/")[-1]
    init_content = init_content.replace(f'require("./core/{name}")', f'_aeL_require_core("{name}")')
    init_content = init_content.replace(f'require"./core/{name}"', f'_aeL_require_core("{name}")')

# Replace UI requires - use registry helper
for um in ui_modules:
    name = um.split("/")[-1]
    init_content = init_content.replace(f'require("./ui/{name}")', f'_aeL_require_ui("{name}")')
    init_content = init_content.replace(f'require"./ui/{name}"', f'_aeL_require_ui("{name}")')

# Replace tab requires - use registry helper
for tm in tab_modules:
    name = tm.split("/")[-1]
    init_content = init_content.replace(f'require("./tabs/{name}")', f'_aeL_require_tab("{name}")')
    init_content = init_content.replace(f'require"./tabs/{name}"', f'_aeL_require_tab("{name}")')

# Replace deck requires - use registry helper
for dm in deck_modules:
    name = dm.split("/")[-1]
    init_content = init_content.replace(f'require("./decks/{name}")', f'_aeL_require_deck("{name}")')
    init_content = init_content.replace(f'require"./decks/{name}"', f'_aeL_require_deck("{name}")')

# Replace panel requires - use registry helper
for pm in panel_modules:
    name = pm.split("/")[-1]
    init_content = init_content.replace(f'require("./panels/{name}")', f'_aeL_require_panel("{name}")')
    init_content = init_content.replace(f'require"./panels/{name}"', f'_aeL_require_panel("{name}")')

# Replace feature requires - use registry helper
for fm in feature_modules:
    name = fm.split("/")[-1]
    init_content = init_content.replace(f'require("./features/{name}")', f'_aeL_require_feature("{name}")')
    init_content = init_content.replace(f'require"./features/{name}"', f'_aeL_require_feature("{name}")')

# Replace command requires - use registry helper
for cm in command_modules:
    name = cm.split("/")[-1]
    init_content = init_content.replace(f'require("./commands/{name}")', f'_aeL_require_command("{name}")')
    init_content = init_content.replace(f'require"./commands/{name}"', f'_aeL_require_command("{name}")')

# Replace islandKind requires - use registry helper
for ik in island_kind_modules:
    name = ik.split("/")[-1]
    init_content = init_content.replace(f'require("./ui/islandKinds/{name}")', f'_aeL_require_islandKind("{name}")')
    init_content = init_content.replace(f'require"./ui/islandKinds/{name}"', f'_aeL_require_islandKind("{name}")')
    init_content = init_content.replace(f'require("./islandKinds/{name}")', f'_aeL_require_islandKind("{name}")')
    init_content = init_content.replace(f'require"./islandKinds/{name}"', f'_aeL_require_islandKind("{name}")')

# Replace dynamic feature/command requires in init
init_content = init_content.replace('require("./features/"..k)', '_aeL_require_feature(k)')
init_content = init_content.replace('require("./features/" .. k)', '_aeL_require_feature(k)')
init_content = init_content.replace('require("./commands/"..n)', '_aeL_require_command(n)')
init_content = init_content.replace('require("./commands/" .. n)', '_aeL_require_command(n)')

# Replace PlayerModule requires in init - use LOCAL helper
init_content = init_content.replace('require(_aeL.lp:WaitForChild("PlayerScripts", 2):WaitForChild("PlayerModule", 2))',
                              '_aeL_requirePlayerModule()')
init_content = init_content.replace('require(_aeL.lp:WaitForChild("PlayerScripts", 2):WaitForChild("PlayerModule"))',
                              '_aeL_requirePlayerModule()')
init_content = init_content.replace('pcall(require, _aeL.lp.PlayerScripts:WaitForChild("PlayerModule", 5):WaitForChild("ControlModule", 5))',
                              'pcall(function() return _aeL_requirePlayerModule():WaitForChild("ControlModule") end)')

# Apply global URL replacements to init content too
for old, new in global_replacements:
    init_content = init_content.replace(old, new)

# Add entry point IIFE to bundle
bundle += "-- Entry point (Aetheris's init with all helpers available via upvalue)\n"
bundle += "(function(...)\n"
bundle += init_content
bundle += "\nend)(...)\n"

# Write output
OUTPUT_PATH.parent.mkdir(parents=True, exist_ok=True)
OUTPUT_PATH.write_text(bundle, encoding="utf-8", newline="\n")

print(f"Bundle created: {OUTPUT_PATH} ({OUTPUT_PATH.stat().st_size} bytes)")

# Verify: check for remaining require() calls (excluding PlayerModule helper)
import re
remaining_requires = []
for m in re.finditer(r'\brequire\s*\(', bundle):
    # Skip the one in _aeL_requirePlayerModule
    context = bundle[max(0,m.start()-60):m.start()+60]
    if 'require(pm)' not in context:
        remaining_requires.append((m.start(), context.strip()))

if remaining_requires:
    print(f"WARNING: {len(remaining_requires)} require() calls remain:")
    for pos, ctx in remaining_requires:
        print(f"  At pos {pos}: ...{ctx}...")
else:
    print("SUCCESS: Zero require() calls in main code")

# Final verification
checks = [
    ("_aeL_require_feature", "Feature helper declared"),
    ("_aeL_requireModuleScript", "ModuleScript helper declared"),
    ("_activeSession", "Session guard fixed"),
    ("PlayerAdded", "PlayerAdded used"),
    ("LocalPlayerAdded", "LocalPlayerAdded (should be absent)"),
    ("novoline.pro", "novoline.pro (should be absent)"),
    ("_NVL_X", "_NVL_X marker (should be absent)"),
    ("_AE_LOCK", "_AE_LOCK marker (should be present)"),
    ("_ae_session = \"starting\"", "Session starting"),
    ("_ae_session = \"running\"", "Session running"),
    ("_ae_session = \"failed\"", "Session failed"),
    ("PrismSoftworks", "PrismSoftworks (should be absent)"),
]

print("\nVerification:")
for pattern, desc in checks:
    found = pattern in bundle
    status = "FOUND" if found else "NOT FOUND"
    print(f"  {status}: {desc}")

# Save to public/Aetheris.lua
print(f"\nDone! Bundle saved to {OUTPUT_PATH}")