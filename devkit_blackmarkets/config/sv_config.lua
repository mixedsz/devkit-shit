-- ============================================================
--  devkit_blackmarkets  |  Server Config
--  Add / remove markets here. All keys must be unique strings.
-- ============================================================

Config.Markets = {

    -- --------------------------------------------------------
    --  Example market: Sandy Shores arms dealer
    --  Duplicate this block and give it a unique key to add
    --  more locations.
    -- --------------------------------------------------------
    ["sandy_arms"] = {
        Label = "Sandy Shores Black Market",

        -- Map blip shown to all players
        Blip = {
            sprite     = 459,    -- gun icon
            display    = 4,
            scale      = 0.8,
            colour     = 1,      -- red
            shortRange = true,
            name       = "Black Market",
        },

        -- World positions where the shop marker is drawn.
        -- Each entry is a vector3. Add multiple coords to have
        -- several entry points for the same market.
        Pos = {
            vector3(1962.0, 3740.9, 32.3),
        },

        -- Items available to purchase at this market.
        -- 'item' must match your inventory item name exactly.
        Items = {
            { item = "weapon_pistol",        label = "Pistol",            price = 5000  },
            { item = "weapon_pistol_mk2",    label = "Pistol Mk II",      price = 8500  },
            { item = "weapon_combatpistol",  label = "Combat Pistol",     price = 6000  },
            { item = "weapon_smg",           label = "SMG",               price = 12000 },
            { item = "weapon_microsmg",      label = "Micro SMG",         price = 10000 },
            { item = "weapon_assaultrifle",  label = "Assault Rifle",     price = 25000 },
            { item = "weapon_carbinerifle",  label = "Carbine Rifle",     price = 22000 },
            { item = "weapon_shotgun",       label = "Pump Shotgun",      price = 8000  },
            { item = "weapon_sniperrifle",   label = "Sniper Rifle",      price = 35000 },
            { item = "ammo-9",               label = "9mm Ammo (50)",     price = 400   },
            { item = "ammo-45",              label = ".45 Ammo (50)",     price = 450   },
            { item = "ammo-rifle",           label = "Rifle Ammo (50)",   price = 650   },
            { item = "ammo-rifle2",          label = "Rifle Ammo II (50)",price = 800   },
            { item = "ammo-50",              label = ".50 Ammo (50)",     price = 900   },
            { item = "ammo-38",              label = ".38 Ammo (50)",     price = 350   },
            { item = "armor",                label = "Light Armor",       price = 3000  },
            { item = "armor2",               label = "Medium Armor",      price = 6000  },
            { item = "armor3",               label = "Heavy Armor",       price = 10000 },
        },

        -- Payment currencies accepted at this market.
        -- 'name' = the money account name in ESX/QBCore.
        -- Common values: "cash", "black_money", "bank"
        Currencies = {
            { name = "cash",        label = "Cash"        },
            { name = "black_money", label = "Dirty Money" },
        },

        -- NPC that spawns at the pickup location.
        -- 'coords' uses vector4 (x, y, z, heading).
        Pickup = {
            coords   = vector4(1960.5, 3737.2, 32.3, 270.0),
            pedModel = "g_m_y_armgoon_01",
        },

        -- Milliseconds before the order is ready for pickup.
        -- Set to 0 for instant pickup.
        ReadyTime = 0,
    },

    -- --------------------------------------------------------
    --  Second market example: Paleto Bay
    -- --------------------------------------------------------
    ["paleto_arms"] = {
        Label = "Paleto Bay Black Market",

        Blip = {
            sprite     = 459,
            display    = 4,
            scale      = 0.8,
            colour     = 1,
            shortRange = true,
            name       = "Black Market",
        },

        Pos = {
            vector3(-340.0, 6089.0, 31.5),
        },

        Items = {
            { item = "weapon_pistol",       label = "Pistol",          price = 5500  },
            { item = "weapon_smg",          label = "SMG",             price = 13000 },
            { item = "weapon_assaultrifle", label = "Assault Rifle",   price = 27000 },
            { item = "weapon_shotgun",      label = "Pump Shotgun",    price = 9000  },
            { item = "ammo-9",              label = "9mm Ammo (50)",   price = 500   },
            { item = "ammo-rifle",          label = "Rifle Ammo (50)", price = 750   },
            { item = "armor",               label = "Light Armor",     price = 3500  },
            { item = "armor2",              label = "Medium Armor",    price = 7000  },
        },

        Currencies = {
            { name = "cash",        label = "Cash"        },
            { name = "black_money", label = "Dirty Money" },
        },

        Pickup = {
            coords   = vector4(-343.0, 6086.5, 31.5, 90.0),
            pedModel = "g_m_y_lost_01",
        },

        ReadyTime = 30000, -- 30 second delay before pickup
    },

}
