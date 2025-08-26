local pedCoordsList = Config.pedCoords

local function playEatAnimation()
    local playerPed = PlayerPedId()
    local propModel = "bzzz_foodpack_donut002"
    local animDict = "mp_player_inteat@burger"
    local animName = "mp_player_int_eat_burger"

    RequestAnimDict(animDict)
    while not HasAnimDictLoaded(animDict) do Wait(10) end

    RequestModel(propModel)
    while not HasModelLoaded(propModel) do Wait(10) end

    local x, y, z = table.unpack(GetEntityCoords(playerPed))
    local prop = CreateObject(GetHashKey(propModel), x, y, z + 0.2, true, true, true)
    AttachEntityToEntity(prop, playerPed, GetPedBoneIndex(playerPed, 18905), 0.13, 0.02, 0.02, 0.0, 0.0, 0.0, true, true, false, true, 1, true)
    TaskPlayAnim(playerPed, animDict, animName, 8.0, -8.0, -1, 49, 0, false, false, false)

    lib.progressCircle({
        duration = 4000,
        position = 'middle',
        label = 'Papkáš...',
        useWhileDead = false,
        canCancel = true,
        disable = { car = true, move = false, combat = true }
    })

    ClearPedTasks(playerPed)
    DeleteObject(prop)
end

local function playDrinkAnimation()
    local playerPed = PlayerPedId()
    local propModel = "prop_ld_flow_bottle"
    local animDict = "mp_player_intdrink"
    local animName = "loop"
    RequestAnimDict(animDict)
    while not HasAnimDictLoaded(animDict) do Wait(10) end
    RequestModel(propModel)
    while not HasModelLoaded(propModel) do Wait(10) end

    local x, y, z = table.unpack(GetEntityCoords(playerPed))
    local prop = CreateObject(GetHashKey(propModel), x, y, z + 0.2, true, true, true)
    AttachEntityToEntity(prop, playerPed, GetPedBoneIndex(playerPed, 18905), 0.13, 0.02, 0.02, 0.0, 0.0, 0.0, true, true, false, true, 1, true)
    TaskPlayAnim(playerPed, animDict, animName, 8.0, -8.0, -1, 49, 0, false, false, false)

    lib.progressCircle({
        duration = 4000,
        position = 'middle',
        label = 'Piješ...',
        useWhileDead = false,
        canCancel = true,
        disable = { car = true, move = false, combat = true }
    })

    ClearPedTasks(playerPed)
    DeleteObject(prop)
end

CreateThread(function()
    for _, data in ipairs(pedCoordsList) do
        local pedModel = data.model
        local coords = data.coords

        RequestModel(GetHashKey(pedModel))
        while not HasModelLoaded(GetHashKey(pedModel)) do
            Wait(100)
        end

        local ped = CreatePed(4, GetHashKey(pedModel), coords.x, coords.y, coords.z, coords.w, false, true)
        print('[Degentlan] Spawnuji ped:', pedModel, coords)
        SetEntityInvincible(ped, true)
        FreezeEntityPosition(ped, true)
        SetBlockingOfNonTemporaryEvents(ped, true)
        TaskStartScenarioInPlace(ped, "WORLD_HUMAN_GUARD_STAND", 0, true)

        exports.ox_target:addLocalEntity(ped, {
            {
                name = 'dg_cells_menu',
                icon = 'fa-solid fa-utensils',
                label = 'Kantýna',
                onSelect = function()
                    lib.showContext('dg_cells_menu')
                end
            }
        })
    end

    lib.registerContext({
        id = 'dg_cells_menu',
        title = 'Kantýna',
            options = {
                {
                    title = '🍔 Jídlo',
                    description = 'Požádat o jídlo',
                    onSelect = function()
                        playEatAnimation()
                        TriggerEvent('esx_status:add', 'hunger', 1000000) -- přidá hodně jídla
                    end
                },
                {
                    title = '🥤 Pití',
                    description = 'Požádat o pití',
                    onSelect = function()
                        playDrinkAnimation()
                        TriggerEvent('esx_status:add', 'thirst', 1000000) -- přidá hodně pití
                    end
                }
        }
    })
end)