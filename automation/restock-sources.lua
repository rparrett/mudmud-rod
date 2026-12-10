-- Remove the short-lived RobRodMod-derived name if this catalog is hot-reloaded.
rod.restock_sources.dspots = nil

local defaults = {
    ds_shelf = {
        kind = "container",
        room = "The Dragon's Hoard",
        keyword = "shelf",
    },
    ds_donation = {
        kind = "container",
        room = "The Dragon's Hoard",
        keyword = "donation",
    },

    dh_xygian = { kind = "shop", room = "Xygian's Mystical Objects" },
    dh_zelah = { kind = "shop", room = "Zelah's Apothecary" },
    dh_poshir = { kind = "shop", room = "Poshir's Scrolls" },
    dh_marsel = { kind = "shop", room = "Quills and Parchments" },
    dh_grillek = { kind = "shop", room = "The Carnivore's Delight" },
    dh_nimmith = { kind = "shop", room = "The Darkhaven Bakery" },
    dh_matilda = { kind = "shop", room = "Matilda's Dairy Products" },
    dh_deren = { kind = "shop", room = "The Young Adventurer's Necessities" },
    dh_farsel = { kind = "shop", room = "The Darkhaven Courier" },
    dh_roichlen = { kind = "shop", room = "The Mortar and Pestle" },

    caornell = { kind = "shop", room = "The Green Man..." },
}

for name, definition in pairs(defaults) do
    rod.restock_sources[name] = rod.restock_sources[name] or definition
end
