--!strict
-- Data-driven creature definitions. Add content here; do not hardcode creature
-- rewards or catch chances in client scripts.
-- Visual identity and habitat notes live in CREATURE_ROSTER.md.

export type CreatureDefinition = {
    Id: string,
    Name: string,
    Zone: string,
    Rarity: string,
    CatchChance: number,
    Coins: number,
    SpawnWeight: number,
}

local definitions: {[string]: CreatureDefinition} = {
    -- Zone 1: The Shallows
    sunny_guppy = {
        Id = "sunny_guppy",
        Name = "Sunny Guppy",
        Zone = "The Shallows",
        Rarity = "Common",
        CatchChance = 0.72,
        Coins = 25,
        SpawnWeight = 100,
    },
    coral_crab = {
        Id = "coral_crab",
        Name = "Coral Crab",
        Zone = "The Shallows",
        Rarity = "Common",
        CatchChance = 0.78,
        Coins = 20,
        SpawnWeight = 110,
    },
    bubble_ray = {
        Id = "bubble_ray",
        Name = "Bubble Ray",
        Zone = "The Shallows",
        Rarity = "Uncommon",
        CatchChance = 0.48,
        Coins = 40,
        SpawnWeight = 55,
    },
    prism_jelly = {
        Id = "prism_jelly",
        Name = "Prism Jelly",
        Zone = "The Shallows",
        Rarity = "Rare",
        CatchChance = 0.30,
        Coins = 65,
        SpawnWeight = 25,
    },

    -- Zone 2: Coral Gardens
    bloomback_turtle = {
        Id = "bloomback_turtle",
        Name = "Bloomback Turtle",
        Zone = "Coral Gardens",
        Rarity = "Common",
        CatchChance = 0.72,
        Coins = 80,
        SpawnWeight = 100,
    },
    ribbon_seahorse = {
        Id = "ribbon_seahorse",
        Name = "Ribbon Seahorse",
        Zone = "Coral Gardens",
        Rarity = "Uncommon",
        CatchChance = 0.55,
        Coins = 110,
        SpawnWeight = 55,
    },
    crown_coralfish = {
        Id = "crown_coralfish",
        Name = "Crown Coralfish",
        Zone = "Coral Gardens",
        Rarity = "Rare",
        CatchChance = 0.34,
        Coins = 150,
        SpawnWeight = 25,
    },
    petal_manta = {
        Id = "petal_manta",
        Name = "Petal Manta",
        Zone = "Coral Gardens",
        Rarity = "Epic",
        CatchChance = 0.22,
        Coins = 220,
        SpawnWeight = 12,
    },

    -- Zone 3: Kelp Forest
    leaffin = {
        Id = "leaffin",
        Name = "Leaffin",
        Zone = "Kelp Forest",
        Rarity = "Common",
        CatchChance = 0.74,
        Coins = 145,
        SpawnWeight = 100,
    },
    vineback_eel = {
        Id = "vineback_eel",
        Name = "Vineback Eel",
        Zone = "Kelp Forest",
        Rarity = "Uncommon",
        CatchChance = 0.52,
        Coins = 190,
        SpawnWeight = 55,
    },
    mosscap_octopus = {
        Id = "mosscap_octopus",
        Name = "Mosscap Octopus",
        Zone = "Kelp Forest",
        Rarity = "Rare",
        CatchChance = 0.34,
        Coins = 250,
        SpawnWeight = 25,
    },
    lantern_stagfish = {
        Id = "lantern_stagfish",
        Name = "Lantern Stagfish",
        Zone = "Kelp Forest",
        Rarity = "Epic",
        CatchChance = 0.22,
        Coins = 330,
        SpawnWeight = 12,
    },

    -- Zone 4: Sunken Ruins
    relic_hermit = {
        Id = "relic_hermit",
        Name = "Relic Hermit",
        Zone = "Sunken Ruins",
        Rarity = "Uncommon",
        CatchChance = 0.58,
        Coins = 280,
        SpawnWeight = 55,
    },
    marble_nautilus = {
        Id = "marble_nautilus",
        Name = "Marble Nautilus",
        Zone = "Sunken Ruins",
        Rarity = "Rare",
        CatchChance = 0.38,
        Coins = 350,
        SpawnWeight = 25,
    },
    clockwork_ray = {
        Id = "clockwork_ray",
        Name = "Clockwork Ray",
        Zone = "Sunken Ruins",
        Rarity = "Epic",
        CatchChance = 0.25,
        Coins = 460,
        SpawnWeight = 12,
    },
    oracle_turtle = {
        Id = "oracle_turtle",
        Name = "Oracle Turtle",
        Zone = "Sunken Ruins",
        Rarity = "Legendary",
        CatchChance = 0.13,
        Coins = 650,
        SpawnWeight = 5,
    },

    -- Zone 5: The Deep
    glowtail = {
        Id = "glowtail",
        Name = "Glowtail",
        Zone = "The Deep",
        Rarity = "Uncommon",
        CatchChance = 0.55,
        Coins = 420,
        SpawnWeight = 55,
    },
    echo_squid = {
        Id = "echo_squid",
        Name = "Echo Squid",
        Zone = "The Deep",
        Rarity = "Rare",
        CatchChance = 0.35,
        Coins = 530,
        SpawnWeight = 25,
    },
    glassfin_angler = {
        Id = "glassfin_angler",
        Name = "Glassfin Angler",
        Zone = "The Deep",
        Rarity = "Epic",
        CatchChance = 0.24,
        Coins = 700,
        SpawnWeight = 12,
    },
    titan_drifter = {
        Id = "titan_drifter",
        Name = "Titan Drifter",
        Zone = "The Deep",
        Rarity = "Legendary",
        CatchChance = 0.12,
        Coins = 950,
        SpawnWeight = 5,
    },

    -- Zone 6: Abyssal Trench
    void_jelly = {
        Id = "void_jelly",
        Name = "Void Jelly",
        Zone = "Abyssal Trench",
        Rarity = "Rare",
        CatchChance = 0.30,
        Coins = 700,
        SpawnWeight = 25,
    },
    starfall_manta = {
        Id = "starfall_manta",
        Name = "Starfall Manta",
        Zone = "Abyssal Trench",
        Rarity = "Epic",
        CatchChance = 0.20,
        Coins = 900,
        SpawnWeight = 12,
    },
    abyss_crownfish = {
        Id = "abyss_crownfish",
        Name = "Abyss Crownfish",
        Zone = "Abyssal Trench",
        Rarity = "Legendary",
        CatchChance = 0.11,
        Coins = 1200,
        SpawnWeight = 5,
    },
    trench_colossus = {
        Id = "trench_colossus",
        Name = "Trench Colossus",
        Zone = "Abyssal Trench",
        Rarity = "Mythic",
        CatchChance = 0.07,
        Coins = 1600,
        SpawnWeight = 2,
    },
}

for _, definition in pairs(definitions) do
    table.freeze(definition)
end

return table.freeze(definitions)
