-- Unique Weapons for VISE (Tequila and other VISE runners).
-- Every unique weapon of Leonida on the map, with an icon for the kind of shop that sells it
-- and a tick once Lucia or Jason owns it.
-- GPL-3.0. Data and credits: see README.md.

local GameUI = require("game_ui")
local MenuBridge = require("menu_bridge")

-- { kit id, name, x, y, how, price or mission, shop icon }; x and y are false without a place on the map.
local WEAPONS = {
--ROWS--
}

-- Kit id -> how to get it, shown on the open map. From tools/obtention.txt.
local OBTAIN = {
--OBTAIN--
}

local CHECK_S = 3 -- time between two looks at the inventories
local PER_TICK = 8 -- weapons checked, and blips made, in one tick
local NEAR = 15 -- weapons in the GPS list
local REORDER_M = 100 -- distance walked before the GPS list is sorted again
local INVENTORIES = { 0xC0000002 - 0x100000000, 0xC0000003 - 0x100000000 } -- Lucia, Jason, as i32

local HOW = {
    shop = "boutique",
    found = "à ramasser",
    hideout = "repaire de gang",
    mission = "mission",
    story = "après l'histoire",
    event = "événement",
    range = "stand de tir",
    lucia = "Lucia seulement",
    edition = "édition Ultimate",
}
local ICONS = { "unique", "classic", "premium", "hunting", "pawn", "taken" } -- in the unique_weapons folder
local SAFEHOUSE = 0xFA79D23F -- the game's blip style ours are based on

local function log(text)
    vise.log("unique_weapons: " .. text)
end

-- Kit id (hex) -> true when collected, false when the player took the mark off.
local taken = vise.storage.get("taken")
if type(taken) ~= "table" then
    taken = {}
end
local shown = vise.storage.get("show") ~= false
local show_taken = vise.storage.get("show_taken") ~= false

local blips = {} -- weapon index -> blip id
local near = {} -- weapon index on each GPS row
local styles = {} -- icon -> blip style
local step = 1 -- the next icon to make
local icon_wait = 0 -- seconds spent waiting for VISE's icon support
local readable = {} -- the inventories the game has right now
local sorted_x, sorted_y = nil, nil
local relist = true
local warned = false
local unsaved = false
local full = false -- the game made no blip: wait for the next pass

local function key(i)
    return string.format("%08x", WEAPONS[i][1])
end

local function call(native, signature, ...)
    local ok, a, b, c = pcall(vise.native.call, native, signature, ...)
    if ok then
        return a, b, c
    end
    return nil
end

local bridge = MenuBridge.new()
local gps_page = bridge:add_menu("unique_weapons", "Armes uniques", "Pistolet jaune : à trouver. Sur fond violet, jaune, vert ou bleu : en vente en armurerie classique, premium, de chasse ou chez un prêteur sur gages. Coche : récupérée.")
local taken_page = bridge:add_menu("unique_weapons_taken", "Armes uniques : récupérées", "Les armes déjà obtenues dans le jeu sont cochées toutes seules.")

local function hide(i)
    if blips[i] then
        GameUI.remove_blip(blips[i])
        blips[i] = nil
    end
end

local function mark(i, on)
    taken[key(i)] = on
    unsaved = true
    taken_page:set_toggle(key(i), on)
    hide(i) -- the next pass puts it back with its new icon
    relist = true
end

gps_page:add_toggle("show", "Afficher sur la carte", "", shown, function(on)
    shown = on
    vise.storage.set("show", on)
    if not on then
        for i = 1, #WEAPONS do
            hide(i)
        end
    end
end)
gps_page:add_toggle("show_taken", "Afficher les armes récupérées", "", show_taken, function(on)
    show_taken = on
    vise.storage.set("show_taken", on)
    for i = 1, #WEAPONS do
        if taken[key(i)] and not on then
            hide(i)
        end
    end
end)
for row = 1, NEAR do
    gps_page:add_action("near" .. row, "…", "GPS", function()
        local w = WEAPONS[near[row] or 0]
        if not w then
            return
        end
        local ok, why = GameUI.map.destination.set_coords({ x = w[3], y = w[4], z = 0 })
        if ok then
            GameUI.hint("Armes uniques", "GPS : " .. w[2], 5)
        else
            log("no GPS: " .. tostring(why))
        end
    end)
