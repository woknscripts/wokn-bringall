RegisterNetEvent('wokn-bringall:openMenu', function(players)
    if not players or #players == 0 then
        lib.notify({ type = 'error', description = 'No players online.' })
        return
    end

    local options = {}

    for _, p in ipairs(players) do
        options[#options + 1] = {
            type = 'checkbox',
            label = ('[%d] %s'):format(p.id, p.name),
            id = p.id,
            checked = false
        }
    end

    local result = lib.inputDialog('Bring All', options)

    if not result then return end

    local targets = {}

    for i, p in ipairs(players) do
        if result[i] == true then
            targets[#targets + 1] = p.id
        end
    end

    if #targets == 0 then
        lib.notify({ type = 'error', description = 'No players selected.' })
        return
    end

    TriggerServerEvent('wokn-bringall:bringPlayers', targets)
end)

RegisterNetEvent('wokn-bringall:getAdminCoords', function(targets)
    local coords = GetEntityCoords(PlayerPedId())
    TriggerServerEvent('wokn-bringall:doTeleport', targets, coords)
end)

RegisterNetEvent('wokn-bringall:teleport', function(coords)
    local ped = PlayerPedId()
    SetEntityCoords(ped, coords.x + math.random(-2, 2), coords.y + math.random(-2, 2), coords.z, false, false, false, false)
end)
