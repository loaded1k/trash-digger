local cooldowns = {} -- cooldowns[netId] = os.time() + Config.Cooldown

local function notify(src, msg, ntype)
    TriggerClientEvent('ox_lib:notify', src, {
        title = 'Trash Dig',
        description = msg,
        type = ntype or 'inform'
    })
end

local function weightedPick(loot)
    local total = 0
    for _, v in ipairs(loot) do
        total = total + (v.weight or 1)
    end

    local roll = math.random() * total
    local running = 0

    for _, v in ipairs(loot) do
        running = running + (v.weight or 1)
        if roll <= running then
            return v
        end
    end

    return loot[#loot]
end

lib.callback.register('trashdig:canDig', function(src, netId)
    netId = tonumber(netId)
    if not netId then
        return false, 'Invalid trash.'
    end

    local now = os.time()
    local untilTime = cooldowns[netId]
    if untilTime and now < untilTime then
        local remaining = untilTime - now
        return false, ('This one was searched recently. Try again in %ss.'):format(remaining)
    end

    if Config.RequiredItem then
        local count = exports.ox_inventory:Search(src, 'count', Config.RequiredItem) or 0
        if count < 1 then
            return false, ('You need %s.'):format(Config.RequiredItem)
        end
    end

    if Config.ConsumeItem then
        local count = exports.ox_inventory:Search(src, 'count', Config.ConsumeItem) or 0
        if count < 1 then
            return false, ('You need %s.'):format(Config.ConsumeItem)
        end
    end

    return true, 'ok'
end)

RegisterNetEvent('trashdig:finishDig', function(netId)
    local src = source
    netId = tonumber(netId)
    if not netId then return end

    local now = os.time()
    local untilTime = cooldowns[netId]
    if untilTime and now < untilTime then
        notify(src, 'Someone already searched this recently.', 'error')
        return
    end

    -- Optional consume item
    if Config.ConsumeItem then
        local removed = exports.ox_inventory:RemoveItem(src, Config.ConsumeItem, 1)
        if not removed then
            notify(src, ('You need %s.'):format(Config.ConsumeItem), 'error')
            return
        end
    end

    -- Start cooldown
    cooldowns[netId] = now + (Config.Cooldown or 600)

    -- Chance to find nothing
    if math.random() < (Config.NothingChance or 0.0) then
        notify(src, 'You found nothing useful.', 'inform')
        return
    end

    if not Config.Loot or #Config.Loot < 1 then
        notify(src, 'Loot table is empty.', 'error')
        return
    end

    -- Pick loot
    local pick = weightedPick(Config.Loot)
    if not pick or not pick.item then
        notify(src, 'You found nothing useful.', 'inform')
        return
    end

    local amount = math.random(pick.min or 1, pick.max or 1)

    local added = exports.ox_inventory:AddItem(src, pick.item, amount)
    if not added then
        notify(src, 'Your inventory is full.', 'error')
        return
    end

    notify(src, ('You found x%s %s.'):format(amount, pick.item), 'success')
end)