end
for i = 1, #WEAPONS do
    -- A weapon with no place on the map has its details here instead.
    local how = if WEAPONS[i][3] then "" else OBTAIN[WEAPONS[i][1]]
    taken_page:add_toggle(key(i), WEAPONS[i][2], how, taken[key(i)] == true, function(on)
        mark(i, on)
    end)
end
if not bridge:sync(true) then
    log("menu not published")
end

-- The mark the game itself keeps for each variant once it was collected, even if it was sold or lost
-- since. Read only; a statistic is asked for by three hashes: what, which one, whose.
local stat_id, stat_value = buffer.create(64), buffer.create(64)
buffer.writeu32(stat_id, 0, vise.joaat("kitcollected"))
buffer.writeu32(stat_id, 8, vise.joaat("story000"))

local function collected(i)
    buffer.writeu32(stat_id, 4, WEAPONS[i][1])
    buffer.fill(stat_value, 0, 0)
    if call("STATS::STAT_ID_GET_INT", "buf,buf->b", stat_id, stat_value) then
        return buffer.readi32(stat_value, 0) > 0
    end
    buffer.fill(stat_value, 0, 0)
    return call("STATS::STAT_ID_GET_BOOL", "buf,buf->b", stat_id, stat_value) == true and buffer.readu8(stat_value, 0) > 0
end

-- Marks a weapon that was collected or that one of the two characters owns, unless the player already decided.
local function check_owned(i)
    if taken[key(i)] ~= nil then
        return
    end
    if #readable > 0 and collected(i) then -- an inventory to read: a save is loaded
        mark(i, true)
        log("collected: " .. WEAPONS[i][2])
        return
    end
    for _, inventory in ipairs(readable) do
        local count = call("INVENTORY::_INVENTORY_GET_ITEM_QUANTITY_WITH_ITEMID", "i32,u32,b->i32", inventory, WEAPONS[i][1], false)
        if count and count > 0 then
            mark(i, true)
            log("owned: " .. WEAPONS[i][2])
            return
        end
    end
end

-- Loading a save can drop the blips: forget those the game no longer has.
local function check_blip(i)
    local id = blips[i]
    if not id then
        return
    end
    local x, y = call("MAP::GET_BLIP_COORDS", "i32->v3", id)
    if x == 0 and y == 0 and call("MAP::DOES_BLIP_EXIST", "i32->b", id) == false then
        blips[i] = nil
    end
end

-- Makes one icon per tick, as each takes a few ms. True once all are made. What this VISE cannot do
-- is left out: the blips then keep the game's look.
-- No GameUI.map.row here: with six filter rows the game crashed as its map opened (VISE 1.2.1).
local function make_styles(dt)
    if step > #ICONS then
        return true
    end
    local can = GameUI.capabilities
    if not (can.map_styles and can.map_sprites) then
        icon_wait += dt
        if icon_wait > 15 then
            step = #ICONS + 1
            log("no icons: this VISE cannot make them")
        end
        return false
    end
    local icon = ICONS[step]
    local sprite, problem = GameUI.map.sprite(icon, { image = "unique_weapons/" .. icon .. ".png", frame = "none" })
    if sprite then
        styles[icon], problem = GameUI.map.style(icon, { parent = SAFEHOUSE, sprite = sprite })
    end
    if not styles[icon] then
        log("no icon " .. icon .. ": " .. tostring(problem))
    end
    step += 1
    return false
end

local function icon_of(i)
    return if taken[key(i)] then "taken" else WEAPONS[i][7] or "unique"
end

-- Puts a weapon on the map. False when the game made no blip.
local function show(i)
    local w = WEAPONS[i]
    local style = styles[icon_of(i)]
    -- Without an icon: the game's yellow.
    local options = if style then { style = style } else { color = 0x96085F9C }
    if GameUI.capabilities.text_keys then
        options.text = w[2]
    end
    -- The map is flat: the height is not in the data and not needed.
    local id, why = GameUI.map.blip({ x = w[3], y = w[4], z = 0 }, options)
    if not id then
        if not warned then
            warned = true
            log("no blip: " .. tostring(why))
        end
        return false
    end
    blips[i] = id
    return true
