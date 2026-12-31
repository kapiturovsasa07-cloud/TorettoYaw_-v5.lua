local abs = math.abs
local sin = math.sin
local cos = math.cos
local rad = math.rad
local deg = math.deg
local atan2 = math.atan2
local clamp = math.clamp
local floor = math.floor
local rand = math.random
local VEC_HEAD_UP = Vector3.new(0, 4.5, 0)
local HIST = 16
local MEM_TTL = 64 * 60
local BAD_TTL = 64 * 20
local CUSTOM_SOUNDS = {}
local BUILD_FOR = "tetradka777"
local CLANTAG_TEXT = "opussense"
local CLANTAG_FRAMES = {
    "o",
    "op",
    "opu",
    "opus",
    "opuss",
    "opusse",
    "opussen",
    "opussens",
    "opussense",
    "opussense",
    "opussense",
    "opussense",
    "opussens",
    "opussen",
    "opusse",
    "opuss",
    "opus",
    "opu",
    "op",
    "o",
    "",
}
local JITTER_STAND = { 22, -18, 30, -24, 16, -26, 24, -20, 28, -16, 20, -24 }
local JITTER_MOVE = { 26, -32, 30, -22, 34, -26, 20, -30, 32, -24, 28, -34 }
local JITTER_CROUCH = { 14, -10, 18, -14, 12, -16, 10, -14, 16, -12, 14, -18 }
local JITTER_AIR = { 48, -42, 54, -46, 40, -52, 46, -44, 52, -40, 44, -50 }
local FAKE_PITCH_8 = { -20, 18, -14, 20, -18, 12, -20, 16 }
local ANTIBF_OFFSETS = { 0, 24, -24, 16, -16, 30 }
local STATE_MULT = { Standing = 1.0, Running = 1.15, Crouching = 0.7, InAir = 1.5 }
local PRESET_PROFILE = {
    ["Meta v28"] = { desync=1, flip="jitter" },
    ["Meta v27"] = { desync = 1.00, flip = "rand", width_jitter = true },
    ["Static Meta"] = { desync = 1.00, flip = "hold", force86 = true },
    ["Meta Delay Jitter"] = { desync = 1.00, flip = "jitter" },
    ["Meta Distortion"] = { desync = 1.00, flip = "jitter" },
    ["Meta Warp"] = { desync = 1.00, flip = "fast" },
    ["Meta 3-Way Delay"] = { desync = 0.80, flip = "jitter" },
    ["64Hz Phase"] = { desync = 1.00, flip = "fast" },
    ["Sway Desync"] = { desync = 0.60, flip = "slow" },
    ["Tank 86°"] = { desync = 1.00, flip = "hold" },
    ["Static"] = { desync = 1.00, flip = "hold" },
}
local HITBOX_ALL = { "head", "chest", "pelvis", "arms", "legs" }
local BRUTE_STAND = { -58, 58, -40, 40, -86, 86, 0 }
local BRUTE_MOVE = { -44, 44, -58, 58, -28, 28, 0 }
local BRUTE_CROUCH = { -86, 86, -58, 58, -40, 40, 0 }
local KILL_SAYS = { "1", "cyan none", "ping diff", "cfg issue" }
pcall(function()
    render.clear()
end)
local cfg = {
    aa_enable = true,
    aa_preset = "Meta Delay Jitter",
    aa_pitch = "Down",
    aa_desync = 86,
    aa_opposite_fake = true,
    aa_sync_inv = false,
    aa_crouch_tank = true,
    aa_crouch_roll = 65,
    aa_jitter = 30,
    aa_v27_flip = 8,
    aa_v27_mindesync = 50,
    rage_spread_guard = 75,
    aa_delay = 2,
    aa_delay_rand = true,
    aa_roll = 0,
    aa_fakelag = 9,
    aa_high_ping_opt = true,
    aa_pre_unchoke = true,
    aa_peek_mode = "Shoot First",
    aa_ab_min_dist = 25,
    aa_defensive = true,
    aa_auto_dt = true,
    aa_def_mode = "Air Only",
    aa_def_ticks = 12,
    aa_lc_break = true,
    aa_lc_break_aggr = false,
    aa_antibf = true,
    aa_freestand = true,
    aa_targets = true,
    res_enable = true,
    res_mode = "Meta v26",
    res_dt_hedge = true,
    res_freestand = true,
    res_memory = true,
    res_baim = 3,
    res_low_hp = 0,
    res_safe_air = false,
    res_safepoint = false,
    res_anti_fd = true,
    res_pitch = false,
    rage_enable = true,
    rage_lethal_baim = true,
    rage_zero_spread = true,
    rage_unchoke_shot = true,
    rage_hc_base = 78,
    rage_hc_head = 85,
    rage_hc_air = 70,
    rage_jumpscout = true,
    rage_close = true,
    rage_close_dist = 15,
    rage_ping_comp = true,
    rage_ping_comp_str = 100,
    lc_adapt = true,
    lc_adapt_str = 100,
    rage_hc_jump = 55,
    rage_air_loose = 60,
    rage_base_dmg = 0,
    rage_ov_dmg = 30,
    rage_on_peek = true,
    aa_adaptive_fl = true,
    rage_wb_filter = true,
    rage_hb_gate = true,
    rage_strict_mdmg = false,
    rage_antispray = true,
    rage_multipoint = true,
    rage_strict_hold = 40,
    warn_behind = true,
    warn_behind_dist = 200,
    warn_behind_ang = 100,
    warn_behind_snd = true,
    rage_anti_dt = true,
    rage_ad_hc = 50,
    rage_ad_jump = 12,
    rage_fs_hc = 30,
    rage_fs_dmg = 1,
    res_global_mem = true,
    aa_onshot_flick = true,
    aa_flick_mode = "Pitch Up",
    aa_flick_angle = 120,
    aa_preshot_flick = true,
    show_ind = true,
    show_logs = true,
    clantag_en = true,
    clantag_src = "Custom",
    clantag_custom = "TheKuCJloTa",
    clantag_anim_t = "Static",
    clantag_speed = 0.25,
    hitsound = "skeet",
    killsound = "fatality",
    snd_vol = 1.3,
    killsay = false,
}
local profiles = {ui={}, tracks={}}
function profiles.copy(src)
    local dst = {}
    for key,value in pairs(src) do dst[key]=value end
    return dst
end
cfg.fl_enable=true
cfg.fl_label=true
cfg.fl_pause=4
cfg.fl_cap=5
cfg.performance=true
cfg.lc_debug=true
cfg.tp_guard=true
cfg.tp_pause=true
cfg.lc_motion=true
cfg.angle_hud=true
cfg.esp_enable=false
cfg.esp_name=true
cfg.esp_hp=true
cfg.esp_dist=true
cfg.esp_info=false
cfg.esp_max_dist=500
cfg.show_notify=true
cfg.touch_buttons=true
profiles.touch={}
profiles.history={}
profiles.stats={shots=0,hits=0,kills=0,damage=0,miss={}}
profiles.auto={
    Standing={width=86,delay=2,shift=0},
    Running={width=58,delay=0,shift=-2},
    Crouching={width=86,delay=3,shift=-1},
    InAir={width=70,delay=1,shift=0}
}
profiles.original=profiles.copy(cfg)
profiles.creator=profiles.copy(cfg)
do
    local p=profiles.creator
    p.aa_ab_min_dist=80
    p.aa_def_mode="Peek + Air"
    p.aa_lc_break_aggr=true
    p.aa_peek_mode="Anti-Backtrack"
    p.aa_preset="Meta v27"
    p.aa_preshot_flick=false
    p.aa_sync_inv=true
    p.rage_base_dmg=100
    p.rage_ping_comp_str=178
    p.res_mode="Laser v24"
    p.res_pitch=true
end
local apply_multipoint
local function play_custom_sound(choice, volume)
    if not choice or choice == "Off" then
        return
    end
    local asset = CUSTOM_SOUNDS[choice] or choice
    local vol = volume or 1.0
    if type(sounds) == "table" and type(sounds.play) == "function" then
        local ok = pcall(function()
            sounds.play(asset, vol, 1.0)
        end)
        if ok then
            return
        end
    end
    if type(asset) == "string" and string.sub(asset, 1, 13) == "rbxassetid://" then
        pcall(function()
            local snd = Instance.new("Sound")
            snd.SoundId = asset
            snd.Volume = clamp(vol, 0, 5)
            snd.Parent = game:GetService("SoundService")
            snd:Play()
            task.delay(4, function()
                if snd and snd.Parent then
                    snd:Destroy()
                end
            end)
        end)
    end
end
local function resolve_sound(choice)
    return CUSTOM_SOUNDS[choice] or choice
end
local function apply_game_sounds()
    pcall(function()
        if cfg.hitsound == "Off" then
            sounds.reset_hitsound()
        else
            sounds.override_hitsound(resolve_sound(cfg.hitsound), cfg.snd_vol, 1.0)
        end
        if cfg.killsound == "Off" then
            sounds.reset_killsound()
        else
            sounds.override_killsound(resolve_sound(cfg.killsound), cfg.snd_vol, 1.0)
        end
    end)
end
local function log_msg(r, g, b, text)
    table.insert(profiles.history, 1, text)
    profiles.history[61] = nil
    if not cfg.show_logs then
        return
    end
    if type(client.color_log) == "function" then
        pcall(function()
            client.color_log(r, g, b, "[TORETTO] " .. text)
        end)
    elseif type(client.log) == "function" then
        pcall(function()
            client.log("[TORETTO] " .. text)
        end)
    end
