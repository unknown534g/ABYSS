--!strict
-- Data-driven creature definitions. Add content here; do not hardcode creature
-- rewards or catch chances in client scripts.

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
    sunny_guppy = {
        Id = "sunny_guppy",
        Name = "Sunny Guppy",
        Zone = "The Shallows",
        Rarity = "Common",
        CatchChance = 0.72,
        Coins = 25,
        SpawnWeight = 100,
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
    coral_crab = {
        Id = "coral_crab",
        Name = "Coral Crab",
        Zone = "The Shallows",
        Rarity = "Common",
        CatchChance = 0.78,
        Coins = 20,
        SpawnWeight = 110,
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
}

for _, definition in pairs(definitions) do
    table.freeze(definition)
end

return table.freeze(definitions)