end

local function list_nearest(x, y)
    local found = {}
    for i, w in ipairs(WEAPONS) do
        if w[3] and not taken[key(i)] then
            table.insert(found, { i = i, m = math.sqrt((w[3] - x) ^ 2 + (w[4] - y) ^ 2) })
        end
    end
    table.sort(found, function(a, b)
        return a.m < b.m
    end)
    for row = 1, NEAR do
        local f = found[row]
        near[row] = f and f.i
        local text = "—"
        if f then
            local w = WEAPONS[f.i]
            local extra = if w[5] == "shop" then " " .. w[6] .. " $" elseif w[6] then " " .. w[6] else ""
            text = string.format("%s (%.0f m) %s%s", w[2], f.m, HOW[w[5]], extra)
        end
        gps_page:set_label("near" .. row, text)
    end
    sorted_x, sorted_y = x, y
    relist = false
end

-- The card of the weapon under the map's cursor ----------------------------------------------
-- The game holds every script while its map is open, so this runs in the drawing callback, without
-- natives. VISE does not tell what the cursor is on: the game's own "selected marker" is read from
-- memory, never written. Addresses: LeonidaCollectibles (GPL-3.0), game build 1.0.2.1.
local MAP_MANAGER, MAP_OPEN = 0x74FC260, 0x40D
local MARKERS, SELECTED = 0x999ABD0, 0x650
local BUILD_CHECKS = { -- code of that build; anywhere else there are no cards
    { 0x22DA8C0, "\x56\x48\x83\xEC\x30\x48\x89\xCE" },
    { 0xC1A840, "\x48\x8B\x05\x89\x03\xD8\x08\xC3" },
}
-- shortcut: memory is only cleared on the tick, which waits while the map is open. Reading on every
-- 6th frame leaves room for hours; read less often if the log ever says "not enough memory".
local READ_EVERY = 6

local base = nil -- nil: not known yet, false: another build
local frames = 0
local map_open = false
local card = nil -- what is drawn now: weapon, screen height, lines

local function find_game()
    local at = tonumber(call("VISE::_GAME_IMAGE_BASE", "->u64"))
    if not at or at == 0 then
        return
    end
    base = at
    for _, check in ipairs(BUILD_CHECKS) do
        local code = vise.memory.read(at + check[1], 8)
        if not code or buffer.readstring(code, 0, 8) ~= check[2] then
            base = false
            log("other game build: no details under the map's cursor")
            return
        end
    end
    log("details under the map's cursor: ready")
end

local function pointer(at)
    local b = vise.memory.read(at, 8)
    local p = if b then buffer.readu32(b, 0) + buffer.readu32(b, 4) * 0x100000000 else 0
    return if p >= 0x10000 and p < 0x800000000000 then p else nil
end

-- The weapon the open map's cursor is on, or nil.
local function under_cursor()
    local map = pointer(base + MAP_MANAGER)
    local open = map and vise.memory.read(map + MAP_OPEN, 1)
    map_open = open ~= nil and buffer.readu8(open, 0) == 1
    if not map_open then
        return nil
    end
    local markers = pointer(base + MARKERS)
    local b = markers and vise.memory.read(markers + SELECTED, 4)
    local selected = if b then buffer.readu32(b, 0) else 0
    if selected ~= 0 then
        for i, id in pairs(blips) do
            if id % 0x100000000 == selected then
                return i
            end
        end
    end
    return nil
end

local function wrap(text, size, width)
    local lines, line = {}, ""
    for word in string.gmatch(text, "%S+") do
        local longer = if line == "" then word else line .. " " .. word
        local w = vise.ui.measure_text_px(longer, size, 0)
        if w == 0 then
            w = #longer * size * 0.5 -- not measured: a guess
        end
        if w > width and line ~= "" then
            table.insert(lines, line)
            line = word
        else
            line = longer
        end
    end
    table.insert(lines, line)
    return lines
end

