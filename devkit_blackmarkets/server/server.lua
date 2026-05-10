-- ============================================================
--  devkit_blackmarkets  |  server.lua
--  Core server-side logic: market delivery, purchasing,
--  order management, and pickup handling.
-- ============================================================

-- Framework initialisation (globals used by sv_edits.lua too)
ESX    = nil
QBCore = nil

if GetResourceState(Config.ESXgetSharedObject) == "started" then
    ESX = exports[Config.ESXgetSharedObject]:getSharedObject()
elseif GetResourceState(Config.QBCoreGetCoreObject) == "started" then
    QBCore = exports[Config.QBCoreGetCoreObject]:GetCoreObject()
end

-- Active orders indexed by server-side player source
-- Structure: activeOrders[src] = { items = {}, pickupData = {}, readyAt = number }
local activeOrders = {}

-- ============================================================
--  Send market data (positions + blips only) to requesting client
-- ============================================================
RegisterNetEvent("devkit_blackmarkets:requestMarkets", function()
    local src          = source
    local clientMarkets = {}

    for key, market in pairs(Config.Markets) do
        clientMarkets[key] = {
            Label = market.Label,
            Blip  = market.Blip,
            Pos   = market.Pos,
        }
    end

    TriggerClientEvent("devkit_blackmarkets:sendMarkets", src, clientMarkets)
    Log("MARKETS", ("Sent %d markets to player"):format(#clientMarkets), src)
end)

-- ============================================================
--  Return shop items + accepted currencies to the requesting client
-- ============================================================
lib.callback.register("devkit_blackmarkets:shopItems", function(src, marketName)
    local market = Config.Markets[marketName]
    if not market then
        Log("SHOP", ("Unknown market requested: %s"):format(tostring(marketName)), src)
        return nil
    end

    Log("SHOP", ("Opened shop: %s"):format(marketName), src)
    return {
        items      = market.Items,
        currencies = market.Currencies,
    }
end)

-- ============================================================
--  Process a cart purchase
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

    -- Build a lookup for O(1) validation
    local validItems = {}
    for _, shopItem in ipairs(market.Items) do
        validItems[shopItem.item] = shopItem.price
    end

    -- Validate every cart item and calculate total using server-side prices
    local total    = 0
    local verified = {}
    for _, cartItem in ipairs(cartItems) do
        local serverPrice = validItems[cartItem.item]
        if not serverPrice then
            TriggerClientEvent("devkit_blackmarketsCL:notify", src,
                "One or more items are not available at this market.", "error")
            Log("CHEAT", ("Invalid item in cart: %s"):format(tostring(cartItem.item)), src)
            return
        end

        local qty = math.max(1, math.min(tonumber(cartItem.count) or 1, 150))
        total = total + (serverPrice * qty)
        table.insert(verified, { item = cartItem.item, count = qty, price = serverPrice, label = cartItem.label })
    end

    -- Validate that the requested payment method is accepted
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

    -- Check funds
    if not HasEnoughMoney(src, payMethod, total) then
        local currencyLabel = payMethod
        for _, currency in ipairs(market.Currencies) do
            if currency.name == payMethod then currencyLabel = currency.label break end
        end
        TriggerClientEvent("devkit_blackmarketsCL:notify", src,
            Config.Notifications.not_enough:format(currencyLabel), "error")
        return
    end

    -- Deduct funds and create order
    RemoveMoney(src, payMethod, total)
    Log("PURCHASE", ("$%d via '%s' at '%s'"):format(total, payMethod, marketName), src)

    local readyDelay = market.ReadyTime or 0
    activeOrders[src] = {
        items      = verified,
        pickupData = market.Pickup,
        readyAt    = GetGameTimer() + readyDelay,
        readyDelay = readyDelay,
    }

    TriggerClientEvent("devkit_blackmarkets:orderCreated", src, readyDelay, market.Pickup)
    TriggerClientEvent("devkit_blackmarketsCL:notify", src, Config.Notifications.order_placed, "success")
end)

-- ============================================================
--  Player picks up their order
-- ============================================================
RegisterNetEvent("devkit_blackmarkets:pickupOrder", function()
    local src   = source
    local order = activeOrders[src]

    if not order then
        TriggerClientEvent("devkit_blackmarketsCL:notify", src, "You have no pending order.", "error")
        return
    end

    -- Enforce server-side ready time
    if order.readyDelay > 0 and GetGameTimer() < order.readyAt then
        TriggerClientEvent("devkit_blackmarketsCL:notify", src, Config.Notifications.not_ready, "error")
        return
    end

    -- Give all purchased items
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
