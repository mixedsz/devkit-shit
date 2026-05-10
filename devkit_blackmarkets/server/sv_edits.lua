-- ============================================================
--  devkit_blackmarkets  |  sv_edits.lua
--  Framework-specific money and inventory helpers.
--  Edit these functions if you use a custom economy or
--  inventory system.
-- ============================================================

-- HasEnoughMoney(src, method, amount)
--   Returns true if the player has at least `amount` of the
--   given currency `method` (e.g. "cash", "black_money").
function HasEnoughMoney(src, method, amount)
    if ESX then
        local xPlayer = ESX.GetPlayerFromId(src)
        if not xPlayer then return false end

        if method == "cash" then
            return xPlayer.getMoney() >= amount
        else
            local account = xPlayer.getAccount(method)
            return account ~= nil and account.money >= amount
        end

    elseif QBCore then
        local Player = QBCore.Functions.GetPlayer(src)
        if not Player then return false end

        if Config.QBVersion == "new" then
            local balance = Player.PlayerData.money[method] or 0
            return balance >= amount
        else
            return Player.Functions.GetMoney(method) >= amount
        end
    end

    return false
end

-- RemoveMoney(src, method, amount)
--   Deducts `amount` of `method` currency from the player.
function RemoveMoney(src, method, amount)
    if ESX then
        local xPlayer = ESX.GetPlayerFromId(src)
        if not xPlayer then return end

        if method == "cash" then
            xPlayer.removeMoney(amount)
        else
            xPlayer.removeAccountMoney(method, amount)
        end

    elseif QBCore then
        local Player = QBCore.Functions.GetPlayer(src)
        if not Player then return end

        if Config.QBVersion == "new" then
            Player.Functions.RemoveMoney(method, amount, "blackmarket_purchase")
        else
            Player.Functions.RemoveMoney(method, amount)
        end
    end
end

-- GiveItem(src, item, count)
--   Adds `count` of `item` to the player's inventory.
function GiveItem(src, item, count)
    if ESX then
        local xPlayer = ESX.GetPlayerFromId(src)
        if not xPlayer then return end
        xPlayer.addInventoryItem(item, count)

    elseif QBCore then
        local Player = QBCore.Functions.GetPlayer(src)
        if not Player then return end

        Player.Functions.AddItem(item, count)

        -- Notify the client inventory UI about the new item
        if Config.QBVersion == "new" then
            local itemData = QBCore.Shared.Items[item]
            if itemData then
                TriggerClientEvent("inventory:client:ItemBox", src, itemData, "add", count)
            end
        else
            TriggerClientEvent("QBCore:Notify", src,
                ("Received %dx %s"):format(count, item), "success")
        end
    end
end
