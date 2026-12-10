--!strict
-- Initial prototype configuration. Values are placeholders until playtested.

local WorldConfig = {
    Prototype = {
        MapName = "VerdantBasin_Prototype",
        TargetFootprintStuds = Vector2.new(600, 600),
        StartingBiome = "VerdantBasin",
    },

    Survival = {
        MaxHealth = 100,
        MaxStamina = 100,
        MaxHunger = 100,
    },
}

return table.freeze(WorldConfig)
