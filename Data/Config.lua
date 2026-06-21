local addonName, AddonTbl = ...

---@type LA_API
local API = AddonTbl.LA_API

--- Table containing external parameters used by the addon.
---@class Config
local Config = {}
API.Config = Config

--#region Save Data

--- Account Save Data scheme
---@class (exact) LegendaryArmoryAccountData
---@field logsEnabled boolean Whether logs are enabled.
---@field trackingType WaypointTrackingType Type of tracking used to set waypoints.
Config.DEFAULT_ACCOUNT_DATA = {
    logsEnabled = false,
    trackingType = API.Definitions.WaypointTrackingType.superTrack
}

--- Character Save Data
---@class (exact) LegendaryArmoryCharacterData
Config.DEFAULT_CHARACTER_DATA = {
}
--#endregion

---@class (exact) GuideStepConfig
---@field kind GuideStepKind
---@field action GuideStepAction?
---@field questID number?
---@field itemCode number?
---@field requiredAmount number?
---@field factionID number?
---@field rank number?

---@class (exact) LegendaryConfig
---@field expansion number
---@field isItemSet boolean? Whether the legendary is a part of a set. Used to display the set name and display Off Hand items.
---@field itemSetID number?
---@field itemCodeMain number
---@field itemCodeOff number?
---@field appearanceIDMain number Used to display a model for the Legendary. Can be found in Wago [ItemAppearance DB](https://wago.tools/db2/ItemAppearance) using DisplayID from WoWHead.
---@field appearanceIDOff number?
---@field achievement number
---@field guideSteps GuideStepConfig[]

---@type LegendaryConfig[]
Config.LEGENDARIES = {
    -- TBD: Include it or not?
    -- Atiesh, Greatstaff of the Guardian
    -- {
    --     achievement = 425
    -- },
    -- Sulfuras, Hand of Ragnaros
    {
        expansion = LE_EXPANSION_CLASSIC,
        itemCodeMain = 17182,
        appearanceIDMain = 5131,
        achievement = 429
    },
    -- Thunderfury, Blessed Blade of the Windseeker
    {
        expansion = LE_EXPANSION_CLASSIC,
        itemCodeMain = 19019,
        appearanceIDMain = 5353,
        achievement = 428
    },
    -- The Twin Blades of Azzinoth
    {
        expansion = LE_EXPANSION_BURNING_CRUSADE,
        isItemSet = true,
        itemSetID = 699,
        itemCodeMain = 32837,
        itemCodeOff = 32838,
        appearanceIDMain = 8460,
        appearanceIDOff = 8461,
        achievement = 426
    },
    -- Thori'dal, the Stars' Fury
    {
        expansion = LE_EXPANSION_BURNING_CRUSADE,
        itemCodeMain = 34334,
        appearanceIDMain = 8925,
        achievement = 725
    },
    -- Val'anyr, Hammer of Ancient Kings
    {
        expansion = LE_EXPANSION_WRATH_OF_THE_LICH_KING,
        itemCodeMain = 46017,
        appearanceIDMain = 11613,
        achievement = 3142
    },
    -- Shadowmourne
    {
        expansion = LE_EXPANSION_WRATH_OF_THE_LICH_KING,
        itemCodeMain = 49623,
        appearanceIDMain = 12136,
        achievement = 4623,
        guideSteps = {
            -- {
            --     kind = API.Definitions.GuideStepKind.reputation,
            --     factionID = 1156,
            --     rank = 5
            -- },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.startQuest,
                questID = 24545
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.obtainItem,
                itemCode = 49908,
                requiredAmount = 25
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.lootDrop,
                itemCode = 49869,
                requiredAmount = 1
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.lootDrop,
                itemCode = 50226,
                requiredAmount = 1
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.lootDrop,
                itemCode = 50231,
                requiredAmount = 1
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 24545
            }
        }
    },
    -- Dragonwrath, Tarecgosa's Rest
    {
        expansion = LE_EXPANSION_CATACLYSM,
        itemCodeMain = 71086,
        appearanceIDMain = 15522,
        achievement = 5839
    },
    -- Fangs of the Father
    {
        expansion = LE_EXPANSION_CATACLYSM,
        isItemSet = true,
        itemSetID = 1087,
        itemCodeMain = 77949,
        itemCodeOff = 77950,
        appearanceIDMain = 16977,
        appearanceIDOff = 16977,
        achievement = 6181
    },
    -- Rae'shalare, Death's Whisper
    {

        expansion = LE_EXPANSION_SHADOWLANDS,
        itemCodeMain = 186414,
        appearanceIDMain = 43276,
        achievement = 15191
    },
    -- Nasz'uro, the Unbound Legacy
    {
        expansion = LE_EXPANSION_DRAGONFLIGHT,
        itemCodeMain = 204177,
        appearanceIDMain = 80366,
        achievement = 18256
    },
    -- Fyr'alath the Dreamrender
    {
        expansion = LE_EXPANSION_DRAGONFLIGHT,
        itemCodeMain = 206448,
        appearanceIDMain = 81425,
        achievement = 19450
    }
}
