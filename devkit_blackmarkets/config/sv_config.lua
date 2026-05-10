-- ============================================================
--  devkit_blackmarkets  |  Server Config
-- ============================================================
--
--  SaleType options per market:
--    "direct"  = items given instantly on purchase, no NPC/blip
--    "pickup"  = NPC spawns at Pickup.coords, player collects there
--
--  Pickup.ReadyTime = ms delay before order is collectible (0 = instant)
-- ============================================================

Config.Markets = {

    ["Sandy Arms"] = {
        Label    = "Sandy Shores Black Market",
        SaleType = "direct",

        Blip = {
            sprite     = 459,
            scale      = 0.8,
            colour     = 1,
            shortRange = true,
            name       = "Black Market",
        },

        Pos = {
            vector3(1962.0, 3740.9, 32.3),
        },

        Currencies = {
            { name = "cash",        label = "Cash"        },
            { name = "black_money", label = "Dirty Money" },
        },

        Items = {
            { item = "weapon_pistol",        label = "Pistol",             price = 5000  },
            { item = "weapon_pistol_mk2",    label = "Pistol Mk II",       price = 8500  },
            { item = "weapon_combatpistol",  label = "Combat Pistol",      price = 6000  },
            { item = "weapon_smg",           label = "SMG",                price = 12000 },
            { item = "weapon_microsmg",      label = "Micro SMG",          price = 10000 },
            { item = "weapon_assaultrifle",  label = "Assault Rifle",      price = 25000 },
            { item = "weapon_carbinerifle",  label = "Carbine Rifle",      price = 22000 },
            { item = "weapon_shotgun",       label = "Pump Shotgun",       price = 8000  },
            { item = "weapon_sniperrifle",   label = "Sniper Rifle",       price = 35000 },
            { item = "ammo-9",               label = "9mm Ammo (50)",      price = 400   },
            { item = "ammo-45",              label = ".45 Ammo (50)",      price = 450   },
            { item = "ammo-38",              label = ".38 Ammo (50)",      price = 350   },
            { item = "ammo-50",              label = ".50 Ammo (50)",      price = 900   },
            { item = "ammo-rifle",           label = "Rifle Ammo (50)",    price = 650   },
            { item = "ammo-rifle2",          label = "Rifle Ammo II (50)", price = 800   },
            { item = "armor",                label = "Light Armor",        price = 3000  },
            { item = "armor2",               label = "Medium Armor",       price = 6000  },
            { item = "armor3",               label = "Heavy Armor",        price = 10000 },
        },
    },

    ["Paleto Bay"] = {
        Label    = "Paleto Bay Black Market",
        SaleType = "pickup",

        Blip = {
            sprite     = 459,
            scale      = 0.8,
            colour     = 1,
            shortRange = true,
            name       = "Black Market",
        },

        Pos = {
            vector3(-340.0, 6089.0, 31.5),
        },

        Currencies = {
            { name = "cash",        label = "Cash"        },
            { name = "black_money", label = "Dirty Money" },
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

        Pickup = {
            coords    = vector4(-343.0, 6086.5, 31.5, 90.0),
            pedModel  = "g_m_y_lost_01",
            ReadyTime = 30000,  -- 30 second delay before pickup
        },
    },

}
