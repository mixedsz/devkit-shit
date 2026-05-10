-- Framework detection
local ESX    = nil
local QBCore = nil

if GetResourceState(Config.ESXgetSharedObject) == "started" then
    ESX = exports[Config.ESXgetSharedObject]:getSharedObject()
elseif GetResourceState(Config.QBCoreGetCoreObject) == "started" then
    QBCore = exports[Config.QBCoreGetCoreObject]:GetCoreObject()
end

-- Market state
local markets  = {}
local isLoaded = false
local blips    = {}

function RequestBlackMarkets()
    TriggerServerEvent("devkit_blackmarkets:requestMarkets")
end

function ClearBlackMarketBlips()
    for _, blip in ipairs(blips) do
        if DoesBlipExist(blip) then
            RemoveBlip(blip)
        end
    end
    blips = {}
end

RegisterNetEvent("devkit_blackmarkets:sendMarkets")
AddEventHandler("devkit_blackmarkets:sendMarkets", function(data)
    markets  = data or {}
    isLoaded = true
    ClearBlackMarketBlips()

    for _, market in pairs(markets) do
        if market.Blip and market.Pos then
            for _, pos in ipairs(market.Pos) do
                local blip = AddBlipForCoord(pos)
                SetBlipSprite(blip,       market.Blip.sprite     or 459)
                SetBlipDisplay(blip,      market.Blip.display    or 4)
                SetBlipScale(blip,        market.Blip.scale      or 0.8)
                SetBlipColour(blip,       market.Blip.colour     or 3)
                SetBlipAsShortRange(blip, market.Blip.shortRange ~= false)
                BeginTextCommandSetBlipName("STRING")
                AddTextComponentString(market.Blip.name or "Black Market")
                EndTextCommandSetBlipName(blip)
                table.insert(blips, blip)
            end
        end
    end
end)

-- Wait for player loaded before requesting markets
CreateThread(function()
    if ESX then
        RegisterNetEvent("esx:playerLoaded")
        AddEventHandler("esx:playerLoaded", function(xPlayer)
            if xPlayer then RequestBlackMarkets() end
        end)
    elseif QBCore then
        RegisterNetEvent("QBCore:Client:OnPlayerLoaded")
        AddEventHandler("QBCore:Client:OnPlayerLoaded", function()
            RequestBlackMarkets()
        end)
    end
end)

AddEventHandler("onResourceStart", function(resourceName)
    if GetCurrentResourceName() ~= resourceName then return end
    RequestBlackMarkets()
end)

-- Cart state
local cart = {}

RegisterNUICallback("escape", function(data, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({ type = "close" })
end)

RegisterNUICallback("putcart", function(data, cb)
    table.insert(cart, {
        item  = data.item,
        label = data.label,
        id    = data.id,
        price = data.price,
    })
    cb(cart)
end)

RegisterNUICallback("removecart", function(data, cb)
    for i, cartItem in ipairs(cart) do
        if cartItem.item == data.item then
            table.remove(cart, i)
            break
        end
    end
    cb(cart)
end)

RegisterNUICallback("emptycart", function(data, cb)
    cart = {}
end)

RegisterNUICallback("notify", function(data, cb)
    Config.Notify(data.msg, "info")
end)

RegisterNUICallback("buyCart", function(data, cb)
    TriggerServerEvent("devkit_blackmarkets:buyCart", data)
    cart = {}
    if cb then cb({ success = true }) end
end)

function OpenShopMenu(marketName)
    local result = lib.callback.await("devkit_blackmarkets:shopItems", 5000, marketName)
    if not result then return end

    local items      = result.items      or {}
    local currencies = result.currencies or {}
    local shopItems  = {}

    for _, item in ipairs(items) do
        table.insert(shopItems, {
            label = item.label,
            item  = item.item,
            price = item.price,
        })
    end

    SetNuiFocus(true, true)
    SendNUIMessage({
        type         = "shop",
        result       = shopItems,
        owner        = false,
        name         = marketName,
        currencies   = currencies,
        imageBaseUrl = Config.InventoryImgUrl,
    })
end

-- Marker interaction state
local isInMarker    = false
local currentMarket = nil
local currentAction = nil
local markerData    = {}

AddEventHandler("devkit_blackmarkets:hasEnteredMarker", function(marketKey)
    SetTextComponentFormat("STRING")
    AddTextComponentString(Config.Notifications.press_menu)
    DisplayHelpTextFromStringLabel(0, 0, 1, -1)
    currentAction = "shop_menu"
    markerData    = { market = marketKey }
end)

AddEventHandler("devkit_blackmarkets:hasExitedMarker", function(marketKey)
    currentAction = nil
    ClearHelp(true)
end)

-- Marker draw + proximity detection
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)

        if not isLoaded then
            Citizen.Wait(500)
        else
            local playerCoords = GetEntityCoords(PlayerPedId())
            local inMarker     = false
            local nearestKey   = nil

            for marketKey, market in pairs(markets) do
                if market.Pos then
                    for _, pos in ipairs(market.Pos) do
                        local dist = #(playerCoords - pos)

                        if dist < Config.DrawDistance then
                            DrawMarker(
                                Config.Type,
                                pos.x, pos.y, pos.z + 0.08,
                                0.0, 0.0, 0.0,
                                0.0, 0.0, 0.0,
                                Config.Size.x, Config.Size.y, Config.Size.z,
                                Config.Color.r, Config.Color.g, Config.Color.b,
                                100, false, true, 2, false, false, false, false
                            )

                            if dist < Config.Size.x then
                                inMarker      = true
                                nearestKey    = marketKey
                                currentMarket = marketKey
                            end
                        end
                    end
                end
            end

            if inMarker and not isInMarker then
                isInMarker = true
                TriggerEvent("devkit_blackmarkets:hasEnteredMarker", nearestKey)
            end

            if not inMarker and isInMarker then
                isInMarker = false
                TriggerEvent("devkit_blackmarkets:hasExitedMarker", currentMarket)
            end
        end
    end
