local digging = false

local function notify(msg, ntype)
    lib.notify({
        title = 'Trash Dig',
        description = msg,
        type = ntype or 'inform'
    })
end

local function playAnim()
    local dict = 'amb@prop_human_bum_bin@base'
    local anim = 'base'
    lib.requestAnimDict(dict)
    TaskPlayAnim(cache.ped, dict, anim, 8.0, 8.0, -1, 1, 0, false, false, false)
end

local function stopAnim()
    ClearPedTasks(cache.ped)
end

local function doDig(entity)
    if digging then return end
    if not DoesEntityExist(entity) then return end

    digging = true

    local netId = NetworkGetNetworkIdFromEntity(entity)

    local ok, reason = lib.callback.await('trashdig:canDig', false, netId)
    if not ok then
        notify(reason or 'You can’t dig here right now.', 'error')
        digging = false
        return
    end

    playAnim()

    local success = lib.progressBar({
        duration = Config.DigTime,
        label = 'Digging through trash...',
        useWhileDead = false,
        canCancel = true,
        disable = { move = true, car = true, combat = true },
    })

    stopAnim()

    if not success then
        notify('Cancelled.', 'error')
        digging = false
        return
    end

    TriggerServerEvent('trashdig:finishDig', netId)
    digging = false
end

CreateThread(function()
    exports.ox_target:addModel(Config.TrashModels, {
        {
            name = 'trashdig_dig',
            icon = 'fa-solid fa-trash',
            label = 'Dig through trash',
            distance = 1.6,
            onSelect = function(data)
                doDig(data.entity)
            end
        }
    })
end)
