-- ============================================================
--  devkit_blackmarkets  |  server.lua
-- ============================================================

ESX    = nil
QBCore = nil

if GetResourceState(Config.ESXgetSharedObject) == "started" then
    ESX = exports[Config.ESXgetSharedObject]:getSharedObject()
elseif GetResourceState(Config.QBCoreGetCoreObject) == "started" then
    QBCore = exports[Config.QBCoreGetCoreObject]:GetCoreObject()
end

-- Active pickup orders indexed by source
local activeOrders = {}

-- ============================================================
--  Send market positions + blips to client
-- ============================================================
RegisterNetEvent("devkit_blackmarkets:requestMarkets", function()
    local src           = source
    local clientMarkets = {}

    for key, market in pairs(Config.Markets) do
        clientMarkets[key] = {
            Label = market.Label,
            Blip  = market.Blip,
            Pos   = market.Pos,
        }
    end

    TriggerClientEvent("devkit_blackmarkets:sendMarkets", src, clientMarkets)
    Log("MARKETS", ("Sent %d markets"):format(#clientMarkets), src)
end)

-- ============================================================
--  Return shop items + accepted currencies to client
-- ============================================================
lib.callback.register("devkit_blackmarkets:shopItems", function(src, marketName)
    local market = Config.Markets[marketName]
    if not market then
        Log("SHOP", ("Unknown market: %s"):format(tostring(marketName)), src)
        return nil
    end

    Log("SHOP", ("Opened: %s"):format(marketName), src)
    return {
        items      = market.Items,
        currencies = market.Currencies,
    }
end)

-- ============================================================
--  Process cart purchase
-- ============================================================
RegisterNetEvent("devkit_blackmarkets:buyCart", function(data)
    local src        = source
    local marketName = data.Zone
    local payMethod  = data.payMethod
    local cartItems  = data.Cart

    if not cartItems or #cartItems == 0 then return end

    local market = Config.Markets[marketName]
    if not market then
        TriggerClientEvent("devkit_blackmarketsCL:notify", src, "Unknown market.", "error")
        return
    end

    -- Build server-side price lookup
    local validItems = {}
    for _, shopItem in ipairs(market.Items) do
        validItems[shopItem.item] = shopItem.price
    end

    -- Validate items and calculate total using server-side prices
    local total    = 0
    local verified = {}
    for _, cartItem in ipairs(cartItems) do
        local serverPrice = validItems[cartItem.item]
        if not serverPrice then
            TriggerClientEvent("devkit_blackmarketsCL:notify", src,
                "One or more items are not available at this market.", "error")
            Log("CHEAT", ("Invalid item: %s"):format(tostring(cartItem.item)), src)
            return
        end

        local qty = math.max(1, tonumber(cartItem.count) or 1)
        total = total + (serverPrice * qty)
        table.insert(verified, {
            item  = cartItem.item,
            count = qty,
            price = serverPrice,
            label = cartItem.label,
        })
    end

    -- Validate payment method is accepted by this market
    local methodAllowed = false
    for _, currency in ipairs(market.Currencies) do
        if currency.name == payMethod then
            methodAllowed = true
            break
        end
    end

    if not methodAllowed then
        TriggerClientEvent("devkit_blackmarketsCL:notify", src, "Payment method not accepted.", "error")
        return
    end

    -- Check player funds
    if not HasEnoughMoney(src, payMethod, total) then
        local currencyLabel = payMethod
        for _, currency in ipairs(market.Currencies) do
            if currency.name == payMethod then currencyLabel = currency.label break end
        end
        TriggerClientEvent("devkit_blackmarketsCL:notify", src,
            Config.Notifications.not_enough:format(currencyLabel), "error")
        return
    end

    RemoveMoney(src, payMethod, total)
    Log("PURCHASE", ("$%d via '%s' at '%s'"):format(total, payMethod, marketName), src)

    -- -------------------------------------------------------
    --  Direct sale: give items immediately, no pickup needed
    -- -------------------------------------------------------
    if market.SaleType == "direct" then
        for _, cartItem in ipairs(verified) do
            GiveItem(src, cartItem.item, cartItem.count)
            Log("GIVE_ITEM", ("Gave %dx %s"):format(cartItem.count, cartItem.item), src)
        end
        TriggerClientEvent("devkit_blackmarketsCL:notify", src, Config.Notifications.bought, "success")
        return
    end

    -- -------------------------------------------------------
    --  Pickup sale: store order, spawn NPC at pickup point
    -- -------------------------------------------------------
    local pickup    = market.Pickup or {}
    local readyTime = pickup.ReadyTime or 0

    activeOrders[src] = {
        items      = verified,
        pickupData = pickup,
        readyAt    = GetGameTimer() + readyTime,
        readyDelay = readyTime,
    }

    TriggerClientEvent("devkit_blackmarkets:orderCreated", src, readyTime, pickup)
    TriggerClientEvent("devkit_blackmarketsCL:notify", src, Config.Notifications.order_placed, "success")
end)

-- ============================================================
--  Player collects their pickup order
-- ============================================================
RegisterNetEvent("devkit_blackmarkets:pickupOrder", function()
    local src   = source
    local order = activeOrders[src]

    if not order then
        TriggerClientEvent("devkit_blackmarketsCL:notify", src, "You have no pending order.", "error")
        return
    end

    if order.readyDelay > 0 and GetGameTimer() < order.readyAt then
        TriggerClientEvent("devkit_blackmarketsCL:notify", src, Config.Notifications.not_ready, "error")
        return
    end

    for _, cartItem in ipairs(order.items) do
        GiveItem(src, cartItem.item, cartItem.count)
        Log("GIVE_ITEM", ("Gave %dx %s"):format(cartItem.count, cartItem.item), src)
    end

    activeOrders[src] = nil
    TriggerClientEvent("devkit_blackmarkets:orderPickedUp", src)
    TriggerClientEvent("devkit_blackmarketsCL:notify", src, Config.Notifications.bought, "success")
end)

-- ============================================================
--  Cleanup on disconnect
-- ============================================================
AddEventHandler("playerDropped", function()
    activeOrders[source] = nil
end)