end)

-- Key press detection
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)

        if currentAction ~= nil then
            if IsControlJustReleased(0, 38) then
                if currentAction == "shop_menu" then
                    OpenShopMenu(markerData.market)
                end
                currentAction = nil
            end
        else
            Citizen.Wait(500)
        end
    end
end)

-- Order system state
local pickupPed      = nil
local pickupBlip     = nil
local orderReady     = false
local orderReadyTime = 0

RegisterNetEvent("devkit_blackmarkets:orderCreated")
AddEventHandler("devkit_blackmarkets:orderCreated", function(readyDelay, pickupData)
    if not pickupData then return end

    orderReady     = false
    orderReadyTime = GetGameTimer() + readyDelay

    if DoesBlipExist(pickupBlip) then
        RemoveBlip(pickupBlip)
        pickupBlip = nil
    end

    pickupBlip = AddBlipForCoord(pickupData.coords.x, pickupData.coords.y, pickupData.coords.z)
    SetBlipSprite(pickupBlip,  568)
    SetBlipDisplay(pickupBlip, 4)
    SetBlipScale(pickupBlip,   1.0)
    SetBlipColour(pickupBlip,  5)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString(Config.Notifications.pick_up_blip)
    EndTextCommandSetBlipName(pickupBlip)

    SpawnPickupPed(pickupData)

    if readyDelay > 0 then
        Citizen.CreateThread(function()
            while not orderReady do
                Citizen.Wait(1000)
                if GetGameTimer() >= orderReadyTime then
                    orderReady = true
                    Config.Notify(Config.Notifications.items_ready, "success")
                    SetNewWaypoint(pickupData.coords.x, pickupData.coords.y)
                end
            end
        end)
    else
        orderReady = true
        Config.Notify("Items are instantly ready at the pickup spot!", "success")
        SetNewWaypoint(pickupData.coords.x, pickupData.coords.y)
    end
end)

RegisterNetEvent("devkit_blackmarkets:orderPickedUp")
AddEventHandler("devkit_blackmarkets:orderPickedUp", function()
    if DoesBlipExist(pickupBlip) then
        RemoveBlip(pickupBlip)
        pickupBlip = nil
    end

    if DoesEntityExist(pickupPed) then
        DeleteEntity(pickupPed)
        pickupPed = nil
    end

    orderReady     = false
    orderReadyTime = 0
end)

function SpawnPickupPed(data)
    if DoesEntityExist(pickupPed) then
        DeleteEntity(pickupPed)
        pickupPed = nil
    end

    local modelHash = GetHashKey(data.pedModel)
    RequestModel(modelHash)

    local startTime = GetGameTimer()
    while not HasModelLoaded(modelHash) do
        Citizen.Wait(10)
        if GetGameTimer() - startTime > 10000 then return end
    end

    pickupPed = CreatePed(
        4, modelHash,
        data.coords.x, data.coords.y, data.coords.z - 1.0, data.coords.w,
        false, true
    )

    if DoesEntityExist(pickupPed) then
        SetEntityAsMissionEntity(pickupPed, true, true)
        SetBlockingOfNonTemporaryEvents(pickupPed, true)
        SetEntityInvincible(pickupPed, true)
        FreezeEntityPosition(pickupPed, true)
    end
end

-- Pickup ped proximity + interaction
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)

        if pickupPed and DoesEntityExist(pickupPed) then
            local playerCoords = GetEntityCoords(PlayerPedId())
            local pedCoords    = GetEntityCoords(pickupPed)
            local dist         = #(playerCoords - pedCoords)

            if dist < 2.0 then
                if orderReady then
                    SetTextComponentFormat("STRING")
                    AddTextComponentString("Press ~INPUT_CONTEXT~ to pick up your order.")
                    DisplayHelpTextFromStringLabel(0, 0, 1, -1)

                    if IsControlJustReleased(0, 38) then
                        TriggerServerEvent("devkit_blackmarkets:pickupOrder")
                    end
                else
                    SetTextComponentFormat("STRING")
                    AddTextComponentString(Config.Notifications.not_ready)
                    DisplayHelpTextFromStringLabel(0, 0, 1, -1)
                end
            end
        else
            Citizen.Wait(1000)
        end
    end
end)
