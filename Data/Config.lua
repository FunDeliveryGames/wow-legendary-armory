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
---@field standing number?
---@field indentLevel number?

---@class (exact) LegendaryConfig
---@field expansion number
---@field isItemSet boolean? Whether the legendary is a part of a set. Used to display the set name and display Off Hand items.
---@field itemSetID number?
---@field itemCodeMain number
---@field itemCodeOff number?
---@field appearanceIDMain number Used to display a model for the Legendary. Can be found in Wago [ItemAppearance DB](https://wago.tools/db2/ItemAppearance) using DisplayID from WoWHead.
---@field appearanceIDOff number?
---@field achievement number
---@field guideFrame string?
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
        achievement = 429,
        guideSteps = {
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.lootDrop,
                itemCode = 17204,
                requiredAmount = 1,
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.obtainItem,
                itemCode = 17193,
                requiredAmount = 1
            }
        }
    },
    -- Thunderfury, Blessed Blade of the Windseeker
    {
        expansion = LE_EXPANSION_CLASSIC,
        itemCodeMain = 19019,
        appearanceIDMain = 5353,
        achievement = 428,
        guideSteps = {
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.obtainItem,
                itemCode = 18563,
                requiredAmount = 1
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.obtainItem,
                itemCode = 18564,
                requiredAmount = 1
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.obtainItem,
                itemCode = 17771,
                requiredAmount = 10,
                indentLevel = 1
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.lootDrop,
                itemCode = 19017,
                requiredAmount = 1,
                indentLevel = 1
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 7785
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 7786
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 7787
            },
        }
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
        achievement = 426,
        guideSteps = {
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.lootDrop,
                itemCode = 32837,
                requiredAmount = 1
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.lootDrop,
                itemCode = 32838,
                requiredAmount = 1
            }
        }
    },
    -- Thori'dal, the Stars' Fury
    {
        expansion = LE_EXPANSION_BURNING_CRUSADE,
        itemCodeMain = 34334,
        appearanceIDMain = 8925,
        achievement = 725,
        guideFrame = "LegendaryArmory_GuideFrameThoridalTemplate",
        guideSteps = {
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.lootDrop,
                itemCode = 34334,
                requiredAmount = 1
            }
        }
    },
    -- Val'anyr, Hammer of Ancient Kings
    {
        expansion = LE_EXPANSION_WRATH_OF_THE_LICH_KING,
        itemCodeMain = 46017,
        appearanceIDMain = 11613,
        achievement = 3142,
        guideSteps = {
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.lootDrop,
                itemCode = 45038,
                requiredAmount = 30
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 13622
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 13629
            }
        }
    },
    -- Shadowmourne
    {
        expansion = LE_EXPANSION_WRATH_OF_THE_LICH_KING,
        itemCodeMain = 49623,
        appearanceIDMain = 12136,
        achievement = 4623,
        guideSteps = {
            {
                kind = API.Definitions.GuideStepKind.reputation,
                factionID = 1156,
                standing = 5
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 24545
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.obtainItem,
                itemCode = 49908,
                requiredAmount = 25,
                indentLevel = 1
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.lootDrop,
                itemCode = 49869,
                requiredAmount = 1,
                indentLevel = 1
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.lootDrop,
                itemCode = 50226,
                requiredAmount = 1,
                indentLevel = 1
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.lootDrop,
                itemCode = 50231,
                requiredAmount = 1,
                indentLevel = 1
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 24743
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 24547
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 24749
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 24756
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 24757
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 24548
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.lootDrop,
                itemCode = 50274,
                requiredAmount = 50,
                indentLevel = 1
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 24549
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 24748
            }
        }
    },
    -- Dragonwrath, Tarecgosa's Rest
    {
        expansion = LE_EXPANSION_CATACLYSM,
        itemCodeMain = 71086,
        appearanceIDMain = 15522,
        achievement = 5839,
        guideSteps = {
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 29453
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 29132
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 29134
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 29135
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 29193
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 29194
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 29225
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 29234
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 29239
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 29240
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 29269
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 29270
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 29285
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 29307
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 29312
            }
        }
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
        achievement = 6181,
        guideSteps = {
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 29801
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 29802
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 29934
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 29847
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 30092
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 30093
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 30106
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 30107
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 30108
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 30109
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 30113
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 30116
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 30118
            }
        }
    },
    -- Rae'shalare, Death's Whisper
    {

        expansion = LE_EXPANSION_SHADOWLANDS,
        itemCodeMain = 186414,
        appearanceIDMain = 43276,
        achievement = 15191,
        guideSteps = {
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.lootDrop,
                itemCode = 186414,
                requiredAmount = 1
            }
        }
    },
    -- Nasz'uro, the Unbound Legacy
    {
        expansion = LE_EXPANSION_DRAGONFLIGHT,
        itemCodeMain = 204177,
        appearanceIDMain = 80366,
        achievement = 18256,
        guideSteps = {
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.lootDrop,
                itemCode = 204255,
                requiredAmount = 1
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 74912
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 74913
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 74923
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.obtainItem,
                itemCode = 204832,
                requiredAmount = 1,
                indentLevel = 1
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.obtainItem,
                itemCode = 204854,
                requiredAmount = 1,
                indentLevel = 1
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.obtainItem,
                itemCode = 204856,
                requiredAmount = 1,
                indentLevel = 1
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 74924
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.obtainItem,
                itemCode = 206040,
                requiredAmount = 1
            }
        }
    },
    -- Fyr'alath the Dreamrender
    {
        expansion = LE_EXPANSION_DRAGONFLIGHT,
        itemCodeMain = 206448,
        appearanceIDMain = 81425,
        achievement = 19450,
        guideSteps = {
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.lootDrop,
                itemCode = 207729,
                requiredAmount = 1
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 77093
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 77191
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.obtainItem,
                itemCode = 208577,
                requiredAmount = 1,
                indentLevel = 1
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 77791,
                indentLevel = 2
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 77886,
                indentLevel = 2
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.lootDrop,
                itemCode = 208593,
                requiredAmount = 200,
                indentLevel = 3
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 78159,
                indentLevel = 2
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.obtainItem,
                itemCode = 209351,
                requiredAmount = 1,
                indentLevel = 3
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 78160,
                indentLevel = 2
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.obtainItem,
                itemCode = 208592,
                requiredAmount = 1,
                indentLevel = 1
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 77833,
                indentLevel = 2
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 78155,
                indentLevel = 2
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.obtainItem,
                itemCode = 208581,
                requiredAmount = 20,
                indentLevel = 3
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 78156,
                indentLevel = 2
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.obtainItem,
                itemCode = 210003,
                requiredAmount = 1,
                indentLevel = 3
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 78002,
                indentLevel = 2
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.obtainItem,
                itemCode = 208578,
                requiredAmount = 1,
                indentLevel = 1
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 77835,
                indentLevel = 2
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 78003,
                indentLevel = 2
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.obtainItem,
                itemCode = 208595,
                requiredAmount = 50,
                indentLevel = 3
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 78153,
                indentLevel = 2
            },
            {
                kind = API.Definitions.GuideStepKind.loot,
                action = API.Definitions.GuideStepAction.obtainItem,
                itemCode = 209998,
                requiredAmount = 1,
                indentLevel = 3
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 78154,
                indentLevel = 2
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 77192
            },
            {
                kind = API.Definitions.GuideStepKind.quest,
                action = API.Definitions.GuideStepAction.completeQuest,
                questID = 77193
            }
        }
    }
}

---@class (exact) BossEncounterInfo
---@field instanceID number https://warcraft.wiki.gg/wiki/InstanceID
---@field encounterIndex number Index of the boss encounter in the instance (from 1)

--- Table with data required to retrieve bosses info
-- Indexes: https://warcraft.wiki.gg/wiki/JournalEncounterID
---@type table<number, BossEncounterInfo>
Config.BOSS_ENCOUNTER_INFO = {
    -- Kil'jaeden (Sunwell Plateau)
    [1596] = {
        instanceID = 580, -- https://warcraft.wiki.gg/wiki/InstanceID
        encounterIndex = 6
    }
}