end
local dump_held = false
local function dump_cfg()
    local function out(txt)
        if type(client.color_log) == "function" then
            pcall(client.color_log, 0, 230, 255, txt)
        elseif type(client.log) == "function" then
            pcall(client.log, txt)
        end
    end
    local keys = {}
    for k in pairs(cfg) do
        keys[#keys + 1] = k
    end
    table.sort(keys)
    out("==== CYAN.NONE CFG DUMP START ====")
    for _, k in ipairs(keys) do
        local v = cfg[k]
        local sv
        if type(v) == "string" then
            sv = string.format("%q", v)
        elseif type(v) == "number" and v == math.floor(v) then
            sv = string.format("%d", v)
        else
            sv = tostring(v)
        end
        out(string.format("    %s = %s,", k, sv))
    end
    out("==== CYAN.NONE CFG DUMP END ====")
end
local tab = menu.new_tab("TORETTO YAW", "rbxassetid://10734975692")
local sec_aa = tab:new_section("Anti-Aim v25 (Meta Delay)", "Left")
local sec_bind = tab:new_section("Manuals & Combat Binds", "Left")
local sec_rage = tab:new_section("Zero-Spread Ragebot v25", "Right")
local sec_res = tab:new_section("Meta Resolver v25 & Logs", "Right")
profiles.ui.aa_enable = sec_aa:new_toggle("Enable Custom AA", cfg.aa_enable, function(v)
    cfg.aa_enable = v
    if not v then
        if profiles.resetManual then profiles.resetManual() end
        aa.reset()
    end
end)
profiles.ui.aa_preset = sec_aa:new_combobox(
    "Yaw Preset",
    {
        "Meta v28", "Meta v27",
        "Static Meta",
        "Meta Delay Jitter",
        "Meta Distortion",
        "Meta Warp",
        "Meta 3-Way Delay",
        "64Hz Phase",
        "Sway Desync",
        "Tank 86°",
        "Static",
    },
    cfg.aa_preset,
    function(v)
        cfg.aa_preset = v
    end
)
profiles.ui.aa_pitch = sec_aa:new_combobox("Pitch Mode", { "Down", "Up", "Zero" }, cfg.aa_pitch, function(v)
    cfg.aa_pitch = v
end)
profiles.ui.aa_opposite_fake = sec_aa:new_toggle("Opposite 172° Desync Split", cfg.aa_opposite_fake, function(v)
    cfg.aa_opposite_fake = v
end)
profiles.ui.aa_desync = sec_aa:new_slider("Desync Angle", 0, 86, cfg.aa_desync, 0, "°", function(v)
    cfg.aa_desync = v
end)
profiles.ui.aa_v27_flip = sec_aa:new_slider("Meta v27 Flip Ticks", 2, 24, cfg.aa_v27_flip, 0, "t", function(v)
    cfg.aa_v27_flip = v
end)
profiles.ui.aa_v27_mindesync = sec_aa:new_slider("Meta v27 Min Desync", 20, 86, cfg.aa_v27_mindesync, 0, "°", function(v)
    cfg.aa_v27_mindesync = v
end)
profiles.ui.aa_jitter = sec_aa:new_slider("Jitter Scale", 14, 54, cfg.aa_jitter, 0, "°", function(v)
    cfg.aa_jitter = v
end)
profiles.ui.aa_delay = sec_aa:new_slider("Meta Delay Ticks", 1, 6, cfg.aa_delay, 0, "t", function(v)
    cfg.aa_delay = v
end)
profiles.ui.aa_delay_rand = sec_aa:new_toggle("Randomize Delay", cfg.aa_delay_rand, function(v)
    cfg.aa_delay_rand = v
end)
profiles.ui.aa_high_ping_opt = sec_aa:new_toggle("High-Ping Tune (140ms+)", cfg.aa_high_ping_opt, function(v)
    cfg.aa_high_ping_opt = v
end)
profiles.ui.aa_pre_unchoke = sec_aa:new_toggle("Dual Pre-Unchoke (2v1)", cfg.aa_pre_unchoke, function(v)
    cfg.aa_pre_unchoke = v
end)
profiles.ui.aa_peek_mode = sec_aa:new_combobox("Peek Mode", { "Shoot First", "Anti-Backtrack" }, cfg.aa_peek_mode, function(v)
    cfg.aa_peek_mode = v
end)
profiles.ui.aa_ab_min_dist = sec_aa:new_slider("Anti-Backtrack Min Dist", 5, 80, cfg.aa_ab_min_dist, 0, "st", function(v)
    cfg.aa_ab_min_dist = v
end)
profiles.ui.aa_crouch_tank = sec_aa:new_toggle("Auto Crouch Tank (Roll+Pitch)", cfg.aa_crouch_tank, function(v)
    cfg.aa_crouch_tank = v
end)
profiles.ui.aa_crouch_roll = sec_aa:new_slider("Crouch Tank Roll", 20, 100, cfg.aa_crouch_roll, 0, "%", function(v)
    cfg.aa_crouch_roll = v
end)
profiles.ui.aa_sync_inv = sec_aa:new_toggle("Sync Desync w/ Jitter", cfg.aa_sync_inv, function(v)
    cfg.aa_sync_inv = v
end)
profiles.ui.aa_roll = sec_aa:new_slider("Stand/Move Roll", 0, 100, cfg.aa_roll, 0, "%", function(v)
    cfg.aa_roll = v
end)
profiles.ui.aa_fakelag = sec_aa:new_slider("Fake Lag", 0, 14, cfg.aa_fakelag, 0, "t", function(v)
    cfg.aa_fakelag = v
end)
profiles.ui.aa_adaptive_fl = sec_aa:new_toggle("Adaptive Fake Lag", cfg.aa_adaptive_fl, function(v)
    cfg.aa_adaptive_fl = v
end)
profiles.ui.aa_onshot_flick = sec_aa:new_toggle("On-Shot Flick", cfg.aa_onshot_flick, function(v)
    cfg.aa_onshot_flick = v
end)
profiles.ui.aa_flick_mode = sec_aa:new_combobox("Flick Mode", { "Pitch Up", "Yaw" }, cfg.aa_flick_mode, function(v)
    cfg.aa_flick_mode = v
end)
profiles.ui.aa_flick_angle = sec_aa:new_slider("Flick Angle (Yaw mode)", 60, 180, cfg.aa_flick_angle, 0, "°", function(v)
    cfg.aa_flick_angle = v
end)
profiles.ui.aa_preshot_flick = sec_aa:new_toggle("Flick Right Before Shot", cfg.aa_preshot_flick, function(v)
    cfg.aa_preshot_flick = v
end)
profiles.ui.aa_defensive = sec_aa:new_toggle("Auto Defensive DT", cfg.aa_defensive, function(v)
    cfg.aa_defensive = v
end)
profiles.ui.aa_auto_dt = sec_aa:new_toggle("Auto Enable Double Tap", cfg.aa_auto_dt, function(v)
    cfg.aa_auto_dt = v
end)
profiles.ui.aa_def_mode = sec_aa:new_combobox("Auto Def DT Mode", { "Peek + Air", "Always", "Air Only" }, cfg.aa_def_mode, function(v)
    cfg.aa_def_mode = v
end)
profiles.ui.aa_def_ticks = sec_aa:new_slider("Defensive Shift Ticks", 6, 14, cfg.aa_def_ticks, 0, "t", function(v)
    cfg.aa_def_ticks = v
end)
profiles.ui.aa_lc_break = sec_aa:new_toggle("Max Lagcomp Breaker (TP)", cfg.aa_lc_break, function(v)
    cfg.aa_lc_break = v
end)
profiles.ui.aa_lc_break_aggr = sec_aa:new_toggle("Aggressive LC Break (high ping)", cfg.aa_lc_break_aggr, function(v)
    cfg.aa_lc_break_aggr = v
end)
profiles.ui.aa_antibf = sec_aa:new_toggle("6-Phase Anti-Brute", cfg.aa_antibf, function(v)
    cfg.aa_antibf = v
end)
profiles.ui.aa_freestand = sec_bind:new_toggle("Dual-Trace Freestand", cfg.aa_freestand, function(v)
    cfg.aa_freestand = v
end)
profiles.ui.aa_targets = sec_bind:new_toggle("At Targets + Crossfire", cfg.aa_targets, function(v)
    cfg.aa_targets = v
end)
local ui_bind_invert = sec_bind:new_keybind("Invert Desync", "Toggle", "F")
local ui_bind_left = sec_bind:new_keybind("Manual Left (Tap)", "Hold", "Z")
local ui_bind_right = sec_bind:new_keybind("Manual Right (Tap)", "Hold", "X")
local ui_bind_back = sec_bind:new_keybind("Manual Back (Tap)", "Hold", "C")
local ui_bind_mdmg = sec_bind:new_keybind("Min Dmg Override", "Hold", "V")
local ui_bind_fbaim = sec_bind:new_keybind("Force BAim Hold", "Hold", "LeftAlt")
local ui_bind_fshot = sec_bind:new_keybind("Force Shot (Hold)", "Hold", "B")
local ui_bind_dump = sec_bind:new_keybind("Dump Config (hold)", "Hold", "P")
profiles.ui.rage_enable = sec_rage:new_toggle("Enable Zero-Spread Ragebot", cfg.rage_enable, function(v)
    cfg.rage_enable = v
    if not v then
        pcall(function()
            rage.reset()
        end)
        profiles.resetRageCache()
    end
end)
profiles.ui.rage_zero_spread = sec_rage:new_toggle("Strict Zero-Spread Gate", cfg.rage_zero_spread, function(v)
    cfg.rage_zero_spread = v
end)
profiles.ui.rage_unchoke_shot = sec_rage:new_toggle("Unchoke On Shot (Max Reg)", cfg.rage_unchoke_shot, function(v)
    cfg.rage_unchoke_shot = v
end)
profiles.ui.rage_lethal_baim = sec_rage:new_toggle("Smart Lethal BAim", cfg.rage_lethal_baim, function(v)
    cfg.rage_lethal_baim = v
end)
profiles.ui.rage_base_dmg = sec_rage:new_slider("Min Damage (0=Menu)", 0, 100, cfg.rage_base_dmg, 0, "hp", function(v)
    cfg.rage_base_dmg = v
end)
profiles.ui.rage_ov_dmg = sec_rage:new_slider("Min Dmg Override", 1, 100, cfg.rage_ov_dmg, 0, "hp", function(v)
    cfg.rage_ov_dmg = v
end)
profiles.ui.rage_on_peek = sec_rage:new_toggle("On-Peek Shot", cfg.rage_on_peek, function(v)
    cfg.rage_on_peek = v
end)
profiles.ui.rage_hb_gate = sec_rage:new_toggle("Per-Hitbox Dmg Gate", cfg.rage_hb_gate, function(v)
    cfg.rage_hb_gate = v
end)
profiles.ui.rage_wb_filter = sec_rage:new_toggle("Skip Weak Wallbangs", cfg.rage_wb_filter, function(v)
    cfg.rage_wb_filter = v
end)
profiles.ui.rage_anti_dt = sec_rage:new_toggle("Anti Defensive DT", cfg.rage_anti_dt, function(v)
    cfg.rage_anti_dt = v
end)
profiles.ui.rage_ad_hc = sec_rage:new_slider("Anti DT Hitchance", 20, 80, cfg.rage_ad_hc, 0, "%", function(v)
    cfg.rage_ad_hc = v
end)
profiles.ui.rage_ad_jump = sec_rage:new_slider("Anti DT Jump Size", 6, 40, cfg.rage_ad_jump, 0, "", function(v)
    cfg.rage_ad_jump = v
end)
profiles.ui.rage_fs_hc = sec_rage:new_slider("Force Shot Hitchance", 5, 80, cfg.rage_fs_hc, 0, "%", function(v)
    cfg.rage_fs_hc = v
end)
profiles.ui.rage_fs_dmg = sec_rage:new_slider("Force Shot Min Dmg", 1, 100, cfg.rage_fs_dmg, 0, "hp", function(v)
    cfg.rage_fs_dmg = v
end)
profiles.ui.rage_strict_mdmg = sec_rage:new_toggle("Strict Min Damage", cfg.rage_strict_mdmg, function(v)
    cfg.rage_strict_mdmg = v
end)
profiles.ui.rage_antispray = sec_rage:new_toggle("Anti Weak-Spray", cfg.rage_antispray, function(v)
    cfg.rage_antispray = v
end)
profiles.ui.rage_multipoint = sec_rage:new_toggle("Head Multipoint", cfg.rage_multipoint, function(v)
    cfg.rage_multipoint = v
    if apply_multipoint then
        apply_multipoint()
    end
end)
profiles.ui.rage_strict_hold = sec_rage:new_slider("Strict Hold Time", 8, 128, cfg.rage_strict_hold, 0, "t", function(v)
    cfg.rage_strict_hold = v
end)
profiles.ui.rage_hc_base = sec_rage:new_slider("Base Hitchance", 40, 98, cfg.rage_hc_base, 0, "%", function(v)
    cfg.rage_hc_base = v
end)
profiles.ui.rage_hc_head = sec_rage:new_slider("Head Hitchance", 50, 99, cfg.rage_hc_head, 0, "%", function(v)
    cfg.rage_hc_head = v
end)
profiles.ui.rage_hc_air = sec_rage:new_slider("In-Air Hitchance", 35, 95, cfg.rage_hc_air, 0, "%", function(v)
    cfg.rage_hc_air = v
end)
profiles.ui.rage_ping_comp = sec_rage:new_toggle("Ping Compensation", cfg.rage_ping_comp, function(v)
    cfg.rage_ping_comp = v
end)
profiles.ui.rage_ping_comp_str = sec_rage:new_slider("Ping Comp Strength", 0, 200, cfg.rage_ping_comp_str, 0, "%", function(v)
    cfg.rage_ping_comp_str = v
end)
profiles.ui.lc_adapt = sec_rage:new_toggle("Lag Comp: Learn From Deaths", cfg.lc_adapt, function(v)
    cfg.lc_adapt = v
end)
profiles.ui.lc_adapt_str = sec_rage:new_slider("Learn-From-Deaths Strength", 0, 200, cfg.lc_adapt_str, 0, "%", function(v)
    cfg.lc_adapt_str = v
end)
profiles.ui.rage_close = sec_rage:new_toggle("Close Range Fast Shot", cfg.rage_close, function(v)
    cfg.rage_close = v
end)
profiles.ui.rage_close_dist = sec_rage:new_slider("Close Range Distance", 5, 40, cfg.rage_close_dist, 0, "st", function(v)
    cfg.rage_close_dist = v
end)
profiles.ui.rage_jumpscout = sec_rage:new_toggle("Jump Scout", cfg.rage_jumpscout, function(v)
    cfg.rage_jumpscout = v
end)
profiles.ui.rage_hc_jump = sec_rage:new_slider("Jump Scout Hitchance", 30, 90, cfg.rage_hc_jump, 0, "%", function(v)
    cfg.rage_hc_jump = v
end)
profiles.ui.rage_spread_guard = sec_rage:new_slider("Spread Guard", 20, 120, cfg.rage_spread_guard, 0, "%", function(v)
    cfg.rage_spread_guard = v
end)
profiles.ui.rage_air_loose = sec_rage:new_slider("Air Shot Looseness", 0, 100, cfg.rage_air_loose, 0, "%", function(v)
    cfg.rage_air_loose = v
end)
profiles.ui.res_enable = sec_res:new_toggle("Enable Head Resolver", cfg.res_enable, function(v)
    cfg.res_enable = v
    if not v then
        profiles.holds={} plist.reset_all()
        profiles.resetPlistCache()
    end
end)
profiles.ui.res_mode = sec_res:new_combobox(
    "Resolver Mode",
    { "Meta v26", "Meta v27", "Meta v25", "Laser v24", "Laser v25", "Pure Bruteforce", "Animstate Delta" },
    cfg.res_mode,
    function(v)
        cfg.res_mode = v
    end
)
profiles.ui.res_freestand = sec_res:new_toggle("Enemy Freestand Predict", cfg.res_freestand, function(v)
    cfg.res_freestand = v
end)
profiles.ui.res_memory = sec_res:new_toggle("Hit Memory (per state)", cfg.res_memory, function(v)
    cfg.res_memory = v
end)
profiles.ui.res_baim = sec_res:new_slider("BAim After Misses", 1, 6, cfg.res_baim, 0, "x", function(v)
    cfg.res_baim = v
end)
profiles.ui.res_low_hp = sec_res:new_slider("Low-HP BAim (0=Head)", 0, 80, cfg.res_low_hp, 0, "hp", function(v)
    cfg.res_low_hp = v
end)
profiles.ui.res_safe_air = sec_res:new_toggle("SafePoint in Air", cfg.res_safe_air, function(v)
    cfg.res_safe_air = v
end)
profiles.ui.res_safepoint = sec_res:new_toggle("Use Safe Point (master)", cfg.res_safepoint, function(v)
    cfg.res_safepoint = v
end)
profiles.ui.warn_behind = sec_res:new_toggle("Warn: Enemy Behind", cfg.warn_behind, function(v)
    cfg.warn_behind = v
end)
profiles.ui.warn_behind_dist = sec_res:new_slider("Warn Max Distance", 30, 400, cfg.warn_behind_dist, 0, "st", function(v)
    cfg.warn_behind_dist = v
end)
profiles.ui.warn_behind_ang = sec_res:new_slider("Warn Angle (behind)", 60, 150, cfg.warn_behind_ang, 0, "°", function(v)
    cfg.warn_behind_ang = v
end)
profiles.ui.warn_behind_snd = sec_res:new_toggle("Warn Sound", cfg.warn_behind_snd, function(v)
    cfg.warn_behind_snd = v
end)
profiles.ui.res_global_mem = sec_res:new_toggle("Global Resolver Memory", cfg.res_global_mem, function(v)
    cfg.res_global_mem = v
end)
profiles.ui.res_anti_fd = sec_res:new_toggle("Anti Fake Duck", cfg.res_anti_fd, function(v)
    cfg.res_anti_fd = v
end)
profiles.ui.res_dt_hedge = sec_res:new_toggle("DT Hedge (Meta v26)", cfg.res_dt_hedge, function(v)
    cfg.res_dt_hedge = v
end)
profiles.ui.res_pitch = sec_res:new_toggle("Pitch Resolver (anti flick-up)", cfg.res_pitch, function(v)
    cfg.res_pitch = v
    if not v then
        for _, r in pairs(profiles.records or {}) do
            r.p_fpitch = nil
        end
    end
end)
profiles.ui.show_logs = sec_res:new_toggle("Console Hit/Miss Logs", cfg.show_logs, function(v)
    cfg.show_logs = v
end)
profiles.ui.show_ind = sec_res:new_toggle("Show HUD Indicators", cfg.show_ind, function(v)
    cfg.show_ind = v
    if not v then
        pcall(function()
            render.clear()
        end)
    end
end)
local function make_frames(txt)
    local f = {}
    for i = 1, #txt do
        f[#f + 1] = string.sub(txt, 1, i)
    end
    for _ = 1, 3 do
        f[#f + 1] = txt
    end
    for i = #txt - 1, 1, -1 do
        f[#f + 1] = string.sub(txt, 1, i)
    end
    f[#f + 1] = ""
    return f
end
local function apply_clantag()
    pcall(function()
        if not cfg.clantag_en then
            clantag.reset()
            return
        end
        local txt = (cfg.clantag_src == "Custom") and tostring(cfg.clantag_custom or "") or CLANTAG_TEXT
        txt = string.sub(txt, 1, 32)
        if txt == "" then
            clantag.reset()
            return
        end
        local spd = cfg.clantag_speed
        local at = cfg.clantag_anim_t
        if at == "Typewriter" then
            clantag.set(txt, "typewriter", spd)
        elseif at == "Marquee" then
            clantag.set(txt, "marquee", spd)
        elseif at == "Build+Delete" and type(clantag.set_frames) == "function" then
            clantag.set_frames(make_frames(txt), spd)
        else
            clantag.set(txt, "static")
        end
    end)
end
profiles.ui.clantag_en = sec_res:new_toggle("Clantag", cfg.clantag_en, function(v)
    cfg.clantag_en = v
    apply_clantag()
end)
profiles.ui.clantag_src = sec_res:new_combobox("Clantag Source", { "Custom", "opussense" }, cfg.clantag_src, function(v)
    cfg.clantag_src = v
    apply_clantag()
end)
profiles.ui.clantag_custom = sec_res:new_textbox("Custom Clantag", "your clantag text", cfg.clantag_custom, function(v)
    if v and #v > 0 then
        cfg.clantag_custom = v
        apply_clantag()
    end
end)
profiles.ui.clantag_anim_t = sec_res:new_combobox(
    "Clantag Animation",
    { "Static", "Typewriter", "Marquee", "Build+Delete" },
    cfg.clantag_anim_t,
    function(v)
        cfg.clantag_anim_t = v
        apply_clantag()
    end
)
profiles.ui.clantag_speed = sec_res:new_slider("Clantag Speed", 5, 100, floor(cfg.clantag_speed * 100), 0, "x0.01s", function(v)
    cfg.clantag_speed = v / 100
    apply_clantag()
end)
local SOUND_LIST = {
    "skeet",
    "neverlose",
    "fatality",
    "bell",
    "bubble",
    "pop",
    "ding",
    "coin",
    "laser",
    "punch",
    "bonk",
    "crack",
    "arcade",
    "zap",
    "Off",
}
profiles.ui.hitsound = sec_res:new_combobox("Hitsound", SOUND_LIST, cfg.hitsound, function(v)
    cfg.hitsound = v
    apply_game_sounds()
end)
profiles.ui.killsound = sec_res:new_combobox("Killsound", SOUND_LIST, cfg.killsound, function(v)
    cfg.killsound = v
    apply_game_sounds()
end)
profiles.ui.snd_vol = sec_res:new_slider("Audio Volume", 20, 300, 130, 0, "%", function(v)
    cfg.snd_vol = v / 100
    apply_game_sounds()
end)
sec_res:new_textbox("Custom Hitsound ID", "rbxassetid or number", "", function(id)
    if id and #id > 0 then
        cfg.hitsound = id
        apply_game_sounds()
    end
end)
profiles.ui.killsay = sec_res:new_toggle("Kill Say", cfg.killsay, function(v)
    cfg.killsay = v
end)
apply_game_sounds()
pcall(function()
    apply_clantag()
    if cfg.rage_enable and type(rage.override_target_selection) == "function" then
        rage.override_target_selection("Highest damage")
    end
end)
local function meta26_like()
    return cfg.res_mode == "Meta v26" or cfg.res_mode == "Meta v27"
end
local records = {}
profiles.records = records
local active_shots = {}
local cur_tick = 0
local antibf_phase = 1
local antibf_until_tick = 0
local manual_dir = nil
local last_ml, last_mr, last_mb = false, false, false
local last_local_hp = 100
local was_choking = false
local packet_step = 0
local last_defensive_tick = 0
local last_lc_break_tick = 0
local cur_move_state = "Standing"
local cur_def_active = false
local cur_crouch_tank = false
local cur_antibf_off = 0
local cur_jitter_sign = 1
local cur_local_alive = false
local dj_side = 1
local rs_side = 1
local rs_next = 0
local dw_val = 86
local dw_next = 0
local dj_next = 0
local dj_last_t = -1
local dj_amp_mul = 1.0
local dj_3way = 1
local dist_amp = 1.0
local ping_ms = 170
local ping_ticks = 11
local pred_ticks = 17
local spread_penalty = 0
local aggro_until = 0
local lc_extra = 0
local cur_enemy_peeking = false
local cur_closest_dist = 9999
local cur_ping_cut = 0
local has_rage_target = false
local ab_fired = false
local local_deaths = 0
local peek_vis = {}
local peek_priority_until = 0
local peek_enemy_slot = nil
local last_fire_tick = 0
local flick_until = 0
local flick_side = 1
local flick_pending = false
local flick_main_until = 0
local is_nospread_srv = false
local last_rage_hc = nil
local last_rage_head_hc = nil
local last_rage_dmg = nil
local last_hb_gate = nil
local target_hp = 0
local target_fd = false
local fd_name = nil
local FD_HIST = 10
local function count_swings(buf, idx, thresh)
    local swings, last_dir, prev = 0, 0, nil
    for k = 1, FD_HIST do
        local i = ((idx + k - 1) % FD_HIST) + 1
        local v = buf[i]
        if v then
            if prev then
                local diff = v - prev
                if math.abs(diff) > thresh then
                    local dir = (diff > 0) and 1 or -1
                    if dir ~= last_dir then
                        if last_dir ~= 0 then
                            swings = swings + 1
                        end
                        last_dir = dir
                    end
                end
            end
            prev = v
        end
    end
    return swings
end
local last_rage_prio_mode = nil
local cached_mdmg_ov = false
local force_shot = false
local ad_until = 0
local ad_slot = nil
local ad_prev = {}
local ad_last_log = -1000
local behind_until = 0
local behind_name = ""
local behind_dist = 0
local behind_last_snd = -1000
local behind_last_slot = nil
local global_mem = {}
local cached_fbaim_down = false
local last_aa_pitch = nil
local last_aa_fpitch = nil
local last_aa_fp_ang = nil
local last_aa_yaw = nil
local last_aa_inv = nil
local last_aa_real = nil
local last_aa_fake = nil
local last_aa_dlim = nil
local last_aa_roll_en = nil
local last_aa_roll = nil
local last_aa_fl_en = nil
local last_aa_fl = nil
local aa_init_done = false
local cached_enemies = {}
local cached_closest = nil
local cached_second = nil
local is_crossfire = false
local crossfire_yaw = nil
local cached_fs_side = nil
local hud_target_slot = nil
local zeus_threat = nil
local zeus_alert_slot = nil
local caps = {}
caps.wep_name = (type(entity.get_player_weapon_name) == "function")
caps.latency = (type(client.latency) == "function")
caps.choke_ticks = (type(globals) == "table" and type(globals.choke_ticks) == "function")
caps.predict = (type(movement.predict_position) == "function")
caps.speed = (type(entity.get_player_speed) == "function")
caps.get_prop = (type(entity.get_prop) == "function")
caps.get_info = (type(entity.get_info) == "function")
caps.ext_en = (type(aa.override_extended_angles_enabled) == "function")
caps.ext_val = (type(aa.override_extended_angles) == "function")
caps.fake_pitch = (type(aa.override_fake_pitch) == "function")
caps.fp_angle = (type(aa.override_fake_pitch_angle) == "function")
caps.ov_desync = (type(aa.override_desync) == "function")
caps.set_manual = (type(aa.set_manual) == "function")
caps.unchoke = (type(aa.unchoke) == "function")
caps.teleport = (type(aa.force_teleport) == "function")
caps.dt_shift = (type(rage.is_double_tap_shifting) == "function")
caps.dt_chg = (type(rage.is_double_tap_charged) == "function")
caps.shift_ticks = (type(rage.shift_ticks) == "function")
caps.cam_deg = (type(client.get_camera_angles_deg) == "function")
caps.srv_info = (type(client.get_server_info) == "function")
caps.wep_active = (type(weapon) == "table" and type(weapon.get_active) == "function")
caps.wep_inacc = (type(weapon) == "table" and type(weapon.get_inaccuracy) == "function")
caps.ov_hc = (type(rage.override_hitchance) == "function")
caps.ov_hb_hc = (type(rage.override_hitbox_hitchance) == "function")
caps.ov_dmg = (type(rage.override_min_damage) == "function")
caps.ov_hb_dmg = (type(rage.override_hitbox_min_damage) == "function")
caps.get_mdmg = (type(rage.get_min_damage) == "function")
caps.ov_hb_prio = (type(rage.override_hitbox_priority) == "function")
caps.get_dmg = (type(rage.get_damage) == "function")
caps.player_name = (type(entity.get_player_name) == "function")
caps.set_hbcfg = (type(rage.set_hitbox_config) == "function")
function apply_multipoint()
    if caps.set_hbcfg then
        pcall(function()
            rage.set_hitbox_config("head", { multipoint = cfg.rage_multipoint })
            rage.set_hitbox_config("chest", { multipoint = cfg.rage_multipoint })
        end)
    end
    last_rage_head_hc = nil
    last_hb_gate = nil
end
apply_multipoint()
do
    local panel=tab:new_section("Profiles & Anti-Fakelag", "Left")
    profiles.ui.fl_enable=panel:new_toggle("Anti-Fakelag",cfg.fl_enable,function(v)
        cfg.fl_enable=v
        profiles.tracks={}
    end)
    profiles.ui.fl_label=panel:new_toggle("FL / TP indicators",cfg.fl_label,function(v) cfg.fl_label=v end)
    profiles.ui.fl_pause=panel:new_slider("Motion gap",3,10,cfg.fl_pause,0,"t",function(v) cfg.fl_pause=v end)
    profiles.ui.fl_cap=panel:new_slider("Extra prediction",0,8,cfg.fl_cap,0,"t",function(v) cfg.fl_cap=v end)
    function profiles.load(src)
        if not src then print("[cyan] Save a session preset first") return end
        local failures=0
        for key,value in pairs(src) do
            cfg[key]=value
            local handle=profiles.ui[key]
            if handle then
                local shown=value
                if key=="snd_vol" or key=="clantag_speed" then shown=floor(value*100+0.5) end
                if not pcall(function() handle:set(shown,true) end) then failures=failures+1 end
            end
        end
        profiles.tracks={}
        last_rage_hc,last_rage_dmg,last_rage_prio_mode=nil,nil,nil
        apply_multipoint()
        apply_game_sounds()
        apply_clantag()
        if not cfg.aa_enable then profiles.resetManual() aa.reset() end
        if not cfg.res_enable then profiles.holds={} plist.reset_all() profiles.resetPlistCache() end
        if not cfg.rage_enable then rage.reset() profiles.resetRageCache() end
        if failures>0 then print("[cyan] UI sync failures: "..failures) end
        print("[cyan] Profile applied: "..cfg.aa_preset.." / "..cfg.res_mode)
    end

    local function bind(section,key,label,lo,hi)
        local function set(v) cfg[key]=v end
        if lo then
            profiles.ui[key]=section:new_slider(label,lo,hi,cfg[key],0,"",set)
        else
            profiles.ui[key]=section:new_toggle(label,cfg[key],set)
        end
    end
    bind(panel,"tp_guard","Repeated TP guard")
    bind(panel,"tp_pause","Pause shots after jumps")
    bind(panel,"lc_motion","Adaptive lagcomp guard")
    bind(panel,"lc_debug","Lagcomp debug")
    panel:new_button("Dump last 10 shots",function()
        if not profiles.dumpShots then return end
        profiles.dumpShots()
    end)
    bind(panel,"performance","Performance mode")
    bind(panel,"angle_hud","Real / Fake monitor")
    profiles.v28=profiles.copy(profiles.creator)
    profiles.v28.aa_preset="Meta v28"
    profiles.v28.res_mode="Laser v25"
    panel:new_button("Meta v28 + Laser v25",function() profiles.load(profiles.v28) end)
    panel:new_button("preset from creator (~170ms)",function() profiles.load(profiles.creator) end)
    panel:new_button("Original defaults",function() profiles.load(profiles.original) end)
    panel:new_button("Save session preset",function() profiles.saved=profiles.copy(cfg) print("[cyan] Session preset saved") end)
    panel:new_button("Load session preset",function() profiles.load(profiles.saved) end)
end
local dt_ref = nil
pcall(function()
    dt_ref = ui.reference("Main > Other > Double Tap")
end)
local function ensure_dt_on()
    if not dt_ref then
        return
    end
    pcall(function()
        if not ui.get(dt_ref) then
            ui.set(dt_ref, true)
        end
    end)
end
local function reset_aa_cache()
    last_aa_pitch = nil
    last_aa_fpitch = nil
    last_aa_fp_ang = nil
    last_aa_yaw = nil
    last_aa_inv = nil
    last_aa_real = nil
    last_aa_fake = nil
    last_aa_dlim = nil
    last_aa_roll_en = nil
    last_aa_roll = nil
    last_aa_fl_en = nil
    last_aa_fl = nil
    aa_init_done = false
end
local function norm_yaw(d)
    d = d % 360
    if d > 180 then
        d = d - 360
    end
    if d < -180 then
        d = d + 360
    end
    return d
end
local function safe_hitbox(target, hb)
    local ok, pos = pcall(entity.get_player_hitbox_position, target, hb)
    if ok then
        return pos
    end
    return nil
end
local function safe_damage(from, target, hb)
    if not caps.get_dmg then
        return 0
    end
    local ok, dmg = pcall(rage.get_damage, from, target, hb)
    if ok and type(dmg) == "number" then
        return dmg
    end
    return 0
end
local function safe_damage_full(from, target, hb)
    if not caps.get_dmg then
        return 0, false, 0
    end
    local ok, dmg, is_wb, walls = pcall(rage.get_damage, from, target, hb)
    if ok and type(dmg) == "number" then
        return dmg, (is_wb == true), (tonumber(walls) or 0)
    end
    return 0, false, 0
end
local function effective_min_dmg(override,hp,menuFallback)
    local threshold=cfg.rage_base_dmg
    if force_shot then threshold=cfg.rage_fs_dmg
    elseif override then threshold=cfg.rage_ov_dmg end
    if threshold==0 and menuFallback~=false and caps.get_mdmg then
        local ok,value=pcall(rage.get_min_damage)
        if ok and type(value)=="number" and value>0 then threshold=value end
    end
    if hp and hp>0 then threshold=math.min(threshold,hp) end
    return threshold
end
-- Estimate motion gaps from client samples. No remote packet counter is exposed.
-- Only adjust client-side decisions. Keep shot feedback tied to one uninterrupted track.
function profiles.noteResult(shot,slot,miss)
    if not cfg.lc_motion or not cfg.fl_enable or not cfg.tp_guard or not shot or shot.slot~=slot
        or shot.forced or not shot.track or profiles.tracks[shot.subject]~=shot.track then return end
    local t=shot.track
    if cur_tick<shot.fire_tick or cur_tick-shot.fire_tick>128 or cur_tick-t.tick>1
        or (t.lastDecision and shot.fire_tick<=t.lastDecision) then return end
    t.lastDecision=shot.fire_tick
    local interval=profiles.interval or 1/64
    t.penalty=clamp((t.penalty or 0)+(miss and 1 or -1),0,3)
    t.decayAt=cur_tick+math.max(1,floor(4/interval+0.5))
    if miss and t.pauseLast and cur_tick-t.pauseLast<8 then
        t.waitUntil=math.max(t.waitUntil or 0,cur_tick+2*t.penalty)
    end
end
function profiles.updateWindow(t,tick,dist,step,dy,jump)
    if t.decayAt and tick>=t.decayAt then
        t.penalty=math.max(0,(t.penalty or 0)-1)
        t.decayAt=tick+math.max(1,floor(4/(profiles.interval or 1/64)+0.5))
    end
    local adaptive=cfg.lc_motion
    local level=adaptive and (t.penalty or 0) or 0
    local abrupt=jump or dist>=6 or (level>0 and dist>=4 and dist>step*3)
    if abrupt then
        t.pauseThird,t.pauseSecond,t.pauseLast=t.pauseSecond,t.pauseLast,tick
        local repeated=t.pauseThird and tick-t.pauseThird<32
        t.waitUntil=math.max(t.waitUntil or 0,tick+(repeated and 8 or 3)+2*level)
        t.stable=0
    elseif adaptive and t.startHold and t.pauseLast and tick-t.pauseLast<16 then
        -- Consistent movement can be stable even when the player is running.
        local residual=abs(dist-step)
        if dist<0.08 and abs(dy)<0.12 and step<0.35 or
           (dist<2.5 and residual<0.45 and abs(dy)<1.5) then
            t.stable=(t.stable or 0)+1
        else
            t.stable=0
        end
        if t.waitUntil and tick>=t.waitUntil and t.stable<2+level and tick-t.pauseLast<12 then
            t.waitUntil=tick+1
        end
    end
    -- Give target selection a full update cycle even during continuous jumps.
    if tick<(t.openUntil or 0) then
        t.waitUntil=0
        t.startHold=nil
    elseif tick<(t.waitUntil or 0) then
        t.startHold=t.startHold or tick
        if tick-t.startHold>=16 then
            t.waitUntil,t.startHold,t.openUntil=0,nil,tick+4
        end
    else
        t.startHold=nil
    end
end
function profiles.sample(en,tick,dt)
    local pos=entity.get_player_position(en)
    if not pos then profiles.tracks[en]=nil return end
    local t=profiles.tracks[en]
    if t and t.tick==tick then return end
    if not t or tick~=t.tick+1 then
        profiles.tracks[en]={tick=tick,pos=pos,gap=0,streak=0,extra=0,fl=0,tp=0}
        return
    end
    t.tick=tick
    local dx,dz=pos.X-t.pos.X,pos.Z-t.pos.Z
    local dist=math.sqrt(dx*dx+dz*dz)
    local vel=entity.get_player_velocity(en)
    local speed=vel and math.sqrt(vel.X*vel.X+vel.Z*vel.Z) or 0
    local step=speed*dt
    local jump=dist>math.max(6,step*(math.min(t.gap,14)+1)*2.5) or abs(pos.Y-t.pos.Y)>10
    profiles.updateWindow(t,tick,dist,step,pos.Y-t.pos.Y,jump)
    if jump then
        t.third,t.second,t.recent=t.second,t.recent,tick
    end
    if cfg.lc_debug then
        local history=t.samples or {}
        t.samples=history
        local i=tick%32+1
        local sample=history[i] or {}
        history[i]=sample
        local dy=pos.Y-t.pos.Y
        sample.tick=tick
        sample.step=math.sqrt(dist*dist+dy*dy)
        t.path=(t.path or 0)+sample.step
        sample.gap=t.gap
        sample.jump=jump
    end
    -- Gap is the duration of a stationary sample with nonzero velocity.
    local gap=t.gap
    t.extra=0
    if jump then
        t.tp,t.fl,t.gap,t.streak=tick+8,0,0,0
    elseif dist<0.015 and speed>=4 and tick>=t.tp then
        if t.dirX and (t.dirX*vel.X+t.dirZ*vel.Z)<0 then
            t.fl,t.streak,t.gap=0,0,0
            t.dirX,t.dirZ=vel.X,vel.Z
            return
        end
        t.gap=gap+1
        if t.gap>=cfg.fl_pause and t.gap<=14 and t.streak>=2 and tick<t.fl then
            t.extra=math.min(t.gap,cfg.fl_cap)
        elseif t.gap>14 then
            t.fl,t.streak=0,0
        end
    else
        if gap>=cfg.fl_pause and gap<=14 and speed>=4 and dist>math.max(0.18,step*2)
            and dx*vel.X+dz*vel.Z>0 then
            t.streak=(t.last and tick-t.last<=48) and t.streak+1 or 1
            t.last=tick
            if t.streak>=2 then t.fl=tick+24 end
        elseif speed<4 or gap>=cfg.fl_pause then
            t.streak,t.fl=0,0
        end
        t.gap=0
    end
    if vel then t.dirX,t.dirZ=vel.X,vel.Z end
    t.pos=pos
end
function profiles.burst(en)
    local t=cfg.fl_enable and cfg.tp_guard and profiles.tracks[en]
    return t and t.third and cur_tick>=t.tick and cur_tick-t.tick<=1
        and cur_tick-t.third<32 and cur_tick-t.recent<8 or false
end
function profiles.status(en)
    local t=cfg.fl_enable and profiles.tracks[en]
    if not t or cur_tick-t.tick>1 then return nil end
    if cur_tick<t.tp then return "TP" end
    if cur_tick<t.fl then return "FL" end
end
-- Keep movement holds separate from damage holds and pre-existing user exclusions.
profiles.holds={}
function profiles.applyHold(en,entry)
    local want=entry.damage or entry.motion
    if want and not entry.owned then
        if plist.get(en,"Whitelist")~=true then
            plist.set(en,"Whitelist",true)
            entry.owned=true
        end
    elseif not want and entry.owned then
        plist.set(en,"Whitelist",false)
        entry.owned=false
    end
    if not want then profiles.holds[en]=nil end
end
function profiles.hold(en,kind,value)
    local entry=profiles.holds[en]
    if not entry then
        if not value then return end
        entry={}
        profiles.holds[en]=entry
    end
    entry[kind]=value
    profiles.applyHold(en,entry)
end
function profiles.clearHolds()
    for en,entry in pairs(profiles.holds) do
        entry.motion,entry.damage=false,false
        pcall(profiles.applyHold,en,entry)
    end
end
function profiles.syncHolds(tick)
    local enabled=cfg.rage_enable and cfg.fl_enable and cfg.tp_guard and cfg.tp_pause
        and not force_shot and cur_local_alive
    if enabled then
        for en,t in pairs(profiles.tracks) do
            if t.tick==tick and t.waitUntil and tick<t.waitUntil then
                profiles.hold(en,"motion",true)
            end
        end
    end
    for en,entry in pairs(profiles.holds) do
        local t=profiles.tracks[en]
        if not enabled or not t or t.tick~=tick or not t.waitUntil or tick>=t.waitUntil then
            entry.motion=false
        end
        if not cfg.rage_enable then entry.damage=false end
        if not entry.motion and not entry.damage then profiles.applyHold(en,entry) end
    end
end
function profiles.update(tick)
    local dt=globals.tickinterval() or 0.015625
    if dt<=0 then dt=1/64 end
    profiles.interval=dt
    for i=1,#cached_enemies do
        local en=cached_enemies[i]
        if entity.is_alive(en) then profiles.sample(en,tick,dt) else profiles.tracks[en]=nil end
    end
    if tick%32==0 then
        for en,t in pairs(profiles.tracks) do
            if tick-t.tick>2 then profiles.tracks[en]=nil end
        end
    end
end
profiles.predictions={}
local function safe_predict(target, ticks)
    local status=profiles.status(target)
    if status=="TP" then return nil end
    if status=="FL" then ticks=ticks+profiles.tracks[target].extra end
    if not caps.predict then
        return nil
    end
    local cache=profiles.predictions
    if cfg.performance and cache[target] and cache[target].tick==cur_tick and cache[target].ticks==ticks then
        return cache[target].pos
    end
    local ok, pos = pcall(movement.predict_position, target, ticks)
    if ok and cfg.performance and target then
        local item=cache[target] or {}
        item.tick,item.ticks,item.pos=cur_tick,ticks,pos
        cache[target]=item
    end
    if ok then
        return pos
    end
    return nil
end
local function sign(x)
    if x > 0 then
        return 1
    elseif x < 0 then
        return -1
    end
    return 0
end
local function get_cam_yaw_deg()
    if caps.cam_deg then
        local _, yDeg = client.get_camera_angles_deg()
        return yDeg or 0
    end
    local _, py = client.get_pitch_yaw()
    return py or 0
end
local function player_name(target)
    if caps.player_name then
        local ok, n = pcall(entity.get_player_name, target)
        if ok and n then
            return tostring(n)
        end
    end
    return "Slot " .. tostring(target)
end
local function get_record(slot)
    local r = records[slot]
    if not r then
        r = {
            misses = 0,
            occ_misses = 0,
            unknown_misses = 0,
            fs_invert = false,
            fs_side = 0,
            is_lethal_body = false,
            wb_weak = false,
            wb_walls = 0,
            dk = {},
            hh = {},
            dk_i = 0,
            fd_until = 0,
            s_tick_upd = -1,
            hold = 0,
            jit_track = false,
            jit_track_sign = 1,
            jit_track_amp = 0,
            ent = nil,
            conf = 50,
            res_epoch = 0,
            hedge_until = 0,
            ph = {},
            pf_until = 0,
            pf_block_until = 0,
            p_fpitch = nil,
            p_fpv = nil,
            last_valid_off = 0,
            dh = {},
            dh_i = 0,
            s_last = nil,
            s_tick = -1,
            last_sign = 1,
            def_until = 0,
            aa_type = "Static",
            jit_amp = 0,
            stage = 1,
            locked_offset = false,
            mirror_try = false,
            mem = {},
            bad = {},
            polarity = 1,
            pol_score = 0,
            side_bias = 0,
            weak_hits = 0,
            weak_since = 0,
            weak_bench_until = 0,
            vote_sign = 0,
            src = "-",
            state_key = "stand",
            p_force = nil,
            p_off = nil,
            p_baim = nil,
            p_safe = nil,
            p_mdmg = nil,
            p_prio = nil,
        }
        records[slot] = r
    end
    return r
end
function profiles.setting(key,fallback)
    if cfg.aa_preset=="Meta v28" then
        local state=profiles.auto[cur_move_state] or profiles.auto.Standing
        if key=="width" then return state.width end
        if key=="delay" then return clamp(fallback+state.delay,1,8) end
        if key=="shift" then return clamp(fallback+state.shift,6,14) end
    end
    return fallback
end
function profiles.toggle(dir)
    if manual_dir==dir then manual_dir=nil else manual_dir=dir end
    cached_fs_side=nil
    last_aa_yaw,last_aa_inv=nil,nil
    last_aa_real,last_aa_fake=nil,nil
    flick_pending,flick_until,flick_main_until=false,0,0
    -- A manual turn changes the base yaw without restarting the preset phase.
end
local function next_delay()
    local d = profiles.setting("delay",cfg.aa_delay)
    if cfg.aa_delay_rand then
        d = d + rand(-1, 1)
    end
    return clamp(d, 1, 8)
end
local function native_64hz_yaw_mod(t, _baseYaw)
    if not cfg.aa_enable then
        return 0
    end
    local flip = (t % 2 == 0)
    local idx = (t % 12) + 1
    local phase_drift = ((floor(t / 17) % 2 == 0) and 4 or -4)
    local out = 0
    local preset = cfg.aa_preset
    if t < dj_last_t then
        dj_next = 0
        flick_until = 0
    end
    dj_last_t = t
    local dj_step = false
    if t >= dj_next then
        dj_side = -dj_side
        dj_3way = (dj_3way % 3) + 1
        dj_next = t + next_delay()
        dj_amp_mul = 0.82 + rand() * 0.36
        dj_step = true
    end
    if flick_pending and not manual_dir then
        flick_pending = false
        flick_until = t + 5
        dj_side = flick_side
        dj_next = t + 5 + next_delay()
    end
    if not manual_dir and cfg.aa_onshot_flick and cfg.aa_flick_mode == "Yaw" and t < flick_until then
        out = flick_side * cfg.aa_flick_angle
        cur_jitter_sign = flick_side
        return out
    elseif not manual_dir and cur_def_active then
        out = flip and 146 or -146
    elseif preset=="Meta v28" then
        local scale=STATE_MULT[cur_move_state] or 1
        out=floor(dj_side*cfg.aa_jitter*scale*dj_amp_mul+0.5)
    elseif
        not manual_dir and cur_crouch_tank
        and preset ~= "Meta Delay Jitter"
        and preset ~= "Meta 3-Way Delay"
        and preset ~= "Meta Distortion"
        and preset ~= "Meta Warp"
        and preset ~= "Meta v27"
        and preset ~= "Static Meta"
    then
        out = JITTER_CROUCH[idx]
    elseif preset == "Meta Distortion" then
        if dj_step then
            if rand() < 0.3 then
                dj_side = -dj_side
            end
            dist_amp = 0.65 + rand() * 0.7
        end
        local amp = cfg.aa_jitter * (STATE_MULT[cur_move_state] or 1.0) * dist_amp
        out = floor(dj_side * amp + sin(t * 0.9) * 6 + 0.5)
    elseif preset == "Meta Warp" then
        local base = cfg.aa_jitter * (STATE_MULT[cur_move_state] or 1.0)
        local big = (floor(t / 6) % 4 == 0)
        local amp = big and clamp(base * 1.9, 0, 86) or (base * dj_amp_mul)
        local micro = (t % 2 == 0) and 5 or -5
        out = floor(dj_side * amp + micro + 0.5)
    elseif preset == "Meta v27" then
        if dj_step then
            if rand() < 0.35 then
                dj_side = -dj_side
            end
            dist_amp = 0.70 + rand() * 0.60
        end
        local amp = cfg.aa_jitter * (STATE_MULT[cur_move_state] or 1.0) * dist_amp
        out = floor(dj_side * amp + (rand() * 10 - 5) + 0.5)
    elseif preset == "Meta Delay Jitter" then
        local amp = cfg.aa_jitter * (STATE_MULT[cur_move_state] or 1.0) * dj_amp_mul
        out = floor(dj_side * amp + 0.5)
    elseif preset == "Meta 3-Way Delay" then
        local amp = cfg.aa_jitter * (STATE_MULT[cur_move_state] or 1.0) * dj_amp_mul
        local way = (dj_3way == 1 and -1) or (dj_3way == 2 and 0) or 1
        out = floor(way * amp + 0.5)
        if way == 0 then
            out = dj_side * 4
        end
    elseif preset == "64Hz Phase" then
        local scale = cfg.aa_jitter / 32
        if cur_move_state == "InAir" then
            out = JITTER_AIR[idx]
        elseif cur_move_state == "Running" then
            out = floor(JITTER_MOVE[idx] * scale) + phase_drift
        else
            out = floor(JITTER_STAND[idx] * scale) + phase_drift
        end
    elseif preset == "Sway Desync" then
        out = floor(sin(t * 0.28) * cfg.aa_jitter) + (flip and 8 or -8)
    elseif preset == "Tank 86°" then
        local m = t % 3
        out = (m == 0 and -cfg.aa_jitter) or (m == 1 and cfg.aa_jitter) or (flip and 24 or -24)
    end
    if manual_dir then
        out=clamp(out,-85,85)
    else
        out = out + cur_antibf_off
    end
    cur_jitter_sign = (out >= 0) and 1 or -1
    return out
end
local last_preflick_tick = -1000
local function start_flick(len)
    if manual_dir and cfg.aa_flick_mode=="Yaw" then return end
    flick_main_until = cur_tick + (len or 6)
    if cfg.aa_flick_mode == "Pitch Up" then
        pcall(function()
            aa.override_pitch("Up")
        end)
        last_aa_pitch = "Up"
        return
    end
    flick_side = -cur_jitter_sign
    flick_pending = true
    flick_main_until = cur_tick + (len or 6)
    pcall(function()
        aa.override_inverter(flick_side > 0)
    end)
    last_aa_inv = nil
end
local function is_meta_preset()
    return cfg.aa_preset == "Meta Delay Jitter"
        or cfg.aa_preset == "Meta 3-Way Delay"
        or cfg.aa_preset == "Meta Distortion"
        or cfg.aa_preset == "Meta Warp"
        or cfg.aa_preset == "Meta v27"
end
local function compute_freestand_dual(lp_pos, server_head, enemy, cam_yaw, lookahead_ticks)
    local enemy_eye = nil
    if caps.predict then
        local pred = safe_predict(enemy, lookahead_ticks)
        if pred then
            enemy_eye = pred + VEC_HEAD_UP
        end
    end
    if not enemy_eye then
        enemy_eye = safe_hitbox(enemy, "head")
    end
    if not enemy_eye then
        return nil
    end
    local r = rad(cam_yaw)
    local cx = cos(r)
    local cz = -sin(r)
    local head_base = server_head or (lp_pos + VEC_HEAD_UP)
    local fl1 =
        trace.line(Vector3.new(head_base.X - cx * 2.0, head_base.Y, head_base.Z - cz * 2.0), enemy_eye)
    local fr1 =
        trace.line(Vector3.new(head_base.X + cx * 2.0, head_base.Y, head_base.Z + cz * 2.0), enemy_eye)
    local fl2 =
        trace.line(Vector3.new(head_base.X - cx * 3.8, head_base.Y, head_base.Z - cz * 3.8), enemy_eye)
    local fr2 =
        trace.line(Vector3.new(head_base.X + cx * 3.8, head_base.Y, head_base.Z + cz * 3.8), enemy_eye)
    local score_l = fl1 + fl2
    local score_r = fr1 + fr2
    if cfg.aa_preset=="Meta v28" then
        local low=head_base.Y-1.6
        score_l=score_l+trace.line(Vector3.new(head_base.X-cx*2.7,low,head_base.Z-cz*2.7),enemy_eye)
        score_r=score_r+trace.line(Vector3.new(head_base.X+cx*2.7,low,head_base.Z+cz*2.7),enemy_eye)
        if abs(score_l-score_r)<0.20 and cached_fs_side~=nil then return cached_fs_side end
    end
    if score_l + 0.15 < score_r then
        return true
    elseif score_r + 0.15 < score_l then
        return false
    end
    return nil
end
local function detect_enemy_freestand(my_eye, enemy)
    local en_head = safe_hitbox(enemy, "head")
    if not en_head then
        return 0
    end
    local dx = en_head.X - my_eye.X
    local dz = en_head.Z - my_eye.Z
    local yaw_to_en = atan2(-dx, -dz)
    local rx = cos(yaw_to_en) * 2.6
    local rz = -sin(yaw_to_en) * 2.6
    local frac_l = trace.line(my_eye, Vector3.new(en_head.X - rx, en_head.Y, en_head.Z - rz))
    local frac_r = trace.line(my_eye, Vector3.new(en_head.X + rx, en_head.Y, en_head.Z + rz))
    if frac_l < 0.88 and frac_r >= 0.88 then
        return -1
    elseif frac_r < 0.88 and frac_l >= 0.88 then
        return 1
    end
    return 0
end
local function read_eye_yaw(enemy)
    if caps.get_prop then
        local ok, y = pcall(entity.get_prop, enemy, "eye_angles_y")
        if ok and type(y) == "number" then
            return y
        end
    end
    local anim = entity.get_anim_state(enemy)
    return anim and anim.eye_angles_y or nil
end
local function sample_enemy(enemy, tick)
    local slot = entity.get_player_slot(enemy)
    if not slot then
        return
    end
    local rec = get_record(slot)
    if rec.s_tick == tick then
        return
    end
    local y = read_eye_yaw(enemy)
    if not y then
        return
    end
    if cfg.res_mode=="Laser v25" and profiles.status(enemy)=="TP" then
        if rec.s_last~=nil then rec.laser=nil end
        rec.s_last,rec.s_tick,rec.s_tick_upd=nil,tick,-1
        rec.cadence,rec.turn,rec.turnSign=nil,nil,nil
        rec.dh,rec.dh_i={},0
        rec.def_until=tick+3
        return
    end
    if meta26_like() or cfg.res_mode=="Laser v25" then
        local d = nil
        if rec.s_last ~= nil and (tick - rec.s_tick_upd) <= 16 then
            local raw = norm_yaw(y - rec.s_last)
            if abs(raw) > 0.5 then
                d = raw
                rec.s_last = y
                rec.s_tick_upd = tick
                rec.hold = 0
            else
                rec.hold = rec.hold + 1
                if rec.hold >= 3 then
                    d = 0
                    rec.hold = 0
                end
            end
        else
            rec.s_last = y
            rec.s_tick_upd = tick
            rec.hold = 0
        end
        rec.s_tick = tick
        if d ~= nil then
            rec.dh_i = (rec.dh_i % HIST) + 1
            rec.dh[rec.dh_i] = d
            local ad = abs(d)
            if ad > 120 then
                rec.def_until = tick + 6 + floor(ping_ticks * 0.5)
            elseif ad > 8 then
                rec.last_sign = (d > 0) and 1 or -1
                if rec.turn and rec.turnSign~=rec.last_sign and tick-rec.turn<=16 then
                    local gap=tick-rec.turn
                    rec.cadence=rec.cadence and (0.7*rec.cadence+0.3*gap) or gap
                else
                    rec.cadence=nil
                end
                rec.turn,rec.turnSign=tick,rec.last_sign
            end
        end
        return
    end
    local d = 0
    if rec.s_last ~= nil and rec.s_tick == tick - 1 then
        d = norm_yaw(y - rec.s_last)
    end
    rec.s_last = y
    rec.s_tick = tick
    rec.dh_i = (rec.dh_i % HIST) + 1
    rec.dh[rec.dh_i] = d
    local ad = abs(d)
    if ad > 120 then
        rec.def_until = tick + 6 + floor(ping_ticks * 0.5)
    elseif ad > 8 then
        rec.last_sign = (d > 0) and 1 or -1
    end
end
local function classify(rec)
    local flips, n, amp_sum, pos, neg, big = 0, 0, 0, 0, 0, 0
    local prev = 0
    for k = 1, HIST do
        local i = ((rec.dh_i + k - 1) % HIST) + 1
        local d = rec.dh[i]
        if d then
            local ad = abs(d)
            if ad > 120 then
                big = big + 1
            elseif ad > 8 then
                n = n + 1
                amp_sum = amp_sum + ad
                if d > 0 then
                    pos = pos + 1
                else
                    neg = neg + 1
                end
                if prev ~= 0 and (d * prev) < 0 then
                    flips = flips + 1
                end
                prev = d
            end
        end
    end
    if big >= 2 then
        rec.aa_type = "Defensive"
    elseif n < 3 then
        rec.aa_type = "Static"
    elseif flips >= (n - 1) * 0.6 then
        rec.aa_type = "Jitter"
    elseif n >= 8 and (pos >= n * 0.85 or neg >= n * 0.85) then
        rec.aa_type = "Spin"
    else
        rec.aa_type = "Random"
    end
    rec.jit_amp = (n > 0) and (amp_sum / n) or 0
end
local function state_key_of(in_air, is_ducking, is_moving)
    if in_air then
        return "air"
    end
    if is_ducking then
        return "duck"
    end
    if is_moving then
        return "move"
    end
    return "stand"
end
local function bucket(off)
    return floor(off / 10 + 0.5)
end
function profiles.resetRageCache()
    last_rage_hc,last_rage_head_hc,last_rage_dmg,last_hb_gate,last_rage_prio_mode=nil,nil,nil,nil,nil
end
function profiles.resetPlistCache()
    for _,r in pairs(records) do
        r.p_force,r.p_off,r.p_baim,r.p_safe=nil,nil,nil,nil
        r.p_mdmg,r.p_prio,r.p_wl,r.p_fpitch,r.p_fpv=nil,nil,nil,nil,nil
    end
end
-- одно изменение из нового UI: cfg, меню игры и побочные эффекты
function profiles.set(key,value)
    cfg[key]=value
    local handle=profiles.ui[key]
    if handle then pcall(function() handle:set(value,true) end) end
    if key=="aa_enable" and not value then profiles.resetManual() pcall(aa.reset)
    elseif key=="rage_enable" and not value then pcall(rage.reset) profiles.resetRageCache()
    elseif key=="res_enable" and not value then
        profiles.holds={} pcall(plist.reset_all) profiles.resetPlistCache()
    elseif key=="rage_multipoint" then apply_multipoint()
    elseif key=="fl_enable" then profiles.tracks={}
    end
end
function profiles.targetGuard()
    if not cfg.tp_guard and not ad_slot then return nil,false end
    local ok,target=pcall(rage.get_target)
    if not ok or not target then return nil,false end
    local en=target.player
    local slot=target.slot or (en and entity.get_player_slot(en))
    if not en and slot and records[slot] then en=records[slot].ent end
    local t=cfg.fl_enable and cfg.tp_guard and cfg.lc_motion and profiles.tracks[en]
    local risk=t and cur_tick-t.tick<=1 and ((t.penalty or 0)>0 or
        (t.pauseLast and cur_tick-t.pauseLast<8))
    return slot,profiles.burst(en) or risk
end
local function update_custom_ragebot(lp, move_state, force_baim_hold, mdmg_ov)
    if not cfg.rage_enable then
        return
    end
    if caps.ov_dmg then
        local want_dmg = effective_min_dmg(mdmg_ov,nil,false)
        if last_rage_dmg ~= want_dmg then
            pcall(function()
                if want_dmg > 0 then
                    rage.override_min_damage(want_dmg)
                else
                    rage.override_min_damage(nil)
                end
            end)
            last_rage_dmg = want_dmg
        end
    end
    if cfg.rage_hb_gate and caps.ov_hb_dmg then
        local gate = effective_min_dmg(mdmg_ov,target_hp)
        if last_hb_gate ~= gate then
            pcall(function()
                for i = 1, #HITBOX_ALL do
                    rage.override_hitbox_min_damage(HITBOX_ALL[i], gate)
                end
            end)
            last_hb_gate = gate
        end
    end
    local want_hc = cfg.rage_hc_base
    local want_head_hc = cfg.rage_hc_head
    if is_nospread_srv then
        want_hc = 15
        want_head_hc = 15
    else
        local is_sniper = false
        local is_scout = false
        if caps.wep_active then
            local wep = weapon.get_active(lp)
            if wep and wep.name then
                local wn = string.lower(wep.name)
                if string.find(wn, "awp") or string.find(wn, "ssg") or string.find(wn, "scout") then
                    is_sniper = true
                    is_scout = (string.find(wn, "ssg") or string.find(wn, "scout")) and true or false
                    want_hc = clamp(want_hc + 8, 40, 98)
                    want_head_hc = clamp(want_head_hc + 6, 50, 99)
                elseif string.find(wn, "scar") or string.find(wn, "g3sg1") then
                    want_hc = clamp(want_hc + 2, 40, 96)
                end
            end
        end
        local lp_speed = caps.speed and (entity.get_player_speed(lp) or 0) or 0
        if move_state == "InAir" then
            want_hc = cfg.rage_hc_air
            want_head_hc = clamp(cfg.rage_hc_air + 10, 40, 97)
        elseif cfg.rage_zero_spread and lp_speed > 14 and move_state ~= "Crouching" then
            want_hc = clamp(want_hc + 10, 40, 98)
            want_head_hc = clamp(want_head_hc + 10, 50, 99)
        end
        local jump_scout = cfg.rage_jumpscout and move_state == "InAir"
        if jump_scout then
            local vy = 999
            pcall(function()
                local v = movement.get_velocity(lp)
                if v then
                    vy = math.abs(v.Y)
                end
            end)
            local inacc = caps.wep_inacc and (weapon.get_inaccuracy(lp) or 0) or 0
            local apex = (vy < 90)
            local base_lim = is_sniper and 0.014 or 0.030
            local clean_lim = base_lim * (0.5 + cfg.rage_air_loose / 100)
            local clean = (not caps.wep_inacc) or (inacc <= clean_lim)
            if clean then
                want_hc = apex and clamp(cfg.rage_hc_jump - 12, 18, 90) or clamp(cfg.rage_hc_jump - 4, 22, 92)
                want_head_hc = clamp(want_hc + 8, 28, 95)
            else
                want_hc = 99
                want_head_hc = 99
            end
        end
        if cfg.rage_zero_spread and caps.wep_inacc and not jump_scout then
            local inacc = weapon.get_inaccuracy(lp) or 0
            local sg = cfg.rage_spread_guard / 100
            local strict_lim = (is_sniper and 0.012 or 0.018) * sg
            local warn_lim = (is_sniper and 0.007 or 0.011) * sg
            if inacc > strict_lim then
                want_hc = 99
                want_head_hc = 99
            elseif inacc > warn_lim then
                want_hc = clamp(want_hc + 12, 40, 98)
                want_head_hc = clamp(want_head_hc + 12, 50, 99)
            end
        end
        if cfg.rage_zero_spread and spread_penalty > 0 and not jump_scout then
            want_hc = clamp(want_hc + spread_penalty, 40, 99)
            want_head_hc = clamp(want_head_hc + spread_penalty, 50, 99)
        end
        if cfg.rage_ping_comp and want_hc < 99 and not jump_scout then
            local cut = 0
            if ping_ms >= 110 then
                cut = clamp(floor((ping_ms - 100) / 12), 0, 8)
            end
            if cur_enemy_peeking then
                cut = cut + 4
            end
            if cur_closest_dist < 25 then
                cut = cut + 6
            end
            if cur_tick < aggro_until then
                cut = cut + clamp(2 + local_deaths * 2, 2, 8)
            end
            if cfg.lc_adapt and lc_extra > 0 then
                cut = cut + floor(lc_extra * cfg.lc_adapt_str / 100)
            end
            if spread_penalty > 0 then
                cut = floor(cut * 0.5)
            end
            cut = floor(math.min(cut, 24) * cfg.rage_ping_comp_str / 100)
            cur_ping_cut = cut
            if cut > 0 then
                want_hc = clamp(want_hc - cut, 40, 99)
                want_head_hc = clamp(want_head_hc - cut, 50, 99)
            end
        else
            cur_ping_cut = 0
        end
        if cfg.rage_close and cur_closest_dist < cfg.rage_close_dist then
            want_hc = math.min(want_hc, 45)
            want_head_hc = math.min(want_head_hc, 60)
        end
        if target_fd and want_hc < 99 and not jump_scout then
            want_hc = math.min(want_hc, 55)
            want_head_hc = math.min(want_head_hc, 65)
        end
        if
            cfg.rage_on_peek
            and peek_enemy_slot
            and cur_tick < peek_priority_until
            and want_hc < 99
            and not jump_scout
        then
            want_hc = math.min(want_hc, 55)
            want_head_hc = math.min(want_head_hc, 65)
        end
    end
    local currentSlot,unstable=profiles.targetGuard()
    if unstable then
        want_hc=math.max(want_hc,cfg.rage_hc_base)
        want_head_hc=math.max(want_head_hc,cfg.rage_hc_head)
        cur_ping_cut=0
    elseif cfg.rage_anti_dt and ad_slot and currentSlot==ad_slot and cur_tick < ad_until and want_hc < 99 then
        want_hc = math.min(want_hc, cfg.rage_ad_hc)
        want_head_hc = math.min(want_head_hc, clamp(cfg.rage_ad_hc + 10, 30, 90))
    end
    if force_shot then
        want_hc = cfg.rage_fs_hc
        want_head_hc = cfg.rage_fs_hc
    end
    if caps.ov_hc and last_rage_hc ~= want_hc then
        rage.override_hitchance(want_hc)
        last_rage_hc = want_hc
    end
    if caps.ov_hb_hc and last_rage_head_hc ~= want_head_hc then
        rage.override_hitbox_hitchance("head", want_head_hc)
        last_rage_head_hc = want_head_hc
    end
    if cfg.aa_onshot_flick and cfg.aa_preshot_flick and cfg.aa_enable then
        local okt, t = pcall(rage.get_target)
        if okt and t and type(t.hitchance) == "number" and type(t.damage) == "number" then
            local is_head = t.part_name and string.find(string.lower(tostring(t.part_name)), "head")
            local need_hc = is_head and want_head_hc or want_hc
            local need_dmg = effective_min_dmg(mdmg_ov,target_hp)
            if
                t.hitchance >= need_hc
                and t.damage >= need_dmg
                and cur_tick >= flick_main_until
                and (cur_tick - last_preflick_tick) >= 24
            then
                start_flick(6)
                last_preflick_tick = cur_tick
            end
        end
    end
    if caps.ov_hb_prio then
        local close = cfg.rage_close and cur_closest_dist < cfg.rage_close_dist
        local prio_mode = (force_baim_hold or close) and "body" or "head"
        if last_rage_prio_mode ~= prio_mode then
            if prio_mode == "body" then
                rage.override_hitbox_priority({ "pelvis", "chest", "head" })
            else
                rage.override_hitbox_priority({ "head", "chest", "pelvis" })
            end
            last_rage_prio_mode = prio_mode
        end
    end
end
local function meta_offset(rec, anim, max_d, fs, tick)
    if cfg.res_memory and rec.misses == 0 then
        local m = rec.mem[rec.state_key]
        if m and (tick - m.tick) < MEM_TTL then
            rec.src = "MEM"
            return clamp(m.off, -max_d, max_d)
        end
    end
    local vote = 0
    local lbyd, ds = 0, 0
    if anim then
        if anim.goal_feet_yaw and anim.eye_angles_y then
            lbyd = norm_yaw(anim.goal_feet_yaw - anim.eye_angles_y)
        end
        ds = anim.desync or 0
    end
    if abs(lbyd) > 18 then
        vote = vote + sign(lbyd) * 1.2
    end
    if abs(ds) > 15 then
        vote = vote - sign(ds) * 1.0
    end
    if fs ~= 0 then
        vote = vote + fs * 0.8
    end
    if rec.aa_type == "Jitter" then
        vote = vote - rec.last_sign * 1.5
    end
    vote = vote * rec.polarity
    rec.vote_sign = sign(vote)
    if vote == 0 and rec.misses == 0 and rec.aa_type == "Static" then
        rec.src = "NATIVE"
        return nil
    end
    local amp
    if rec.aa_type == "Jitter" then
        amp = clamp(floor(rec.jit_amp * 0.6), 30, max_d)
    elseif rec.aa_type == "Spin" or rec.aa_type == "Random" then
        amp = max_d
    elseif abs(lbyd) > 18 then
        amp = clamp(floor(abs(lbyd)), 25, max_d)
    elseif abs(ds) > 15 then
        amp = clamp(floor(abs(ds) * 0.94), 25, max_d)
    else
        amp = clamp(58, 25, max_d)
    end
    local s = (vote >= 0) and 1 or -1
    local half = floor(amp * 0.5)
    local cands = { s * amp, -s * amp, s * max_d, -s * max_d, s * half, -s * half, 0 }
    for i = 1, #cands do
        local c = cands[i]
        local exp = rec.bad[bucket(c)]
        if not exp or exp < tick then
            rec.src = (i == 1) and "VOTE" or ("BRUTE" .. i)
            return c
        end
    end
    rec.bad = {}
    rec.src = "RESET"
    return cands[1]
end
local function meta26_offset(rec, anim, max_d, fs, tick)
    if rec.aa_type == "Jitter" then
        local amp = clamp(floor(rec.jit_amp * 0.6), 30, max_d)
        if rec.misses >= 2 then
            amp = max_d
        end
        rec.jit_track = true
        rec.jit_track_amp = amp
        rec.src = (rec.jit_track_sign == 1) and "JIT" or "JIT-INV"
        return rec.jit_track_sign * -rec.last_sign * amp
    end
    if cfg.res_global_mem and rec.misses == 0 and not rec.mem[rec.state_key] then
        local g = global_mem[rec.aa_type .. "|" .. rec.state_key]
        if g and g.score >= 2 and not rec.bad[bucket(g.off)] then
            rec.src = "GLOBAL"
            return g.off
        end
    end
    return meta_offset(rec, anim, max_d, fs, tick)
end
local function meta27_offset(rec, anim, max_d, fs, tick)
    local off = meta26_offset(rec, anim, max_d, fs, tick)
    if off == nil or off == 0 then
        return off
    end
    local guessing = (rec.src == "RESET") or (string.sub(rec.src or "", 1, 5) == "BRUTE")
    if guessing and abs(rec.side_bias or 0) >= 2 then
        local want = (rec.side_bias > 0) and 1 or -1
        if sign(off) ~= want then
            off = -off
            rec.src = (rec.src or "?") .. "+BIAS"
        end
    end
    return off
end
local function laser_offset(rec, anim_desync, max_d, brute_tbl, fs, enemy_defensive)
    if enemy_defensive and rec.misses == 0 then
        return rec.last_valid_off
    elseif rec.locked_offset ~= false and rec.misses == 0 then
        return clamp(rec.locked_offset, -max_d, max_d)
    elseif rec.mirror_try ~= false and rec.misses == 1 then
        return clamp(rec.mirror_try, -max_d, max_d)
    elseif rec.misses > 0 then
        local raw_b = brute_tbl[((rec.stage - 1) % #brute_tbl) + 1] or 0
        local hint = (abs(anim_desync) > 15) and (anim_desync < 0 and -1 or 1) or fs
        return (hint < 0) and -raw_b or raw_b
    elseif rec.aa_type == "Jitter" then
        local amp = clamp(floor(rec.jit_amp * 0.60), 30, max_d)
        return -rec.last_sign * amp
    elseif rec.aa_type == "Spin" then
        return rec.last_sign * max_d
    elseif abs(anim_desync) > 15 then
        local est = clamp(floor(-anim_desync * 0.94), -max_d, max_d)
        if cfg.res_freestand and fs ~= 0 then
            return fs * abs(est)
        end
        return est
    end
    return nil
end
-- Each movement state owns a separate history. Confidence is a heuristic score.
function profiles.laser(rec,anim,limit,fs,tick,defensive)
    local key=rec.state_key
    rec.laser=rec.laser or {}
    local m=rec.laser[key]
    if not m or tick<m.time or tick-m.time>MEM_TTL then
        m={time=tick,fails=0,epoch=0}
        rec.laser[key]=m
    end
    rec.score=30
    if defensive then
        rec.src="DEF"
        return m.last and clamp(m.last,-limit,limit)
    end
    local yaw=anim and anim.eye_angles_y
    local ds=anim and anim.desync or 0
    local feet=yaw and anim.goal_feet_yaw and norm_yaw(anim.goal_feet_yaw-yaw) or 0
    local torso=yaw and anim.torso_yaw and norm_yaw(anim.torso_yaw-yaw) or 0
    local vote,weight=0,0
    if abs(ds)>8 then vote,weight=-sign(ds)*3,3 end
    if abs(feet)>8 and abs(feet)<=110 then vote,weight=vote+2*sign(feet),weight+2 end
    if abs(torso)>8 and abs(torso)<=110 then vote,weight=vote+sign(torso),weight+1 end
    if cfg.res_freestand and fs~=0 then vote,weight=vote+fs,weight+1 end
    local result
    if cfg.res_memory and m.hit and m.kind==rec.aa_type and m.fails==0 and tick-m.hitTick<320 and rec.aa_type~="Jitter" then
        rec.src,rec.score,result="MEM25",88,m.hit
    elseif rec.aa_type=="Jitter" and rec.cadence and rec.turn and tick-rec.turn<=math.min(16,rec.cadence*2) then
        local phase=(tick-rec.turn+1>=rec.cadence) and -1 or 1
        local amp=clamp(floor(rec.jit_amp*0.55+0.5),18,limit)
        result=-phase*rec.last_sign*amp
        rec.src,rec.score="JIT25",72
    elseif abs(vote)>0 then
        local amp=clamp(floor(math.max(abs(ds),math.min(abs(feet),limit)*0.75,22)),0,limit)
        result=sign(vote)*amp
        rec.src,rec.score="ANIM25",floor(30+7*weight+12*abs(vote)/weight)
    else
        rec.src="NATIVE"
    end
    if m.fails>0 then
        local stage=(m.fails-1)%4
        local base=m.bad or result or limit
        if stage==0 then result=base~=0 and -base or limit
        elseif stage==1 then result=limit
        elseif stage==2 then result=-limit
        else result=0 end
        if result==m.bad then result=(result==limit) and -limit or limit end
        rec.src,rec.score="ALT25",38
    end
    if result then result=clamp(result,-limit,limit) end
    m.last=result
    if profiles.status(rec.ent) then rec.score=rec.score-25 end
    return result
end
local function resolve_enemy(enemy, my_eye, force_baim_hold, mdmg_ov, do_4hz, tick)
    if not enemy or not entity.is_alive(enemy) then
        return
    end
    local slot = entity.get_player_slot(enemy)
    if not slot then
        return
    end
    local rec = get_record(slot)
    if rec.ent and rec.ent~=enemy and type(enemy)~="number" and type(rec.ent)~="number" then
        records[slot]=nil
        rec=get_record(slot)
    end
    classify(rec)
    local anim = entity.get_anim_state(enemy)
    local hp = entity.get_player_health(enemy)
    local in_air = not movement.is_grounded(enemy)
    local speed = caps.speed and (entity.get_player_speed(enemy) or 0) or 0
    local anim_desync = anim and (anim.desync or 0) or 0
    local is_ducking = anim and ((anim.duck_amount or 0) > 0.5) or false
    local enemy_defensive = (tick < rec.def_until)
    rec.dk_i = (rec.dk_i % FD_HIST) + 1
    rec.dk[rec.dk_i] = anim and (anim.duck_amount or 0) or 0
    local feet = entity.get_player_position(enemy)
    local head = safe_hitbox(enemy, "head")
    rec.hh[rec.dk_i] = (feet and head) and (head.Y - feet.Y) or nil
    if cfg.res_anti_fd and not in_air and speed < 20 then
        local sw = math.max(count_swings(rec.dk, rec.dk_i, 0.2), count_swings(rec.hh, rec.dk_i, 0.45))
        if sw >= 2 then
            if tick >= rec.fd_until then
                fd_name = player_name(enemy)
                log_msg(255, 120, 220, "FAKE DUCK: " .. fd_name .. " -> body + safe point + fast shot")
            end
            rec.fd_until = tick + 96
        end
    end
    local enemy_fd = cfg.res_anti_fd and (tick < rec.fd_until)
    local pitch = nil
    if caps.get_info then
        local okp, pinfo = pcall(entity.get_info, enemy)
        if okp and type(pinfo) == "table" and type(pinfo.pitch) == "number" then
            pitch = pinfo.pitch
        end
    end
    rec.ph[rec.dk_i] = pitch
    local want_fp = nil
    if cfg.res_pitch and tick >= rec.pf_block_until then
        local maxabs = 0
        for i = 1, FD_HIST do
            local v = rec.ph[i]
            if v and math.abs(v) > maxabs then
                maxabs = math.abs(v)
            end
        end
        local is_rad = (maxabs > 0 and maxabs <= 1.6)
        if pitch and count_swings(rec.ph, rec.dk_i, is_rad and 1.0 or 55) >= 2 then
            if tick >= rec.pf_until then
                log_msg(160, 200, 255, "PITCH FLICK: " .. player_name(enemy) .. " -> using his real pitch")
            end
            rec.pf_until = tick + 128
        end
        if tick < rec.pf_until then
            local pn, ps, nn, ns = 0, 0, 0, 0
            for i = 1, FD_HIST do
                local v = rec.ph[i]
                if v then
                    if v >= 0 then
                        pn, ps = pn + 1, ps + v
                    else
                        nn, ns = nn + 1, ns + v
                    end
                end
            end
            if pn > 0 and pn >= nn then
                want_fp = ps / pn
            elseif nn > 0 then
                want_fp = ns / nn
            end
            if want_fp and not is_rad then
                want_fp = floor(want_fp + 0.5)
            end
        end
    end
    local fp_on = (want_fp ~= nil)
    if rec.p_fpitch ~= fp_on then
        pcall(function()
            plist.set(enemy, "Force pitch", fp_on)
        end)
        rec.p_fpitch = fp_on
        if not fp_on then
            rec.p_fpv = nil
        end
    end
    if fp_on and rec.p_fpv ~= want_fp then
        pcall(function()
            plist.set(enemy, "Force pitch value", want_fp)
        end)
        rec.p_fpv = want_fp
    end
    if do_4hz and my_eye then
        if cfg.res_freestand then
            rec.fs_side = detect_enemy_freestand(my_eye, enemy)
        end
        if cfg.rage_enable and caps.get_dmg then
            local body_dmg, body_wb, body_walls = safe_damage_full(my_eye, enemy, "chest")
            local head_dmg, head_wb, head_walls = safe_damage_full(my_eye, enemy, "head")
            rec.is_lethal_body = (cfg.rage_lethal_baim and hp > 0 and body_dmg >= hp)
            rec.wb_weak = false
            rec.wb_best=math.max(head_dmg,body_dmg)
            rec.wb_wall=(head_dmg>=body_dmg and head_wb) or (body_dmg>=head_dmg and body_wb)
            rec.wb_walls=(head_dmg>=body_dmg and head_wb) and head_walls or body_walls
            rec.wb_tick=tick
        else
            rec.is_lethal_body = false
            rec.wb_tick=nil
            rec.wb_weak = false
        end
    end
    local fs = rec.fs_invert and -rec.fs_side or rec.fs_side
    local is_moving = (speed > 13 and not in_air and not is_ducking)
    local next_state=state_key_of(in_air,is_ducking,is_moving)
    if cfg.res_mode=="Laser v25" and (next_state~=rec.state_key or rec.lastMode~=cfg.res_mode) then
        local hist=rec.laser and rec.laser[next_state]
        rec.misses=(hist and tick-hist.time<=MEM_TTL) and hist.fails or 0
        rec.unknown_misses,rec.occ_misses=0,0
    end
    rec.lastMode=cfg.res_mode
    rec.state_key=next_state
    rec.ent = enemy
    rec.jit_track = false
    if cfg.res_enable then
        local max_desync = is_moving and 58 or 86
        local brute_tbl = is_ducking and BRUTE_CROUCH or (is_moving and BRUTE_MOVE or BRUTE_STAND)
        local offset = nil
        if cfg.res_mode == "Pure Bruteforce" then
            offset = brute_tbl[((rec.stage - 1) % #brute_tbl) + 1] or 0
            rec.src = "BRUTE"
        elseif cfg.res_mode == "Animstate Delta" then
            if abs(anim_desync) > 15 or rec.misses > 0 then
                local est = clamp(anim_desync, -max_desync, max_desync)
                offset = (rec.misses % 2 == 0) and -est or est
            end
            rec.src = "ANIM"
        elseif cfg.res_mode=="Laser v25" then
            offset=profiles.laser(rec,anim,max_desync,fs,tick,enemy_defensive)
        elseif cfg.res_mode == "Laser v24" then
            offset = laser_offset(rec, anim_desync, max_desync, brute_tbl, fs, enemy_defensive)
            rec.src = "LASER"
        else
            if enemy_defensive and rec.misses == 0 then
                offset = rec.last_valid_off
                rec.src = "DEF"
            elseif cfg.res_mode == "Meta v27" then
                offset = meta27_offset(rec, anim, max_desync, fs, tick)
            elseif cfg.res_mode == "Meta v26" then
                offset = meta26_offset(rec, anim, max_desync, fs, tick)
            else
                offset = meta_offset(rec, anim, max_desync, fs, tick)
            end
        end
        local want_force = (offset ~= nil)
        if want_force and not enemy_defensive then
            rec.last_valid_off = offset
        end
        if want_force and tick < rec.hedge_until then
            offset = -offset
        end
        if rec.p_force ~= want_force then
            plist.set(enemy, "Force body yaw", want_force)
            rec.p_force = want_force
        end
        if want_force and rec.p_off ~= offset then
            plist.set(enemy, "Override yaw offset", offset)
            rec.p_off = offset
        end
    elseif rec.p_force ~= false then
        plist.set(enemy, "Force body yaw", false)
        rec.p_force = false
    end
    do
        local src = rec.src or "-"
        local conf = 50
        if src == "MEM" then
            conf = 90
        elseif src == "GLOBAL" then
            conf = 80
        elseif src == "NATIVE" then
            conf = 70
        elseif string.sub(src, 1, 3) == "JIT" then
            conf = 75
        elseif src == "VOTE" then
            conf = 65
        elseif src == "DEF" then
            conf = 40
        elseif src == "RESET" then
            conf = 25
        elseif string.sub(src, 1, 5) == "BRUTE" then
            conf = 35
        end
        if rec.aa_type == "Random" or rec.aa_type == "Spin" then
            conf = conf - 20
        end
        if cfg.res_mode=="Laser v25" and cfg.res_enable then
            local m=rec.laser and rec.laser[rec.state_key]
            conf=(rec.score or 30)-math.min(25,(m and m.fails or 0)*7)-math.min(15,rec.unknown_misses*5)
        else
            conf = conf - rec.misses * 15
        end
        if ping_ms >= 140 and is_moving and src == "VOTE" then
            conf = conf - 10
        end
        rec.conf = clamp(conf, 0, 100)
    end
    local is_low_hp = (cfg.res_low_hp > 0 and hp > 0 and hp <= cfg.res_low_hp)
    local want_baim = force_baim_hold
        or rec.is_lethal_body
        or is_low_hp
        or enemy_defensive
        or enemy_fd
        or (rec.aa_type == "Defensive" and rec.unknown_misses >= 1)
        or (cfg.res_enable and rec.misses >= cfg.res_baim)
        or (rec.unknown_misses >= 2)
    local want_safe = cfg.res_safepoint
        and (
            (cfg.res_safe_air and in_air)
            or enemy_defensive
            or enemy_fd
            or (rec.misses >= 2)
            or (rec.occ_misses >= 1)
            or (rec.aa_type == "Random")
            or ((meta26_like() or cfg.res_mode=="Laser v25") and rec.conf < 35)
        )
    local baim_str = want_baim and "Force" or "-"
    if rec.p_baim ~= baim_str then
        plist.set(enemy, "Override prefer body aim", baim_str)
        rec.p_baim = baim_str
    end
    local safe_str = want_safe and "Force" or "-"
    if rec.p_safe ~= safe_str then
        plist.set(enemy, "Override safe point", safe_str)
        rec.p_safe = safe_str
    end
    if cfg.rage_enable then
        local threshold=effective_min_dmg(mdmg_ov,hp)
        local want_mdmg=threshold>0 and threshold or nil
        rec.wb_weak=cfg.rage_wb_filter and rec.wb_tick~=nil and tick>=rec.wb_tick
            and tick-rec.wb_tick<=16 and rec.wb_wall and rec.wb_best<threshold or false
        local want_wl = false
        if cfg.rage_strict_mdmg and not force_shot and want_mdmg and want_mdmg > 0 and my_eye then
            local hd = safe_damage(my_eye, enemy, "head")
            local bd = safe_damage(my_eye, enemy, "chest")
            local best = math.max(hd, bd)
            local close = cfg.rage_close and cur_closest_dist < cfg.rage_close_dist
            if best > 0 and best < want_mdmg and not close then
                if not rec.strict_since then
                    rec.strict_since = tick
                end
                want_wl = (tick - rec.strict_since) < cfg.rage_strict_hold
            else
                rec.strict_since = nil
            end
        else
            rec.strict_since = nil
        end
        if rec.wb_weak and rec.wb_best>0 and not force_shot then want_wl=true end
        if cfg.rage_antispray and tick < (rec.weak_bench_until or 0) then
            want_wl = true
        end
        rec.strict_hold = want_wl
        profiles.hold(enemy,"damage",want_wl)
        rec.p_wl=want_wl
        if rec.p_mdmg ~= want_mdmg then
            plist.set(enemy, "Override min damage", want_mdmg)
            rec.p_mdmg = want_mdmg
        end
        local want_prio = in_air
            or rec.is_lethal_body
            or enemy_fd
            or (cfg.rage_on_peek and slot == peek_enemy_slot and cur_tick < peek_priority_until)
            or (cfg.rage_anti_dt and slot == ad_slot and cur_tick < ad_until)
        if profiles.burst(enemy) then want_prio=false end
        if rec.p_prio ~= want_prio then
            plist.set(enemy, "High priority", want_prio)
            rec.p_prio = want_prio
        end
    else
        if rec.p_mdmg ~= nil then
            plist.set(enemy, "Override min damage", nil)
            rec.p_mdmg = nil
        end
        if rec.p_wl then
            profiles.hold(enemy,"damage",false)
            rec.p_wl = false
        end
        if rec.p_prio ~= false then
            plist.set(enemy, "High priority", false)
            rec.p_prio = false
        end
    end
end
-- Observations are local. Never substitute client position for server rewind data.
do
    local history={}
    local function output(line)
        if type(client.log)=="function" then client.log(line)
        elseif type(client.color_log)=="function" then client.color_log(90,210,255,line)
        else print(line) end
    end
    function profiles.dumpShots()
        if #history==0 then output("[LC] No completed shots") end
        for _,line in ipairs(history) do output(line) end
    end
    local function snapshot(shot,r)
        local en=r and r.ent
        local t=en and profiles.tracks[en]
        if not t then
            for _,candidate in ipairs(cached_enemies) do
                if entity.get_player_slot(candidate)==shot.slot then
                    t=profiles.tracks[candidate]
                    break
                end
            end
        end
        local data={label=player_name(shot.slot),dt=profiles.interval}
        shot.debug=data
        if not t or cur_tick-t.tick>1 or t.tick>cur_tick then return end
        data.track,data.pos,data.age=t,t.pos,cur_tick-t.tick
        data.path=t.path or 0
        local n,peak,jumps,gap=0,0,0,t.gap
        if t.samples then
            for _,p in pairs(t.samples) do
                local age=cur_tick-p.tick
                if age>=0 and age<32 then
                    n=n+1
                    if p.step>peak or (p.step==peak and age<(data.peakAge or 32)) then
                        peak,data.peakAge=p.step,age
                    end
                    if p.jump then jumps=jumps+1 end
                    gap=math.max(gap,p.gap)
                end
            end
        end
        if n>0 then
            data.window=string.format("pre=%d/32t peak=%.1fst@-%dt jumps=%d gap=%dt age=%dt",
                n,peak,data.peakAge,jumps,gap,data.age)
        end
    end
    local function result(id,shot,event,why)
        local data=shot and shot.debug
        local prefix="[LC] #"..tostring(id or "?").." "..event.." "..tostring(why or "")
        local line=prefix.." | no matching snapshot"
        if data then
            local moved="? path=?"
            local t=data.track
            if t and t.tick>shot.fire_tick and t.tick<=cur_tick and cur_tick-t.tick<=1 and t.path then
                local a,b=t.pos,data.pos
                moved=string.format("%.1fst",math.sqrt((a.X-b.X)^2+(a.Y-b.Y)^2+(a.Z-b.Z)^2))..string.format(" path=%.1fst",t.path-data.path)
            end
            local raw=string.lower(tostring(why or ""))
            local rewind=tonumber(string.match(raw,"rewind:%s*(%d+)t"))
            local ms=""
            if data.dt and rewind then ms=string.format(" rewind~%.0fms",rewind*data.dt*1000) end
            line=prefix..ms.." | "..tostring(data.label).." fire="..shot.fire_tick.." reply=+"..
                (cur_tick-shot.fire_tick).."t hcFire="..tostring(shot.hc or "?").." hcReply="..tostring(shot.replyHC or "?")..
                " hcSet="..tostring(shot.requested or "?").." "..tostring(shot.src)..
                " motion="..tostring(shot.motion or "-")..(shot.burst and " burst" or "")..(shot.paused and " HOLD" or "")..(shot.forced and " FORCE" or "").." guard="..tostring(shot.level).." sinceJump="..tostring(shot.sinceJump or "-").." | "..(data.window or "pre=?").." netMove="..moved
        end
        history[#history+1]=line
        if #history>10 then table.remove(history,1) end
        output(line)
    end
    function profiles.diag(fn,a,b,c,d)
        if not cfg.lc_debug then return end
        local ok,err=pcall(fn,a,b,c,d)
        if not ok and not profiles.debugError then
            profiles.debugError=true
            print("[LC] Debug error: "..tostring(err))
        end
    end
    profiles.snapshot,profiles.result=snapshot,result
end
function profiles.resetManual()
    manual_dir,cached_fs_side=nil,nil
    last_ml,last_mr,last_mb=false,false,false
    flick_pending,flick_until,flick_main_until=false,0,0
    reset_aa_cache()
end
function profiles.pollManual()
    local ml = ui_bind_left:get()
    local mr = ui_bind_right:get()
    local mb = ui_bind_back:get()
    local manual_changed = false
    if ml and not last_ml then
        profiles.toggle("Left")
        manual_changed = true
    elseif mr and not last_mr then
        profiles.toggle("Right")
        manual_changed = true
    elseif mb and not last_mb then
        profiles.toggle("Back")
        manual_changed = true
    end
    last_ml, last_mr, last_mb = ml, mr, mb
    return manual_changed
end
events.on_tick(function(tick)
    cur_tick = tick
    force_shot=(ui_bind_fshot:get() or profiles.touch.fshot) and true or false
    local changed=cfg.aa_enable and cur_local_alive and profiles.pollManual()
    if cfg.fl_enable or cfg.lc_debug then
        local ok,err=pcall(profiles.update,tick)
        if not ok then
            profiles.tracks={}
            if not profiles.warned then print("[cyan] Motion data: "..tostring(err)) profiles.warned=true end
        end
    end
    local okHold,errHold=pcall(profiles.syncHolds,tick)
    if not okHold then
        profiles.clearHolds()
        if not profiles.holdWarning then print("[LC] Hold error: "..tostring(errHold)) profiles.holdWarning=true end
    end
    if cfg.res_enable then
        for i = 1, #cached_enemies do
            local en = cached_enemies[i]
            if en and entity.is_alive(en) then
                pcall(sample_enemy, en, tick)
            end
        end
    end
    if cfg.res_enable and meta26_like() and hud_target_slot then
        local r = records[hud_target_slot]
        if r and r.jit_track and r.p_force and r.ent then
            local off = r.jit_track_sign * -r.last_sign * r.jit_track_amp
            if tick < r.hedge_until then
                off = -off
            end
            if r.p_off ~= off then
                pcall(plist.set, r.ent, "Override yaw offset", off)
                r.p_off = off
            end
        end
    end
    if tick % 32 == 0 then
        local timeout = 64 + ping_ticks * 3
        for id, shot in pairs(active_shots) do
            if shot.fire_tick and (tick - shot.fire_tick) > timeout then
                profiles.diag(profiles.result,id,shot,"TIMEOUT","")
                active_shots[id] = nil
                log_msg(
                    255,
                    160,
                    60,
                    string.format(
                        "LOST SHOT at %s (%s) | no hit/miss from server | hc: %s%% | ping %dms",
                        player_name(shot.slot),
                        tostring(shot.aimed or "?"),
                        tostring(shot.hc or "?"),
                        ping_ms
                    )
                )
            end
        end
    end
    if tick % 2 ~= 0 and not changed then
        return
    end
    local lp = entity.get_local_player()
    if not lp or not entity.is_alive(lp) then
        cur_local_alive = false
        cur_def_active = false
        cur_crouch_tank = false
        if aa_init_done then
            aa.reset()
            reset_aa_cache()
        end
        last_local_hp = 100
        cached_closest = nil
        cached_second = nil
        is_crossfire = false
        crossfire_yaw = nil
        return
    end
    cur_local_alive = true
    local move_state = movement.get_state(lp) or "Standing"
    if move_state~=cur_move_state or profiles.lastAA~=cfg.aa_preset then
        profiles.lastAA=cfg.aa_preset
        dj_next,dw_next=0,0
        cached_fs_side=nil
    end
    cur_move_state = move_state
    cached_fbaim_down = ui_bind_fbaim:get() or profiles.touch.fbaim
    cached_mdmg_ov = ui_bind_mdmg:get() or profiles.touch.mdmg
    if ui_bind_dump:get() then
        if not dump_held then
            dump_held = true
            pcall(dump_cfg)
        end
    else
        dump_held = false
    end
    if tick%2==0 then update_custom_ragebot(lp, move_state, cached_fbaim_down, cached_mdmg_ov) end
    if tick % 4 ~= 0 and not changed then
        return
    end
    local my_pos = entity.get_player_position(lp)
    if not my_pos then
        return
    end
    local my_eye = my_pos + VEC_HEAD_UP
    local do_8hz = (tick % 8 == 0)
    local do_4hz = (tick % 16 == 0)
    local profile = PRESET_PROFILE[cfg.aa_preset] or PRESET_PROFILE["Meta Delay Jitter"]
    if cfg.warn_behind then
        local cam = get_cam_yaw_deg()
        local max_sq = cfg.warn_behind_dist * cfg.warn_behind_dist
        local best_sq, best_en = 1e12, nil
        for i = 1, #cached_enemies do
            local en = cached_enemies[i]
            if en and entity.is_alive(en) then
                local ep = entity.get_player_position(en)
                if ep then
                    local dx, dz = ep.X - my_pos.X, ep.Z - my_pos.Z
                    local dsq = dx * dx + dz * dz
                    if dsq < max_sq and dsq < best_sq then
                        local rel = norm_yaw(deg(atan2(-dx, -dz)) - cam)
                        if abs(rel) > cfg.warn_behind_ang then
                            local hd = safe_hitbox(en, "head")
                            if hd and trace.line(my_eye, hd) >= 0.9 then
                                best_sq, best_en = dsq, en
                            end
                        end
                    end
                end
            end
        end
        if best_en then
            local slot = entity.get_player_slot(best_en)
            behind_name = player_name(best_en)
            behind_dist = math.sqrt(best_sq)
            if tick >= behind_until and cfg.warn_behind_snd and (tick - behind_last_snd) > 96 then
                pcall(function()
                    sounds.play("bell", 1.0, 1.0)
                end)
                behind_last_snd = tick
            end
            if tick >= behind_until or behind_last_slot ~= slot then
                log_msg(
                    255,
                    90,
                    90,
                    string.format("BEHIND: %s sees you (%dm)", behind_name, floor(behind_dist * 0.28))
                )
            end
            behind_last_slot = slot
            behind_until = tick + 24
        end
    end
    if tick % 32 == 0 and caps.latency then
        local lat = client.latency() or 0
        ping_ms = floor(lat * 1000)
        ping_ticks = clamp(floor(lat * 64 + 0.5), 0, 22)
        if cfg.aa_high_ping_opt and ping_ms >= 140 then
            pred_ticks = clamp(ping_ticks + 6, 10, 24)
        else
            pred_ticks = clamp(ping_ticks + 4, 6, 20)
        end
    end
    if tick % 128 == 0 and caps.srv_info then
        local srv = client.get_server_info()
        is_nospread_srv = (srv and srv.nospread == true) or false
    end
    if do_4hz and cfg.aa_auto_dt then
        ensure_dt_on()
    end
    if do_4hz then
        local enemies = entity.get_enemies() or {}
        cached_enemies = enemies
        local best_en, second_en = nil, nil
        local best_dsq, second_dsq = 1e12, 1e12
        for i = 1, #enemies do
            local enemy = enemies[i]
            if entity.is_alive(enemy) then
                local pos = entity.get_player_position(enemy)
                if pos then
                    local dx = pos.X - my_pos.X
                    local dy = pos.Y - my_pos.Y
                    local dz = pos.Z - my_pos.Z
                    local dsq = dx * dx + dy * dy + dz * dz
                    if dsq < best_dsq then
                        second_dsq, second_en = best_dsq, best_en
                        best_dsq, best_en = dsq, enemy
                    elseif dsq < second_dsq then
                        second_dsq, second_en = dsq, enemy
                    end
                end
            end
        end
        cached_closest = best_en
        cached_second = second_en
        cur_closest_dist = best_en and math.sqrt(best_dsq) or 9999
        zeus_threat = nil
        if caps.wep_name then
            local zbest = 1600
            for i = 1, #enemies do
                local en = enemies[i]
                if entity.is_alive(en) then
                    local okw, wn = pcall(entity.get_player_weapon_name, en)
                    wn = okw and wn and string.lower(tostring(wn)) or ""
                    if string.find(wn, "zeus") or string.find(wn, "taser") then
                        local pos = entity.get_player_position(en)
                        if pos then
                            local dx, dy, dz = pos.X - my_pos.X, pos.Y - my_pos.Y, pos.Z - my_pos.Z
                            local dsq = dx * dx + dy * dy + dz * dz
                            if dsq < zbest then
                                zbest = dsq
                                zeus_threat = {
                                    name = player_name(en),
                                    dist = floor(math.sqrt(dsq)),
                                    slot = entity.get_player_slot(en),
                                }
                            end
                        end
                    end
                end
            end
        end
        if zeus_threat and zeus_threat.slot ~= zeus_alert_slot then
            zeus_alert_slot = zeus_threat.slot
            pcall(function()
                sounds.play("zap", 1.0, 1.0)
            end)
            pcall(function()
                notify("ZEUS!", zeus_threat.name .. " is coming with a Zeus", 2, false)
            end)
        elseif not zeus_threat then
            zeus_alert_slot = nil
        end
        is_crossfire = false
        crossfire_yaw = nil
        if best_en and second_en and second_dsq < 14400 then
            local p1 = entity.get_player_position(best_en)
            local p2 = entity.get_player_position(second_en)
            if p1 and p2 then
                local y1 = deg(atan2(-(p1.X - my_pos.X), -(p1.Z - my_pos.Z)))
                local y2 = deg(atan2(-(p2.X - my_pos.X), -(p2.Z - my_pos.Z)))
                local diff = norm_yaw(y2 - y1)
                local adiff = abs(diff)
                if adiff >= 35 and adiff <= 145 then
                    is_crossfire = true
                    crossfire_yaw = norm_yaw(y1 + diff * 0.5)
                end
            end
        end
    end
    if cfg.rage_on_peek then
        for i = 1, #cached_enemies do
            local en = cached_enemies[i]
            if en and entity.is_alive(en) then
                local eslot = entity.get_player_slot(en)
                if eslot then
                    local en_head = safe_hitbox(en, "head")
                    local vis_now = (en_head ~= nil) and (trace.line(my_eye, en_head) >= 0.9)
                    local pv = peek_vis[eslot]
                    if not pv then
                        pv = { was_vis = vis_now, became_vis_tick = 0 }
                        peek_vis[eslot] = pv
                    elseif vis_now and not pv.was_vis then
                        pv.became_vis_tick = tick
                        peek_priority_until = tick + 16
                        peek_enemy_slot = eslot
                        log_msg(255, 200, 80, "ON-PEEK: " .. player_name(en) .. " stepped out")
                    end
                    pv.was_vis = vis_now
                end
            end
        end
        if cur_tick >= peek_priority_until then
            peek_enemy_slot = nil
        end
    end
    if cfg.rage_anti_dt then
        local jump = cfg.rage_ad_jump * 0.1
        for i = 1, #cached_enemies do
            local en = cached_enemies[i]
            if en and entity.is_alive(en) then
                local eslot = entity.get_player_slot(en)
                local ep = eslot and entity.get_player_position(en) or nil
                if ep then
                    local pr = ad_prev[eslot]
                    if pr and tick > pr.t and (tick - pr.t) <= 8 then
                        local dx, dz = ep.X - pr.x, ep.Z - pr.z
                        local per_tick = math.sqrt(dx * dx + dz * dz) / (tick - pr.t)
                        local dsq = (ep.X - my_pos.X) ^ 2 + (ep.Z - my_pos.Z) ^ 2
                        if per_tick > jump and dsq < 250 * 250 then
                            ad_until = tick + 26
                            ad_slot = eslot
                            local rec = records[eslot]
                            if rec then
                                rec.def_until = math.max(rec.def_until, tick + 12)
                            end
                            if tick - ad_last_log > (cfg.lc_debug and 128 or 32) then
                                log_msg(210, 100, 255, "ANTI-DT: " .. player_name(en) .. " teleport-peek")
                                ad_last_log = tick
                            end
                        end
                    end
                    if pr then
                        pr.x, pr.z, pr.t = ep.X, ep.Z, tick
                    else
                        ad_prev[eslot] = { x = ep.X, z = ep.Z, t = tick }
                    end
                end
            end
        end
        if tick >= ad_until then
            ad_slot = nil
        end
    end
    local cur_t = rage.get_target()
    has_rage_target = (cur_t ~= nil)
    local rage_en = cur_t and (cur_t.player or cur_t.slot) or nil
    if type(rage_en)=="number" then
        for _,en in ipairs(cached_enemies) do
            if entity.get_player_slot(en)==rage_en then rage_en=en break end
        end
    end
    target_hp = 0
    target_fd = false
    if rage_en then
        local okh, thp = pcall(entity.get_player_health, rage_en)
        if okh and type(thp) == "number" then
            target_hp = thp
        end
        local okslot, tslot = pcall(entity.get_player_slot, rage_en)
        local tr = (okslot and tslot) and records[tslot] or nil
        target_fd = (cfg.res_anti_fd and tr ~= nil and tick < tr.fd_until) or false
    end
    hud_target_slot = rage_en and entity.get_player_slot(rage_en) or nil
    if rage_en then
        local ok, err = pcall(resolve_enemy, rage_en, my_eye, cached_fbaim_down, cached_mdmg_ov, do_4hz, tick)
        if not ok then
            log_msg(255, 150, 50, "resolver error: " .. tostring(err))
        end
    end
    if (cfg.performance and do_4hz) or (not cfg.performance and do_8hz) then
        for i = 1, #cached_enemies do
            local en = cached_enemies[i]
            if en and en ~= rage_en and entity.is_alive(en) then
                pcall(resolve_enemy, en, my_eye, cached_fbaim_down, cached_mdmg_ov, do_4hz, tick)
            end
        end
    end
    if not cfg.aa_enable then
        if aa_init_done then reset_aa_cache() end
        return
    end
    local cur_hp = entity.get_player_health(lp)
    if cfg.aa_antibf and cur_hp < last_local_hp and cur_hp > 0 then
        local step=1
        if cfg.aa_preset=="Meta v28" then
            step=rand(1,#ANTIBF_OFFSETS-1)
            dw_next=0
        end
        antibf_phase = ((antibf_phase-1+step) % #ANTIBF_OFFSETS) + 1
        antibf_until_tick = tick + 192
        if not manual_dir then
            dj_side = -dj_side
            dj_next = 0
        end
        if cfg.aa_lc_break and caps.teleport then
            aa.force_teleport()
        elseif caps.unchoke then
            aa.unchoke()
        end
    end
    last_local_hp = cur_hp
    cur_antibf_off = (tick < antibf_until_tick) and ANTIBF_OFFSETS[antibf_phase] or 0
    local choking = aa.is_fake_lag_choking()
    if not choking then
        packet_step = packet_step + 1
    end
    was_choking = choking
    if cfg.aa_lc_break and choking and caps.teleport and (tick - last_lc_break_tick) >= 10 then
        local c_ticks = caps.choke_ticks and (globals.choke_ticks() or 0) or 0
        local hi = (cfg.aa_high_ping_opt and ping_ms >= 140)
        local tp_thresh = hi and 7 or 10
        local do_tp = (move_state == "InAir") or (move_state == "Running" and c_ticks >= tp_thresh)
        if cfg.aa_lc_break_aggr and hi and move_state == "Standing" and c_ticks >= (tp_thresh + 2) then
            do_tp = true
        end
        if do_tp then
            aa.force_teleport()
            last_lc_break_tick = tick
        end
    end
    local flip = (packet_step % 2 == 0)
    local p8 = (packet_step % 8) + 1
    local is_shifting = caps.dt_shift and rage.is_double_tap_shifting() or false
    local is_charged = caps.dt_chg and rage.is_double_tap_charged() or false
    local is_crouch_tank = (cfg.aa_crouch_tank and move_state == "Crouching")
    cur_crouch_tank = is_crouch_tank
    local aa_info = (do_8hz or (cfg.aa_defensive and not cfg.performance)) and aa.get_info() or nil
    if do_8hz then
        profiles.angles=nil
        if cfg.angle_hud and aa_info and aa_info.real_yaw and aa_info.fake_yaw then
            profiles.angles=string.format("REAL %.0f  FAKE %.0f  DELTA %.0f",aa_info.real_yaw,aa_info.fake_yaw,
                abs(norm_yaw(aa_info.real_yaw-aa_info.fake_yaw)))
        end
    end
    local server_head = aa_info and aa_info.server_head_pos or nil
    local def_active = false
    if cfg.aa_defensive then
        if is_shifting then
            def_active = true
        elseif
            do_8hz
            and is_charged
            and (tick - last_defensive_tick) >= 10
            and caps.shift_ticks
            and not has_rage_target
            and cur_closest_dist >= cfg.rage_close_dist
        then
            local should_shift = false
            if cfg.aa_def_mode == "Always" then
                should_shift = (move_state ~= "Standing") or (cached_closest ~= nil)
            elseif cfg.aa_def_mode == "Air Only" then
                should_shift = (move_state == "InAir")
            else
                if move_state == "InAir" then
                    should_shift = true
                else
                    local head_pos = server_head or my_eye
                    local trace_thresh = (cfg.aa_high_ping_opt and ping_ms >= 140) and 0.78 or 0.85
                    if cached_closest then
                        local e1 = caps.predict and safe_predict(cached_closest, pred_ticks)
                        local eye1 = e1 and (e1 + VEC_HEAD_UP) or safe_hitbox(cached_closest, "head")
                        if head_pos and eye1 and trace.line(head_pos, eye1) >= trace_thresh then
                            should_shift = true
                        end
                    end
                    if not should_shift and cached_second then
                        local e2 = caps.predict and safe_predict(cached_second, pred_ticks)
                        local eye2 = e2 and (e2 + VEC_HEAD_UP) or safe_hitbox(cached_second, "head")
                        if head_pos and eye2 and trace.line(head_pos, eye2) >= trace_thresh then
                            should_shift = true
                        end
                    end
                end
            end
            if should_shift then
                if rage.shift_ticks(profiles.setting("shift",cfg.aa_def_ticks), false) then
                    last_defensive_tick = tick
                    def_active = true
                end
            end
        end
    end
    if cfg.aa_def_mode=="Air Only" and move_state~="InAir" then def_active=false end
    cur_def_active = def_active
    local cam_yaw = get_cam_yaw_deg()
    local want_pitch = cfg.aa_pitch
    local want_fpitch = "Down"
    local want_fp_ang = 0
    if def_active then
        want_pitch = flip and 89 or -89
        want_fpitch = flip and -70 or 70
        want_fp_ang = flip and 20 or -20
    elseif is_crouch_tank then
        want_fp_ang = FAKE_PITCH_8[p8]
    elseif move_state == "Running" then
        want_fp_ang = flip and 14 or -14
    end
    if
        (cfg.aa_preset == "Meta v27" or cfg.aa_preset == "Static Meta")
        and not def_active
        and not is_crouch_tank
    then
        want_fp_ang = FAKE_PITCH_8[p8]
    end
    if cfg.aa_onshot_flick and cfg.aa_flick_mode == "Pitch Up" and tick < flick_main_until then
        want_pitch = "Up"
    end
    if last_aa_pitch ~= want_pitch then
        aa.override_pitch(want_pitch)
        last_aa_pitch = want_pitch
    end
    if caps.fake_pitch and last_aa_fpitch ~= want_fpitch then
        aa.override_fake_pitch(want_fpitch)
        last_aa_fpitch = want_fpitch
    end
    if caps.fp_angle and last_aa_fp_ang ~= want_fp_ang then
        aa.override_fake_pitch_angle(want_fp_ang)
        last_aa_fp_ang = want_fp_ang
    end
    local base_yaw = 180
    if manual_dir == "Left" then
        base_yaw = 90
    elseif manual_dir == "Right" then
        base_yaw = -90
    elseif manual_dir == "Back" then
        base_yaw = 180
    elseif cfg.aa_targets and is_crossfire and crossfire_yaw then
        base_yaw = floor(norm_yaw(crossfire_yaw - cam_yaw + 180) * 0.25 + 0.5) * 4
    elseif cfg.aa_targets and cached_closest then
        local en_pos = entity.get_player_position(cached_closest)
        if en_pos then
            local world_yaw = deg(atan2(-(en_pos.X - my_pos.X), -(en_pos.Z - my_pos.Z)))
            base_yaw = floor(norm_yaw(world_yaw - cam_yaw + 180) * 0.25 + 0.5) * 4
        end
    end
    if do_4hz then
        if cfg.aa_freestand and manual_dir == nil and not is_crossfire and cached_closest then
            local ok_fs, side =
                pcall(compute_freestand_dual, my_pos, server_head, cached_closest, cam_yaw, pred_ticks)
            if ok_fs then cached_fs_side=side else cached_fs_side=nil end
        else
            cached_fs_side = nil
        end
    end
    local inv = ui_bind_invert:get()
    -- Manual selects camera-relative yaw. Keep the preset's inverter cycle.
    if manual_dir and (cfg.aa_preset=="Static" or cfg.aa_preset=="Static Meta") then
        if manual_dir=="Left" then inv=false elseif manual_dir=="Right" then inv=true end
    elseif not manual_dir and is_crossfire then
        inv = (cur_jitter_sign > 0)
    elseif cfg.aa_freestand and manual_dir==nil and cached_fs_side ~= nil then
        inv = cached_fs_side
    else
        local fl = profile.flip
        if fl == "jitter" then
            inv = (cur_jitter_sign > 0)
            if ui_bind_invert:get() then
                inv = not inv
            end
        elseif fl == "rand" then
            if tick >= rs_next then
                rs_side = -rs_side
                rs_next = tick + cfg.aa_v27_flip + 4 * rand(0, 2)
            end
            inv = (rs_side > 0)
            if ui_bind_invert:get() then
                inv = not inv
            end
        elseif fl == "fast" then
            inv = (floor(tick / 4) % 2 == 0)
            if ui_bind_invert:get() then
                inv = not inv
            end
        elseif fl == "slow" then
            inv = (floor(tick / 32) % 2 == 0)
            if ui_bind_invert:get() then
                inv = not inv
            end
        else
            if cfg.aa_sync_inv and cfg.aa_preset ~= "Static" then
                inv = (cur_jitter_sign > 0)
                if ui_bind_invert:get() then
                    inv = not inv
                end
            end
        end
    end
    if not manual_dir and tick < antibf_until_tick and (antibf_phase % 2 == 0) then
        inv = not inv
    end
    if not manual_dir and cfg.aa_onshot_flick and cfg.aa_flick_mode == "Yaw" and tick < flick_main_until then
        inv = (flick_side > 0)
    end
    if not aa_init_done then
        -- One camera-relative yaw source. Never stack a native manual turn on it.
        if caps.set_manual then pcall(aa.set_manual,nil) end
        aa.override_yaw_modifier(native_64hz_yaw_mod)
        aa.override_body_yaw(true)
        aa_init_done = true
    end
    if (changed or last_aa_yaw==nil) and type(aa.override_yaw_offset)=="function" then
        aa.override_yaw_offset(0,manual_dir==nil)
    end
    if last_aa_yaw ~= base_yaw then
        aa.override_yaw(base_yaw, "camera")
        last_aa_yaw = base_yaw
    end
    if last_aa_inv ~= inv then
        aa.override_inverter(inv)
        last_aa_inv = inv
    end
    local state_desync = cfg.aa_desync
    if not manual_dir and (def_active or is_crouch_tank) then
        state_desync = 86
    else
        state_desync = clamp(floor(cfg.aa_desync * profile.desync + 0.5), 0, 86)
        if profile.width_jitter then
            if tick >= dw_next then
                dw_val = rand(cfg.aa_v27_mindesync, 86)
                dw_next = tick + 4 + 4 * rand(0, 2)
            end
            state_desync = dw_val
        end
        if profile.force86 then
            state_desync = 86
        end
    end
    if cfg.aa_preset=="Meta v28" then
        local limit=math.min(cfg.aa_desync,profiles.setting("width",86))
        if tick>=dw_next then
            dw_val=rand(math.max(0,limit-12),limit)
            dw_next=tick+next_delay()*2
        end
        state_desync=(not manual_dir and (def_active or tick<antibf_until_tick)) and limit or math.min(dw_val,limit)
    end
    if last_aa_dlim ~= state_desync then
        aa.override_desync_limits(state_desync, state_desync)
        last_aa_dlim = state_desync
    end
    if cfg.aa_opposite_fake and caps.ov_desync then
        local real_ang = inv and -state_desync or state_desync
        local fake_ang = inv and state_desync or -state_desync
        if last_aa_real ~= real_ang or last_aa_fake ~= fake_ang then
            aa.override_desync(real_ang, fake_ang)
            last_aa_real = real_ang
            last_aa_fake = fake_ang
        end
    end
    if caps.ext_en and caps.ext_val then
        local active_roll = is_crouch_tank and cfg.aa_crouch_roll or cfg.aa_roll
        local want_roll_en = (active_roll > 0 and move_state ~= "InAir")
        if last_aa_roll_en ~= want_roll_en then
            aa.override_extended_angles_enabled(want_roll_en)
            last_aa_roll_en = want_roll_en
        end
        if want_roll_en then
            local want_roll = inv and active_roll or -active_roll
            if last_aa_roll ~= want_roll then
                aa.override_extended_angles(want_roll)
                last_aa_roll = want_roll
            end
        end
    end
    local enemy_peeking = false
    cur_enemy_peeking = false
    if cfg.aa_pre_unchoke and caps.predict then
        local my_fut = safe_predict(lp, pred_ticks)
        local my_fut_eye = my_fut and (my_fut + VEC_HEAD_UP) or my_eye
        local p_thresh = (cfg.aa_high_ping_opt and ping_ms >= 140) and 0.80 or 0.85
        local function sees(enemy)
            if not enemy then
                return false
            end
            local ep = safe_predict(enemy, pred_ticks)
            local eye = ep and (ep + VEC_HEAD_UP) or safe_hitbox(enemy, "head")
            if not eye then
                return false
            end
            return trace.line(my_eye, eye) >= p_thresh or trace.line(my_fut_eye, eye) >= p_thresh
        end
        if sees(cached_closest) or sees(cached_second) then
            enemy_peeking = true
            cur_enemy_peeking = true
        end
    end
    local moving_peek = (move_state == "Running" or move_state == "InAir")
    local ab_allowed = cfg.aa_peek_mode == "Anti-Backtrack"
        and moving_peek
        and not has_rage_target
        and cur_closest_dist >= cfg.aa_ab_min_dist
    if not enemy_peeking then
        ab_fired = false
    elseif ab_allowed and not ab_fired then
        local c_ticks = caps.choke_ticks and (globals.choke_ticks() or 0) or 0
        if caps.teleport and c_ticks >= 6 then
            aa.force_teleport()
            last_lc_break_tick = tick
            ab_fired = true
        end
    elseif choking and caps.unchoke then
        aa.unchoke()
    end
    local ab_building = enemy_peeking and ab_allowed and not ab_fired
    local peek_fast = (cfg.rage_on_peek and cur_tick < peek_priority_until)
    local want_fl_en = ab_building or ((cfg.aa_fakelag > 0) and not enemy_peeking and not peek_fast)
    if last_aa_fl_en ~= want_fl_en then
        aa.override_fake_lag(want_fl_en)
        last_aa_fl_en = want_fl_en
    end
    if want_fl_en then
        local target_fl = cfg.aa_fakelag
        if ab_building then
            target_fl = 14
        elseif cfg.aa_adaptive_fl then
            local since_fire = cur_tick - last_fire_tick
            if since_fire < 32 and has_rage_target then
                target_fl = clamp(target_fl - 5, 1, 4)
            elseif not has_rage_target and move_state == "Running" then
                target_fl = clamp(target_fl + 3, 8, 14)
            elseif move_state == "Standing" then
                target_fl = clamp(target_fl - 1, 4, 10)
            end
            if cfg.aa_high_ping_opt and ping_ms >= 140 then
                target_fl = clamp(target_fl, 1, 7)
            end
        else
            if cfg.aa_high_ping_opt and ping_ms >= 140 then
                target_fl = (move_state == "Standing") and clamp(target_fl, 1, 5) or clamp(target_fl, 1, 7)
            elseif move_state == "Standing" then
                target_fl = clamp(target_fl - 2, 6, 14)
            end
        end
        if last_aa_fl ~= target_fl then
            aa.override_fake_lag_limit(target_fl)
            aa.override_fake_lag_variability(ab_building and 0 or 15)
            last_aa_fl = target_fl
        end
    end
end)
client.set_event_callback("paint", function()
    render.clear()
    if cfg.fl_enable and cfg.fl_label and cfg.show_ind and cur_local_alive then
        for en,t in pairs(profiles.tracks) do
            local label=profiles.status(en)
            if profiles.holds[en] and profiles.holds[en].motion then label="TP HOLD "..tostring(math.max(0,(t.waitUntil or cur_tick)-cur_tick)).."t" end
            if label then
                local x,y,visible=render.world_to_screen(t.pos+VEC_HEAD_UP)
                if visible and x and y then
                    render.text(x,y-16,label,label=="TP" and color(255,135,80) or color(78,215,255),13,true,true,0)
                end
            end
        end
    end
    if cfg.warn_behind and cur_local_alive and cur_tick < behind_until then
        local sw, sh = render.screen_size()
        local blink = (floor(cur_tick / 8) % 2 == 0)
        local col = blink and color(255, 50, 50) or color(255, 200, 60)
        render.text(sw / 2, sh * 0.18, "ENEMY BEHIND!", col, 26, true, true, 0)
        render.text(
            sw / 2,
            sh * 0.18 + 30,
            string.format("%s  [%dm]", behind_name, floor(behind_dist * 0.28)),
            color(255, 255, 255),
            17,
            true,
            true,
            0
        )
    end
    if cfg.esp_enable and cur_local_alive then
        local lp = entity.get_local_player()
        local me = lp and entity.get_player_position(lp)
        for _, en in ipairs(me and cached_enemies or {}) do
            local pos = entity.is_alive(en) and entity.get_player_position(en)
            local dist = pos and (pos - me).Magnitude
            if pos and dist <= cfg.esp_max_dist then
                local x, y, visible = render.world_to_screen(pos + VEC_HEAD_UP)
                if visible and x and y then
                    local parts = {}
                    if cfg.esp_name then table.insert(parts, player_name(en)) end
                    if cfg.esp_hp then table.insert(parts, tostring(entity.get_player_health(en)) .. " HP") end
                    if cfg.esp_dist then table.insert(parts, floor(dist) .. "st") end
                    render.text(x, y - 32, table.concat(parts, "  "), color(255, 80, 96), 13, true, true, 0)
                    local r = cfg.esp_info and records[entity.get_player_slot(en)]
                    if r then
                        render.text(x, y - 46, r.aa_type .. " [" .. tostring(r.src) .. "]", color(190, 190, 200), 11, true, true, 0)
                    end
                end
            end
        end
    end
    if not cfg.show_ind or not cur_local_alive then
        return
    end
    local _, h = render.screen_size()
    local x = 18
    local y = math.max(10,h - 295)
    local step = 18
    local function draw_ind(txt, col)
        render.text(x, y, txt, col, 15, true, false, 0)
        y = y + step
    end
    if cfg.aa_enable and cfg.angle_hud and profiles.angles then draw_ind(profiles.angles,color(144,210,255)) end
    draw_ind("TORETTO YAW v5", color(0, 230, 255))
    draw_ind("BUILD FOR: " .. BUILD_FOR, color(255, 70, 70))
    draw_ind("AA: " .. string.upper(cfg.aa_preset), color(200, 200, 210))
    if cfg.res_enable and hud_target_slot and records[hud_target_slot] then
        local r = records[hud_target_slot]
        local off = (r.p_force and r.p_off) and (tostring(r.p_off) .. "°") or "native"
        draw_ind(
            string.format(
                "RES: %s %s [%s] M:%d C:%d",
                string.upper(r.aa_type),
                off,
                r.src,
                r.misses,
                r.conf or 0
            ),
            color(120, 255, 180)
        )
    end
    if cfg.rage_enable then
        if cached_mdmg_ov then
            draw_ind(string.format("DMG: %d [OV]", cfg.rage_ov_dmg), color(80, 255, 120))
        elseif cfg.rage_base_dmg > 0 then
            draw_ind(string.format("DMG: %d", cfg.rage_base_dmg), color(220, 220, 225))
        else
            draw_ind("DMG: MENU", color(160, 160, 170))
        end
    end
    if cur_ping_cut > 0 then
        draw_ind(string.format("PING COMP -%d%%", cur_ping_cut), color(255, 120, 200))
    end
    if zeus_threat then
        draw_ind(string.format("ZEUS: %s %dst", zeus_threat.name, zeus_threat.dist), color(255, 60, 60))
    end
    if cfg.aa_enable and manual_dir ~= nil then
        draw_ind("MANUAL: " .. string.upper(manual_dir), color(255, 210, 60))
    end
    if cur_crouch_tank then
        draw_ind("CROUCH TANK", color(100, 255, 210))
    end
    if cur_def_active then
        draw_ind("DEFENSIVE", color(210, 100, 255))
    end
    if cfg.rage_on_peek and cur_tick < peek_priority_until then
        draw_ind("ON-PEEK!", color(255, 230, 50))
    end
    if cfg.rage_anti_dt and cur_tick < ad_until then
        draw_ind("ANTI-DT PEEK", color(210, 100, 255))
    end
    if force_shot then
        draw_ind(
            string.format("FORCE SHOT (hc %d / dmg %d)", cfg.rage_fs_hc, cfg.rage_fs_dmg),
            color(255, 60, 60)
        )
    end
    if target_fd then
        draw_ind("FAKE DUCK: " .. tostring(fd_name or "?") .. " -> BODY", color(255, 120, 220))
    end
    if cfg.rage_strict_mdmg then
        for _, r in pairs(records) do
            if r.strict_hold then
                draw_ind("STRICT DMG: HOLD", color(255, 110, 110))
                break
            end
        end
    end
    if
        cfg.rage_wb_filter
        and hud_target_slot
        and records[hud_target_slot]
        and records[hud_target_slot].wb_weak
    then
        draw_ind(
            string.format("WEAK WALLBANG (%dw) - HOLD", records[hud_target_slot].wb_walls),
            color(255, 140, 60)
        )
    end
    if cached_fbaim_down then
        draw_ind("FORCE BAIM", color(255, 70, 70))
    end
    if ping_ms >= 120 then
        draw_ind(string.format("LC: %dms (%dt)", ping_ms, pred_ticks), color(255, 150, 50))
    end
end)
local function norm_event(e, a2, a3)
    if type(e) == "table" then
        return e
    end
    return { target = e, hitbox = a2, damage = a3 }
end
client.set_event_callback("aim_fire", function(e, a2, a3)
    e = norm_event(e, a2, a3)
    last_fire_tick = cur_tick
    profiles.stats.shots += 1
    if cfg.aa_onshot_flick and cfg.aa_enable and not (manual_dir and cfg.aa_flick_mode=="Yaw") then
        if cur_tick < flick_main_until then
            if cfg.aa_flick_mode == "Yaw" then
                flick_pending = true
            end
            flick_main_until = cur_tick + 6
        else
            start_flick(6)
        end
    end
    if cfg.rage_unchoke_shot and caps.unchoke then
        aa.unchoke()
    end
    if e and e.id and e.target then
        local r = records[e.target]
        local off = (r and r.p_force and r.p_off) or false
        local subject=r and r.ent
        if not subject or not profiles.tracks[subject] then
            for _,candidate in ipairs(cached_enemies) do
                if entity.get_player_slot(candidate)==e.target then subject=candidate break end
            end
        end
        local track=profiles.tracks[subject]
        active_shots[e.id] = {
            subject=subject,track=track,level=track and track.penalty or 0,
            sinceJump=track and track.pauseLast and cur_tick-track.pauseLast,
            slot = e.target,
            offset = off,
            src = r and r.src or "-",
            state_key = r and r.state_key or "stand",
            vote_sign = r and r.vote_sign or 0,
            aimed = e.hitbox and string.lower(tostring(e.hitbox)) or nil,
            aa_type = r and r.aa_type or "-",
            pred_dmg = e.damage,
            fire_tick = cur_tick,
            mode=cfg.res_mode,
            history=r and r.laser and r.laser[r.state_key],
            generation=r and r.laser and r.laser[r.state_key] and r.laser[r.state_key].epoch,
            motion = profiles.status(subject),
            burst = profiles.burst(subject),
            paused = profiles.holds[subject] and profiles.holds[subject].motion,
            forced = force_shot,
            requested = e.hitbox and string.lower(tostring(e.hitbox))=="head" and last_rage_head_hc or last_rage_hc,
            hc = e.hitchance,
            gate=effective_min_dmg(cached_mdmg_ov,target_hp),
            wb = (r and r.wb_weak) or false,
            walls = (r and r.wb_walls) or 0,
            epoch = r and r.res_epoch or 0,
            jit = (r and r.jit_track) or false,
            conf = r and r.conf or nil,
            hedge = (r ~= nil) and cur_tick < (r.hedge_until or 0),
            fp = (r and r.p_fpitch) or false,
        }
        profiles.diag(profiles.snapshot,active_shots[e.id],r)
        if
            r
            and cfg.res_enable
            and meta26_like()
            and cfg.res_dt_hedge
            and r.ent
            and r.p_force
            and r.p_off
            and r.conf < 50
            and cur_tick >= r.hedge_until
        then
            local dt_on = (caps.dt_chg and rage.is_double_tap_charged())
                or (caps.dt_shift and rage.is_double_tap_shifting())
            if dt_on then
                r.hedge_until = cur_tick + 10
                local flipped = -r.p_off
                pcall(plist.set, r.ent, "Override yaw offset", flipped)
                r.p_off = flipped
                log_msg(
                    160,
                    200,
                    255,
                    string.format(
                        "DT HEDGE: %s 2nd bullet -> %d (conf %d)",
                        player_name(e.target),
                        flipped,
                        r.conf
                    )
                )
            end
        end
    end
end)
function profiles.feedback(rec,shot,reason)
    if not shot or shot.mode~="Laser v25" then return cfg.res_mode=="Laser v25" end
    local m=shot.history
    if not m or not rec.laser or m~=rec.laser[shot.state_key] or m.epoch~=shot.generation
        or shot.motion or shot.hedge or cur_tick-shot.fire_tick>128 then return true end
    if reason=="hit" or reason=="resolver" then
        m.epoch,m.time=m.epoch+1,cur_tick
        if reason=="hit" then
            m.hit,m.hitTick,m.kind=shot.offset,cur_tick,shot.aa_type
            m.fails,m.bad=0,nil
        else
            m.fails,m.bad,m.hit=m.fails+1,shot.offset,nil
        end
    end
    return cfg.res_mode~=shot.mode or rec.state_key~=shot.state_key
end
client.set_event_callback("aim_hit", function(e, a2, a3)
    e = norm_event(e, a2, a3)
    if not e or not e.target then
        return
    end
    local rec = get_record(e.target)
    local fired=e.id and active_shots[e.id]
    local st = profiles.stats
    st.hits += 1
    st.damage += tonumber(e.damage) or 0
    if e.health_remaining and e.health_remaining <= 0 then
        st.kills += 1
        if cfg.show_notify then pcall(notify, "KILL", player_name(e.target), 2, false) end
    end
    if fired then fired.replyHC=e.hitchance end
    profiles.noteResult(fired,e.target,false)
    profiles.diag(profiles.result,e.id,fired,"HIT",e.damage)
    local skip=profiles.feedback(rec,fired,"hit")
    if not skip then
        rec.misses,rec.occ_misses,rec.unknown_misses=0,0,0
        rec.mirror_try=false
    end
    if spread_penalty > 0 then
        spread_penalty = clamp(spread_penalty - 1, 0, 20)
    end
    local shot = e.id and active_shots[e.id]
    local used_off = shot and shot.offset or false
    if shot then
        if skip or shot.mode=="Laser v25" or shot.jit then
        elseif shot.offset ~= false then
            rec.locked_offset = shot.offset
            rec.mem[shot.state_key] = { off = shot.offset, tick = cur_tick }
            local gk = tostring(shot.aa_type) .. "|" .. tostring(shot.state_key)
            local g = global_mem[gk]
            if g and g.off == shot.offset then
                g.score = math.min(g.score + 1, 6)
            elseif not g or g.score <= 1 then
                global_mem[gk] = { off = shot.offset, score = 2 }
            else
                g.score = g.score - 1
            end
            rec.bad[bucket(shot.offset)] = nil
            if shot.offset ~= 0 then
                rec.side_bias = clamp((rec.side_bias or 0) + sign(shot.offset), -4, 4)
            end
            if shot.vote_sign ~= 0 and shot.offset ~= 0 then
                if sign(shot.offset) == shot.vote_sign then
                    rec.pol_score = clamp(rec.pol_score + 1, -3, 3)
                else
                    rec.pol_score = rec.pol_score - 1
                    if rec.pol_score <= -2 then
                        rec.polarity = -rec.polarity
                        rec.pol_score = 0
                        log_msg(255, 210, 60, "Learned inverted side for " .. player_name(e.target))
                    end
                end
            end
        end
        active_shots[e.id] = nil
    end
    local off_str = (used_off ~= false) and (tostring(used_off) .. "°") or "auto"
    if shot and shot.aimed and e.hitbox then
        local hit_hb = string.lower(tostring(e.hitbox))
        local aimed_head = string.find(shot.aimed, "head") ~= nil
        local hit_head = string.find(hit_hb, "head") ~= nil
        if aimed_head ~= hit_head then
            log_msg(
                255,
                200,
                60,
                string.format(
                    "MISMATCH: aimed %s (pred %s dmg) -> hit %s",
                    shot.aimed,
                    tostring(shot.pred_dmg or "?"),
                    hit_hb
                )
            )
        end
    end
    log_msg(
        80,
        255,
        120,
        string.format(
            "HIT %s in %s for %d dmg (%d hp left) | %s %s [%s]",
            player_name(e.target),
            tostring(e.hitbox or "body"),
            e.damage or 0,
            e.health_remaining or 0,
            rec.aa_type,
            off_str,
            shot and shot.src or "-"
        )
    )
    local real_dmg = e.damage or 0
    local pred = tonumber(shot and shot.pred_dmg or nil)
    local gate = shot and shot.gate or effective_min_dmg(cached_mdmg_ov)
    local lethal = (e.health_remaining ~= nil and e.health_remaining <= 0)
    if gate > 0 and real_dmg >= gate then
        rec.weak_hits = 0
    end
    if gate > 0 and real_dmg > 0 and real_dmg < gate and not lethal then
        local why
        if shot and shot.wb then
            why = string.format("wallbang %dw below Min Damage", shot.walls or 0)
        elseif pred and pred >= gate then
            why = "prediction was ok, damage dropped on the server"
        else
            why = "cheat took a shot under min damage -> turn on Strict Min Damage"
        end
        log_msg(
            255,
            170,
            60,
            string.format(
                "LOW DMG: %d < min %d (predicted %s) | %s",
                real_dmg,
                gate,
                pred and string.format("%d", pred) or "?",
                why
            )
        )
        if cfg.rage_antispray then
            if (cur_tick - (rec.weak_since or 0)) > 64 then
                rec.weak_hits = 0
            end
            rec.weak_hits = (rec.weak_hits or 0) + 1
            rec.weak_since = cur_tick
            if rec.weak_hits >= 3 then
                rec.weak_bench_until = cur_tick + 24
                rec.weak_hits = 0
                log_msg(255, 170, 60, "WEAK SPRAY: " .. player_name(e.target) .. " -> wait for a clean shot")
            end
        end
    elseif pred and pred - real_dmg >= 25 and not lethal then
        log_msg(255, 200, 90, string.format("DMG GAP: predicted %d -> real %d", pred, real_dmg))
    end
    if e.health_remaining ~= nil and e.health_remaining <= 0 and cfg.killsay then
        chat.say(KILL_SAYS[rand(1, #KILL_SAYS)])
    end
end)
client.set_event_callback("aim_miss", function(e, a2, a3)
    if type(e) ~= "table" then
        e = { target = e, hitbox = a2, reason = a3 }
    end
    if not e or not e.target then
        return
    end
    local shot = e.id and active_shots[e.id]
    if shot then shot.replyHC=e.hitchance end
    profiles.diag(profiles.result,e.id,shot,"MISS",e.reason or "unknown")
    local used_off = shot and shot.offset or false
    if e.id then
        active_shots[e.id] = nil
    end
    local rec = get_record(e.target)
    local off_str = (used_off ~= false) and (tostring(used_off) .. "°") or "auto"
    log_msg(
        255,
        80,
        80,
        string.format(
            "MISSED %s (%s) due to %s | hc: %d%% | %s %s [%s]",
            player_name(e.target),
            tostring(e.hitbox or "?"),
            tostring(e.reason or "unknown"),
            e.hitchance or 0,
            rec.aa_type,
            off_str,
            shot and shot.src or "-"
        )
    )
    local raw_reason = string.lower(tostring(e.reason or "unknown"))
    local reason = string.match(raw_reason, "^(%a+)") or "unknown"
    profiles.stats.miss[reason] = (profiles.stats.miss[reason] or 0) + 1
    if shot and shot.motion and (reason=="unknown" or reason=="resolver") then
        log_msg(105,210,255,"["..shot.motion.."] Unstable position at fire time; angle memory unchanged")
        return
    end
    if cfg.res_mode=="Laser v25" and (not shot or shot.mode~="Laser v25") and reason~="death" and reason~="lagcomp" then return end
    if shot and shot.mode=="Laser v25" then
        local skip=profiles.feedback(rec,shot,reason)
        if reason=="spread" then
            spread_penalty=clamp(spread_penalty+5,0,30)
            return
        elseif reason~="death" and reason~="lagcomp" then
            if skip then return end
            if reason=="resolver" then
                rec.misses=rec.misses+1
                rec.res_epoch=rec.res_epoch+1
            elseif reason=="occlusion" then
                rec.occ_misses=rec.occ_misses+1
            else
                rec.unknown_misses=rec.unknown_misses+1
            end
            return
        end
    end
    if shot and shot.fp and reason ~= "spread" and reason ~= "death" and reason ~= "lagcomp" then
        rec.pf_block_until = cur_tick + 64 * 60
        rec.pf_until = 0
        log_msg(
            160,
            200,
            255,
            "Pitch Resolver off for " .. player_name(e.target) .. " (missed with forced pitch)"
        )
    end
    if reason == "spread" then
        local inacc = tonumber(string.match(raw_reason, "inacc:%s*([%d%.]+)") or "")
        local hc = tonumber(e.hitchance) or 0
        if (inacc and inacc < 0.006) or hc >= 85 then
            rec.last_sign = -rec.last_sign
            if rec.jit_track then
                rec.jit_track_sign = -rec.jit_track_sign
            end
            if used_off and used_off ~= false and used_off ~= 0 then
                rec.side_bias = clamp((rec.side_bias or 0) - sign(used_off), -4, 4)
            end
            rec.p_off = nil
        else
            spread_penalty = clamp(spread_penalty + 10, 0, 30)
        end
    elseif reason == "death" then
        if string.find(raw_reason, "local") then
            local_deaths = clamp(local_deaths + 1, 0, 4)
            aggro_until = cur_tick + 64 * 30
            if cfg.lc_adapt then
                local d = tonumber(string.match(raw_reason, "diff:%s*(%d+)")) or 3
                local boost = (d <= 2) and 2 or clamp(d * 0.4, 1, 4)
                lc_extra = clamp(lc_extra + boost, 0, 10)
                log_msg(
                    255,
                    160,
                    60,
                    string.format("LAGCOMP: local death diff %dt -> early shot +%d", d, floor(lc_extra))
                )
            end
        end
    elseif reason == "lagcomp" then
        profiles.noteResult(shot,e.target,true)
    elseif reason == "resolver" then
        if used_off ~= false and not (shot and shot.jit) then
            local gk = tostring(shot and shot.aa_type) .. "|" .. tostring(shot and shot.state_key)
            local g = global_mem[gk]
            if g and g.off == used_off then
                g.score = g.score - 2
                if g.score <= 0 then
                    global_mem[gk] = nil
                end
            end
            rec.bad[bucket(used_off)] = cur_tick + BAD_TTL
            local m = shot and rec.mem[shot.state_key]
            if m and m.off == used_off then
                rec.mem[shot.state_key] = nil
            end
        end
        local stale = shot and shot.epoch ~= nil and shot.epoch < rec.res_epoch
        if shot and shot.hedge then
            log_msg(150, 150, 160, "  (DT hedge bullet missed - expected, resolver not moved)")
        elseif stale then
            log_msg(150, 150, 160, "  (late miss for an old angle - resolver not moved again)")
        else
            rec.misses = rec.misses + 1
            rec.res_epoch = rec.res_epoch + 1
            if shot and shot.jit then
                rec.jit_track_sign = -rec.jit_track_sign
            else
                rec.last_sign = -rec.last_sign
            end
            if rec.locked_offset ~= false then
                rec.mirror_try = -rec.locked_offset
                rec.locked_offset = false
            else
                rec.mirror_try = false
                rec.stage = rec.stage + 1
            end
            if used_off and used_off ~= false and used_off ~= 0 then
                rec.side_bias = clamp((rec.side_bias or 0) - sign(used_off), -4, 4)
            end
            rec.p_off = nil
        end
    elseif reason == "occlusion" then
        rec.occ_misses = rec.occ_misses + 1
        rec.fs_invert = not rec.fs_invert
        rec.locked_offset = false
    else
        rec.unknown_misses = rec.unknown_misses + 1
        if rec.unknown_misses >= 2 then
            rec.stage = rec.stage + 1
            rec.last_sign = -rec.last_sign
        end
    end
end)
client.set_event_callback("player_death", function(e)
    if e and e.victim then
        local slot = entity.get_player_slot(e.victim)
        local en=slot and records[slot] and records[slot].ent or e.victim
        profiles.tracks[en]=nil
        local entry=profiles.holds[en]
        if entry then
            entry.damage,entry.motion=false,false
            pcall(profiles.applyHold,en,entry)
        end
        if slot and records[slot] then
            local r = records[slot]
            r.misses = 0
            r.occ_misses = 0
            r.unknown_misses = 0
            r.mirror_try = false
            r.laser,r.cadence,r.turn=nil,nil,nil
            r.s_last = nil
            r.dh = {}
            r.dh_i = 0
            r.dk = {}
            r.hh = {}
            r.fd_until = 0
            r.ph = {}
            r.pf_until = 0
            r.hedge_until = 0
            r.s_tick_upd = -1
            r.hold = 0
        end
    end
end)
client.set_event_callback("round_start", function()
    profiles.clearHolds()
    active_shots = {}
    profiles.tracks={}
    ad_last_log=-1000
    profiles.predictions={}
    profiles.angles=nil
    dw_next,dj_next=0,0
    reset_aa_cache()
    apply_multipoint()
    last_local_hp = 100
    antibf_until_tick = 0
    spread_penalty = 0
    last_hb_gate = nil
    behind_until = 0
    ad_until = 0
    ad_slot = nil
    ad_prev = {}
    peek_vis = {}
    peek_priority_until = 0
    peek_enemy_slot = nil
    if local_deaths > 0 then
        local_deaths = local_deaths - 1
    end
    if lc_extra > 0 then
        lc_extra = math.max(0, lc_extra - 1)
    end
    for _, rec in pairs(records) do
        rec.misses = 0
        rec.occ_misses = 0
        rec.unknown_misses = 0
        rec.mirror_try = false
        rec.laser,rec.cadence,rec.turn=nil,nil,nil
        rec.dh,rec.dh_i,rec.s_last={},0,nil
        rec.bad = {}
        rec.def_until = 0
        rec.wb_weak = false
        rec.wb_walls = 0
        rec.wb_tick=nil
        rec.strict_since = nil
        rec.strict_hold = false
        rec.dk = {}
        rec.hh = {}
        rec.fd_until = 0
        rec.ph = {}
        rec.pf_until = 0
        rec.hedge_until = 0
        rec.p_wl = nil
    end
end)
client.set_event_callback("shutdown", function()
    if profiles.destroyUI then pcall(profiles.destroyUI) end
    profiles.clearHolds()
    pcall(function()
        aa.reset()
    end)
    pcall(function()
        rage.reset()
    end)
    pcall(function()
        profiles.holds={} plist.reset_all()
    end)
    pcall(function()
        clantag.reset()
    end)
    pcall(function()
        render.clear()
    end)
    pcall(function()
        sounds.reset_hitsound()
    end)
    pcall(function()
        sounds.reset_killsound()
    end)
end)
pcall(function()
    notify("TORETTO YAW", "v5 loaded", 3, true)
    if type(client.color_log) == "function" then
        pcall(client.color_log, 255, 60, 60, "[cyan.none] BUILD FOR: " .. BUILD_FOR)
    elseif type(client.log) == "function" then
        pcall(client.log, "[cyan.none] BUILD FOR: " .. BUILD_FOR)
    end
    log_msg(0, 230, 255, "v28 debug | Adaptive lagcomp guard ready")
end)


--============================================================
-- TORETTO UI v4 (PlayerGui, мышь и касания)
--============================================================
do
local RED, BG, CARD = Color3.fromRGB(255,32,56), Color3.fromRGB(10,10,13), Color3.fromRGB(23,23,29)
local TEXT, DIM = Color3.fromRGB(238,238,243), Color3.fromRGB(140,140,152)
local CONFIG_FILE = "TorettoYaw_config.json"

-- метаданные настроек: для слайдеров {min,max,step}, для списков значения
local TABS = {
    {"Combat", {
        {"rage_enable","Ragebot"},{"rage_zero_spread","Zero-spread gate"},{"rage_unchoke_shot","Unchoke on shot"},
        {"rage_lethal_baim","Lethal BAim"},{"rage_multipoint","Head multipoint"},{"rage_on_peek","On-peek shot"},
        {"rage_jumpscout","Jump scout"},{"rage_close","Close range fast shot"},{"rage_anti_dt","Anti defensive DT"},
        {"rage_hb_gate","Per-hitbox dmg gate"},{"rage_wb_filter","Skip weak wallbangs"},{"rage_antispray","Anti weak-spray"},
        {"rage_strict_mdmg","Strict min damage"},{"rage_ping_comp","Ping compensation"},
        {"rage_hc_base","Base hitchance",40,98},{"rage_hc_head","Head hitchance",50,99},{"rage_hc_air","Air hitchance",35,95},
        {"rage_base_dmg","Min damage (0=menu)",0,100},{"rage_ov_dmg","Min damage override",1,100},
        {"rage_ping_comp_str","Ping comp strength",0,200},{"rage_close_dist","Close distance",5,40},
    }},
    {"Anti-Aim", {
        {"aa_enable","Custom anti-aim"},
        {"aa_preset","Yaw preset",{"Meta v28","Meta v27","Static Meta","Meta Delay Jitter","Meta Distortion","Meta Warp","Meta 3-Way Delay","64Hz Phase","Sway Desync","Tank 86°","Static"}},
        {"aa_pitch","Pitch",{"Down","Up","Zero"}},{"aa_desync","Desync angle",0,86},{"aa_jitter","Jitter scale",14,54},
        {"aa_delay","Delay ticks",1,6},{"aa_delay_rand","Randomize delay"},{"aa_fakelag","Fake lag",0,14},
        {"aa_adaptive_fl","Adaptive fake lag"},{"aa_freestand","Freestand"},{"aa_targets","At targets"},
        {"aa_antibf","Anti-brute"},{"aa_defensive","Defensive DT"},{"aa_def_mode","Defensive mode",{"Peek + Air","Always","Air Only"}},
        {"aa_onshot_flick","On-shot flick"},{"aa_flick_mode","Flick mode",{"Pitch Up","Yaw"}},
        {"aa_crouch_tank","Crouch tank"},{"aa_lc_break","Lagcomp breaker"},{"aa_peek_mode","Peek mode",{"Shoot First","Anti-Backtrack"}},
    }},
    {"Resolver", {
        {"res_enable","Resolver"},
        {"res_mode","Mode",{"Meta v26","Meta v27","Meta v25","Laser v24","Laser v25","Pure Bruteforce","Animstate Delta"}},
        {"res_freestand","Freestand predict"},{"res_memory","Hit memory"},{"res_global_mem","Global memory"},
        {"res_anti_fd","Anti fake duck"},{"res_dt_hedge","DT hedge"},{"res_pitch","Pitch resolver"},
        {"res_safepoint","Safe point"},{"res_safe_air","Safe point in air"},
        {"res_baim","BAim after misses",1,6},{"res_low_hp","Low HP BAim",0,80},
        {"fl_enable","Motion analysis"},{"tp_guard","Teleport guard"},{"tp_pause","Pause after jumps"},{"lc_motion","Adaptive lagcomp"},
    }},
    {"Visuals", {
        {"esp_enable","ESP"},{"esp_name","ESP: name"},{"esp_hp","ESP: health"},{"esp_dist","ESP: distance"},
        {"esp_info","ESP: resolver info"},{"esp_max_dist","ESP max distance",50,1000,10},
        {"show_ind","HUD indicators"},{"angle_hud","Real/Fake monitor"},{"fl_label","FL / TP labels"},
        {"warn_behind","Enemy behind warning"},{"warn_behind_snd","Warning sound"},
        {"show_logs","Console logs"},{"show_notify","Kill notifications"},{"touch_buttons","Touch combat buttons"},
        {"performance","Performance mode"},{"lc_debug","Lagcomp debug"},
    }},
}

local function meta(key)
    for _, tab in ipairs(TABS) do
        for _, d in ipairs(tab[2]) do if d[1] == key then return d end end
    end
end

-- принимаем только известные ключи с верным типом и в допустимых границах
local function sanitize(data)
    local out, count = {}, 0
    for key, value in pairs(data) do
        local base = profiles.original[key]
        if base ~= nil and type(value) == type(base) then
            local d, ok = meta(key), true
            if d and type(d[3]) == "table" then ok = table.find(d[3], value) ~= nil
            elseif d and d[3] then value = math.clamp(value, d[3], d[4]) end
            if ok then out[key] = value; count += 1 end
        end
    end
    return count > 0 and out or nil
end

local function build()
    local UIS = game:GetService("UserInputService")
    local Tween = game:GetService("TweenService")
    local Http = game:GetService("HttpService")
    local gui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui", 5)
    local old = gui:FindFirstChild("TorettoOverlay")
    if old then old:Destroy() end

    local conns, refreshers, alive = {}, {}, true
    local function on(signal, fn) local c = signal:Connect(fn); table.insert(conns, c); return c end

    local function new(class, props, parent)
        local o = Instance.new(class)
        for k, v in pairs(props) do o[k] = v end
        o.Parent = parent
        return o
    end
    local function round(o, r) new("UICorner", {CornerRadius = UDim.new(0, r or 8)}, o) return o end
    local function tween(o, goal, t) Tween:Create(o, TweenInfo.new(t or 0.16, Enum.EasingStyle.Quad), goal):Play() end
    local function isPress(i)
        return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch
    end

    local screen = new("ScreenGui", {Name = "TorettoOverlay", ResetOnSpawn = false, DisplayOrder = 1000,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, gui)

    local function label(parent, text, props)
        local l = new("TextLabel", {BackgroundTransparency = 1, Text = text, TextColor3 = TEXT, Font = Enum.Font.GothamMedium,
            TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left}, parent)
        for k, v in pairs(props or {}) do l[k] = v end
        return l
    end
    local function button(parent, text, props)
        local b = new("TextButton", {Text = text, TextColor3 = TEXT, BackgroundColor3 = CARD, BorderSizePixel = 0,
            AutoButtonColor = false, Font = Enum.Font.GothamBold, TextSize = 12}, parent)
        for k, v in pairs(props or {}) do b[k] = v end
        round(b, 6)
        local base = b.BackgroundColor3
        on(b.MouseEnter, function() tween(b, {BackgroundColor3 = base:Lerp(RED, 0.28)}) end)
        on(b.MouseLeave, function() tween(b, {BackgroundColor3 = base}) end)
        return b
    end

    local drags = {} -- активные перетаскивания по объекту ввода (мультитач)
    local function draggable(handle, onStart)
        on(handle.InputBegan, function(i)
            if isPress(i) then drags[i] = onStart(i) end
        end)
    end
    on(UIS.InputChanged, function(i)
        for start, move in pairs(drags) do
            if (start.UserInputType == Enum.UserInputType.Touch and i == start)
                or (start.UserInputType == Enum.UserInputType.MouseButton1 and i.UserInputType == Enum.UserInputType.MouseMovement) then
                move(i.Position)
            end
        end
    end)
    on(UIS.InputEnded, function(i)
        for start in pairs(drags) do
            if i == start or i.UserInputType == start.UserInputType and i.UserInputType == Enum.UserInputType.MouseButton1 then
                drags[start] = nil
            end
        end
    end)
    local function mover(target)
        return function(i)
            local from, pos = i.Position, target.Position
            return function(p)
                target.Position = UDim2.new(pos.X.Scale, pos.X.Offset + p.X - from.X, pos.Y.Scale, pos.Y.Offset + p.Y - from.Y)
            end
        end
    end

    local cam = workspace.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
    local W, H = math.min(520, vp.X - 20), math.min(360, vp.Y - 70)

    local win = round(new("Frame", {Size = UDim2.fromOffset(W, H), Position = UDim2.new(0.5, -W/2, 0.5, -H/2),
        BackgroundColor3 = BG, BorderSizePixel = 0, ClipsDescendants = true, Visible = false}, screen), 12)
    local glow = new("UIStroke", {Color = RED, Thickness = 1.5, Transparency = 0.15}, win)
    Tween:Create(glow, TweenInfo.new(1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {Transparency = 0.65}):Play()

    local header = new("Frame", {Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = CARD, BorderSizePixel = 0, Active = true}, win)
    label(header, "TORETTO YAW  v5", {Position = UDim2.fromOffset(14, 0), Size = UDim2.new(1, -100, 1, 0),
        TextColor3 = RED, Font = Enum.Font.GothamBlack, TextSize = 15})
    draggable(header, mover(win))
    local mini = button(header, "–", {Position = UDim2.new(1, -72, 0, 4), Size = UDim2.fromOffset(30, 30), BackgroundColor3 = BG})
    local close = button(header, "×", {Position = UDim2.new(1, -38, 0, 4), Size = UDim2.fromOffset(30, 30), BackgroundColor3 = BG})
    local collapsed = false
    on(mini.Activated, function()
        collapsed = not collapsed
        mini.Text = collapsed and "+" or "–"
        tween(win, {Size = UDim2.fromOffset(W, collapsed and 38 or H)})
    end)
    on(close.Activated, function() win.Visible = false end)

    local side = new("ScrollingFrame", {Position = UDim2.fromOffset(6, 44), Size = UDim2.new(0, 96, 1, -50),
        BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0,
        AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new()}, win)
    new("UIListLayout", {Padding = UDim.new(0, 5)}, side)

    local pages, tabButtons = {}, {}
    local function select(name)
        for n, p in pairs(pages) do
            p.Visible = n == name
            tabButtons[n].TextColor3 = n == name and RED or DIM
        end
        for _, f in ipairs(refreshers) do f() end
    end
    local function page(name)
        local p = new("ScrollingFrame", {Position = UDim2.fromOffset(108, 44), Size = UDim2.new(1, -114, 1, -50),
            BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 4, ScrollBarImageColor3 = RED,
            AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), Visible = false}, win)
        new("UIListLayout", {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, p)
        pages[name] = p
        tabButtons[name] = button(side, name, {Size = UDim2.new(1, 0, 0, 34)})
        on(tabButtons[name].Activated, function() select(name) end)
        return p
    end

    local function row(parent, height)
        return round(new("Frame", {Size = UDim2.new(1, -8, 0, height), BackgroundColor3 = CARD, BorderSizePixel = 0}, parent), 6)
    end
    local function toggle(parent, d)
        local key, r = d[1], row(parent, 34)
        label(r, d[2], {Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -60, 1, 0)})
        local track = round(new("Frame", {Position = UDim2.new(1, -46, 0.5, -9), Size = UDim2.fromOffset(36, 18), BorderSizePixel = 0}, r), 9)
        local knob = round(new("Frame", {Size = UDim2.fromOffset(14, 14), BackgroundColor3 = TEXT, BorderSizePixel = 0}, track), 7)
        local hit = new("TextButton", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = ""}, r)
        local function show()
            tween(track, {BackgroundColor3 = cfg[key] and RED or Color3.fromRGB(55, 55, 64)})
            tween(knob, {Position = UDim2.fromOffset(cfg[key] and 20 or 2, 2)})
        end
        on(hit.Activated, function() profiles.set(key, not cfg[key]); show() end)
        table.insert(refreshers, show); show()
    end
    local function choice(parent, d)
        local key, r = d[1], row(parent, 34)
        label(r, d[2], {Position = UDim2.fromOffset(10, 0), Size = UDim2.new(0.4, 0, 1, 0)})
        local b = button(r, "", {Position = UDim2.new(0.4, 6, 0, 4), Size = UDim2.new(0.6, -12, 1, -8), BackgroundColor3 = BG})
        local function show() b.Text = tostring(cfg[key]) .. "  ›" end
        on(b.Activated, function()
            local i = table.find(d[3], cfg[key]) or 0
            profiles.set(key, d[3][i % #d[3] + 1]); show()
        end)
        table.insert(refreshers, show); show()
    end
    local function slider(parent, d)
        local key, lo, hi, step = d[1], d[3], d[4], d[5] or 1
        local r = row(parent, 44)
        local text = label(r, "", {Position = UDim2.fromOffset(10, 2), Size = UDim2.new(1, -20, 0, 20)})
        -- ползунок тянется за широкую зону, чтобы попадать пальцем
        local zone = new("Frame", {Position = UDim2.fromOffset(10, 22), Size = UDim2.new(1, -20, 0, 20),
            BackgroundTransparency = 1, Active = true}, r)
        local bar = round(new("Frame", {Position = UDim2.new(0, 0, 0.5, -3), Size = UDim2.new(1, 0, 0, 6),
            BackgroundColor3 = BG, BorderSizePixel = 0}, zone), 3)
        local fill = round(new("Frame", {BackgroundColor3 = RED, BorderSizePixel = 0}, bar), 3)
        local function show()
            text.Text = d[2] .. ":  " .. tostring(cfg[key])
            fill.Size = UDim2.fromScale(math.clamp((cfg[key] - lo) / (hi - lo), 0, 1), 1)
        end
        local function at(x)
            local a = math.clamp((x - bar.AbsolutePosition.X) / math.max(1, bar.AbsoluteSize.X), 0, 1)
            local v = math.clamp(lo + math.floor(a * (hi - lo) / step + 0.5) * step, lo, hi)
            if v ~= cfg[key] then profiles.set(key, v); show() end
        end
        draggable(zone, function(i)
            parent.ScrollingEnabled = false
            at(i.Position.X)
            local ended
            ended = UIS.InputEnded:Connect(function(e)
                if e == i or e.UserInputType == Enum.UserInputType.MouseButton1 then
                    parent.ScrollingEnabled = true; ended:Disconnect()
                end
            end)
            return function(p) at(p.X) end
        end)
        table.insert(refreshers, show); show()
    end

    for _, tab in ipairs(TABS) do
        local p = page(tab[1])
        for _, d in ipairs(tab[2]) do
            if type(d[3]) == "table" then choice(p, d) elseif d[3] then slider(p, d) else toggle(p, d) end
        end
    end

    ---------------- профили и конфиги ----------------
    local prof = page("Profiles")
    local status = label(row(prof, 30), "Готово", {Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -20, 1, 0), TextColor3 = DIM})
    local function action(text, fn)
        local b = button(prof, text, {Size = UDim2.new(1, -8, 0, 32)})
        on(b.Activated, function()
            local ok, msg = pcall(fn)
            status.Text = ok and (msg or ("OK: " .. text)) or ("Ошибка: " .. tostring(msg))
            for _, f in ipairs(refreshers) do f() end
        end)
    end
    local function preset(changes)
        local p = profiles.copy(profiles.original)
        for k, v in pairs(changes) do p[k] = v end
        return p
    end
    action("Original (сброс настроек)", function() profiles.load(profiles.original) end)
    action("Creator (~170 ms)", function() profiles.load(profiles.creator) end)
    action("Meta v28 + Laser v25", function() profiles.load(profiles.v28) end)
    action("Low ping", function() profiles.load(preset({aa_high_ping_opt = false, rage_ping_comp_str = 50})) end)
    action("Weak device", function() profiles.load(preset({performance = true, lc_debug = false, angle_hud = false, esp_enable = false})) end)
    profiles.slots = profiles.slots or {}
    for n = 1, 3 do
        action("Сохранить слот " .. n, function() profiles.slots[n] = profiles.copy(cfg) end)
        action("Загрузить слот " .. n, function()
            if not profiles.slots[n] then return "Слот " .. n .. " пуст" end
            profiles.load(profiles.slots[n])
        end)
    end
    local box = round(new("TextBox", {Size = UDim2.new(1, -8, 0, 60), BackgroundColor3 = CARD, TextColor3 = TEXT,
        Font = Enum.Font.Code, TextSize = 10, ClearTextOnFocus = false, TextWrapped = true, ClipsDescendants = true,
        Text = "", PlaceholderText = "Код конфига: экспортируй или вставь сюда"}, prof), 6)
    local function encode()
        local data = {}
        for k in pairs(profiles.original) do data[k] = cfg[k] end
        data.binds = profiles.binds
        return Http:JSONEncode(data)
    end
    local function apply(str)
        local raw = Http:JSONDecode(str)
        if type(raw.binds) == "table" and profiles.binds then
            for action in pairs(profiles.binds) do
                if type(raw.binds[action]) == "string" then profiles.binds[action] = raw.binds[action] end
            end
        end
        local data = sanitize(raw)
        if not data then return "В конфиге нет подходящих настроек" end
        profiles.load(data)
        return "Конфиг применён"
    end
    action("Экспорт в поле", function() box.Text = encode(); return "Скопируй код из поля" end)
    action("Импорт из поля", function() return apply(box.Text) end)
    if type(writefile) == "function" and type(readfile) == "function" then
        action("Сохранить в файл", function() writefile(CONFIG_FILE, encode()) end)
        action("Загрузить из файла", function() return apply(readfile(CONFIG_FILE)) end)
    end

    ---------------- статистика и журнал ----------------
    local function textPage(name, render, reset)
        local p = page(name)
        local b = button(p, "Очистить", {Size = UDim2.new(1, -8, 0, 30)})
        local l = label(p, "", {Size = UDim2.new(1, -10, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
            TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top, TextSize = 11})
        local function show() if p.Visible then l.Text = render() end end
        on(b.Activated, function() reset(); show() end)
        table.insert(refreshers, show)
        return show
    end
    local showStats = textPage("Stats", function()
        local s = profiles.stats
        local misses, total = {}, 0
        for why, n in pairs(s.miss) do total += n; table.insert(misses, "  " .. why .. ": " .. n) end
        table.sort(misses)
        local done = s.hits + total
        return string.format("Выстрелы: %d\nПопадания: %d (%.0f%%)\nУбийства: %d\nУрон: %d\nПромахи: %d\n%s",
            s.shots, s.hits, done > 0 and s.hits / done * 100 or 0, s.kills, s.damage, total, table.concat(misses, "\n"))
    end, function() profiles.stats = {shots = 0, hits = 0, kills = 0, damage = 0, miss = {}} end)
    local showLog = textPage("Log", function()
        return #profiles.history > 0 and table.concat(profiles.history, "\n") or "Пока пусто"
    end, function() table.clear(profiles.history) end)

    ---------------- горячие клавиши ----------------
    local DEFAULT_BINDS = {menu = "RightShift", fshot = "None", mdmg = "None", fbaim = "None"}
    profiles.binds = profiles.binds or table.clone(DEFAULT_BINDS)
    local keysPage, waiting = page("Keys"), nil
    for _, d in ipairs({{"menu", "Открыть окно"}, {"fshot", "Force shot (держать)"},
        {"mdmg", "Min damage override (держать)"}, {"fbaim", "Force BAim (держать)"}}) do
        local action, r = d[1], row(keysPage, 34)
        label(r, d[2], {Position = UDim2.fromOffset(10, 0), Size = UDim2.new(0.6, 0, 1, 0)})
        local b = button(r, "", {Position = UDim2.new(0.6, 6, 0, 4), Size = UDim2.new(0.4, -12, 1, -8), BackgroundColor3 = BG})
        local function show() b.Text = waiting == action and "Нажми клавишу" or profiles.binds[action] end
        on(b.Activated, function()
            waiting = action
            for _, f in ipairs(refreshers) do f() end
        end)
        table.insert(refreshers, show); show()
    end
    local resetBinds = button(keysPage, "Сбросить клавиши (Backspace убирает одну)", {Size = UDim2.new(1, -8, 0, 32)})
    on(resetBinds.Activated, function()
        profiles.binds, waiting = table.clone(DEFAULT_BINDS), nil
        table.clear(profiles.touch)
        for _, f in ipairs(refreshers) do f() end
    end)
    on(UIS.InputBegan, function(i, processed)
        if i.UserInputType ~= Enum.UserInputType.Keyboard then return end
        local name = i.KeyCode.Name
        if waiting then
            profiles.binds[waiting] = (name == "Backspace") and "None" or name
            waiting = nil
            table.clear(profiles.touch)
            for _, f in ipairs(refreshers) do f() end
            return
        end
        if processed then return end
        for action, key in pairs(profiles.binds) do
            if key == name then
                if action == "menu" then
                    win.Visible = not win.Visible
                    for _, f in ipairs(refreshers) do f() end
                else
                    profiles.touch[action] = true
                end
            end
        end
    end)
    on(UIS.InputEnded, function(i)
        if i.UserInputType ~= Enum.UserInputType.Keyboard then return end
        for action, key in pairs(profiles.binds) do
            if action ~= "menu" and key == i.KeyCode.Name then profiles.touch[action] = false end
        end
    end)

    ---------------- сенсорные кнопки ----------------
    local pad = new("Frame", {Position = UDim2.new(1, -178, 0.45, 0), Size = UDim2.fromOffset(168, 92),
        BackgroundTransparency = 1}, screen)
    new("UIGridLayout", {CellSize = UDim2.fromOffset(52, 42), CellPadding = UDim2.fromOffset(6, 6),
        SortOrder = Enum.SortOrder.LayoutOrder}, pad)
    local function hold(text, key, order)
        local b = button(pad, text, {LayoutOrder = order, BackgroundTransparency = 0.25})
        on(b.InputBegan, function(i)
            if not isPress(i) then return end
            profiles.touch[key] = true; b.TextColor3 = RED
            local c
            c = UIS.InputEnded:Connect(function(e)
                if e == i or e.UserInputType == Enum.UserInputType.MouseButton1 then
                    profiles.touch[key] = false; b.TextColor3 = TEXT; c:Disconnect()
                end
            end)
        end)
    end
    hold("SHOT", "fshot", 1); hold("DMG", "mdmg", 2); hold("BAIM", "fbaim", 3)
    for order, dir in ipairs({"Left", "Back", "Right"}) do
        local b = button(pad, string.upper(dir), {LayoutOrder = order + 3, BackgroundTransparency = 0.25, TextSize = 10})
        on(b.Activated, function() profiles.toggle(dir) end)
    end
    local function showPad() pad.Visible = cfg.touch_buttons end
    table.insert(refreshers, showPad); showPad()

    ---------------- кнопка открытия ----------------
    local open = button(screen, "TY", {Position = UDim2.new(0, 8, 0.35, 0), Size = UDim2.fromOffset(42, 42), TextColor3 = RED})
    local moved = false
    draggable(open, function(i)
        moved = false
        local from, move = i.Position, mover(open)(i)
        return function(p)
            if (p - from).Magnitude > 8 then moved = true end
            if moved then move(p) end
        end
    end)
    on(open.Activated, function()
        if moved then return end
        win.Visible = not win.Visible
        for _, f in ipairs(refreshers) do f() end
    end)

    select("Combat")
    task.spawn(function() -- живые данные обновляются только пока окно открыто
        while alive do
            task.wait(0.5)
            if alive and win.Visible and not collapsed then pcall(showStats); pcall(showLog) end
            if alive then showPad() end
        end
    end)

    on(screen.Destroying, function()
        alive = false
        for _, c in ipairs(conns) do c:Disconnect() end
        table.clear(drags); table.clear(profiles.touch)
    end)
    profiles.destroyUI = function() screen:Destroy() end
end

local ok, err = pcall(build)
if not ok then print("[TORETTO] UI: " .. tostring(err)) end
end
