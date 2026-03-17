local ESX = exports['es_extended']:getSharedObject()

local function isAllowed(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return false end
    local group = xPlayer.getGroup()
    for _, g in ipairs(Config.AllowedGroups) do
        if g == group then return true end
    end
    return false
end

RegisterCommand('bringall', function(source)
    if not isAllowed(source) then
        TriggerClientEvent('ox_lib:notify', source, { type = 'error', description = 'No permission.' })
        return
    end

    local players = ESX.GetPlayers()
    local list = {}

    for _, id in ipairs(players) do
        if id ~= source then
            local xPlayer = ESX.GetPlayerFromId(id)
            if xPlayer then
                list[#list + 1] = { id = id, name = xPlayer.getName() }
            end
        end
    end

    TriggerClientEvent('wokn-bringall:openMenu', source, list)
end, false)

RegisterNetEvent('wokn-bringall:bringPlayers', function(targets)
    local source = source
    if not isAllowed(source) then return end
    TriggerClientEvent('wokn-bringall:getAdminCoords', source, targets)
end)

RegisterNetEvent('wokn-bringall:doTeleport', function(targets, coords)
    local source = source
    if not isAllowed(source) then return end

    for _, id in ipairs(targets) do
        local xTarget = ESX.GetPlayerFromId(id)
        if xTarget then
            TriggerClientEvent('wokn-bringall:teleport', id, coords)
        end
    end
end)