local function draw_card()
    frames += 1
    if not base then
        return
    end
    local ui = vise.ui
    local w, h = ui.viewport_size()
    if h < 100 then
        return
    end
    local k = h / 1080
    if frames % READ_EVERY == 0 then
        local i = under_cursor()
        if not i then
            card = nil
        elseif not card or card.i ~= i or card.h ~= h then
            local weapon = WEAPONS[i]
            card = {
                i = i,
                h = h,
                got = taken[key(i)] == true,
                missable = string.find(OBTAIN[weapon[1]], "MANQUABLE", 1, true) == 1,
                lines = wrap(OBTAIN[weapon[1]], 19 * k, 600 * k),
            }
        end
    end
    if map_open then
        -- A pixel nobody can see. VISE's external overlay is a window that hides when nothing is
        -- drawn: showing it again for each card made the game freeze for a moment.
        ui.draw_rect(0, 0, 1, 1, 0, 0, 0, 0.004)
    end
    if not card then
        return
    end
    -- Bottom centre, above the game's button hints.
    local high = (62 + 26 * #card.lines) * k
    local x, y = w / 2 - 320 * k, h - 110 * k - high
    ui.draw_rect(x, y, 640 * k, high, 0.07, 0.08, 0.11, 0.94, 10 * k)
    ui.draw_text_px(x + 20 * k, y + 12 * k, WEAPONS[card.i][2], 25 * k, 1, 0.8, 0.24, 1, 2, 0)
    if card.got then
        ui.draw_text_px(x + 620 * k, y + 16 * k, "RÉCUPÉRÉE", 18 * k, 0.35, 0.9, 0.5, 1, 1, 2)
    elseif card.missable then
        ui.draw_text_px(x + 620 * k, y + 16 * k, "MANQUABLE", 18 * k, 1, 0.45, 0.4, 1, 1, 2)
    end
    for n, line in ipairs(card.lines) do
        ui.draw_text_px(x + 20 * k, y + (22 + 26 * n) * k, line, 19 * k, 1, 1, 1, 1, 0, 0)
    end
end

local cards = vise.memory and vise.ui and vise.ui.draw_text_px and vise.ui.measure_text_px
if cards then
    vise.ui.on_hud(function()
        if not cards then
            return
        end
        local ok, why = pcall(draw_card)
        if not ok then
            cards = false
            log("details under the map's cursor stopped: " .. tostring(why))
        end
    end)
else
    log("this VISE cannot show details under the map's cursor")
end

local cursor = #WEAPONS + 1 -- past the end: waiting for the next pass
local waited, menu_waited = CHECK_S, 0

vise.on_tick(function(dt)
    bridge:poll()
    waited += dt
    menu_waited += dt
    if menu_waited >= 0.25 and bridge:is_dirty() then
        menu_waited = 0
        bridge:sync(false)
    end
    if not vise.native.available() then
        return
    end
    GameUI.update()
    if cards and base == nil then
        find_game()
    end

    local ped = call("PLAYER::PLAYER_PED_ID", "->h")
    if not ped or not vise.native.handle_valid(ped) then
        return
    end
    local styled = make_styles(dt)
    if cursor > #WEAPONS and waited >= CHECK_S then
        waited = 0
        cursor = 1
        full = false
        readable = {}
        for _, inventory in ipairs(INVENTORIES) do
            if call("INVENTORY::_INVENTORY_GET_INVENTORY_IS_VALID", "i32->b", inventory) then
                table.insert(readable, inventory)
            end
        end
        local x, y = call("ENTITY::GET_ENTITY_COORDS", "h,b->v3", ped, true)
        if x and (relist or math.abs(x - sorted_x) + math.abs(y - sorted_y) > REORDER_M) then
            list_nearest(x, y)
        end
    end
    for _ = 1, PER_TICK do
        if cursor > #WEAPONS then
            if unsaved then
                unsaved = false
                if not vise.storage.set("taken", taken) then
                    log("marks not saved")
                end
            end
            return
        end
        local i = cursor
        cursor += 1
        check_owned(i)
        check_blip(i)
        local wanted = shown and WEAPONS[i][3] and (show_taken or not taken[key(i)])
        if wanted and styled and not full and not blips[i] then
            full = not show(i)
        end
    end
end)

vise.on_unload(function()
    GameUI.close_all()
end)
