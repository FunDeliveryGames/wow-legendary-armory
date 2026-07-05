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

---@class (exact) LegendaryAppearanceData
---@field id number Used to display a model for the Legendary. Can be found in Wago [ItemAppearance DB](https://wago.tools/db2/ItemAppearance) using DisplayID from WoWHead.
---@field slot string [InventorySlotID](https://warcraft.wiki.gg/wiki/InventorySlotID)
---@field posX number
---@field posY number
---@field viewportScale number
---@field zoom number?

---@class (exact) LegendaryConfig
---@field expansion number
---@field isItemSet boolean? Whether the legendary is a part of a set. Used to display the set name and display Off Hand items.
---@field itemSetID number?
---@field itemCodeMain number
---@field itemCodeOff number?
---@field appearanceMain LegendaryAppearanceData
---@field appearanceOff? LegendaryAppearanceData
---@field achievement number
---@field guideFrame string?
---@field guideSteps GuideStepConfig[]?
-- ---@field classes string[] Add classes https://warcraft.wiki.gg/wiki/ClassID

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
        appearanceMain = {
            id = 5131,
            posX = 25,
            posY = 140,
            viewportScale = 5,
            slot = "MAINHANDSLOT"
        },
        achievement = 429,
        guideFrame = "LegendaryArmory_GuideFrameSulfurasTemplate"
    },
    -- Thunderfury, Blessed Blade of the Windseeker
    {
        expansion = LE_EXPANSION_CLASSIC,
        itemCodeMain = 19019,
        appearanceMain = {
            id = 5353,
            posX = 0,
            posY = -10,
            viewportScale = 6,
            zoom = 0.6,
            slot = "MAINHANDSLOT"
        },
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
        appearanceMain = {
            id = 8460,
            posX = -20,
            posY = 60,
            viewportScale = 6.5,
            zoom = 0.5,
            customRotation = {
                x = 0,
                y = 0,
                z = 0,
                rotationRad = 1.57,
                pitch = 0.9
            },
            slot = "MAINHANDSLOT"
        },
        appearanceOff = {
            id = 8460, -- 8461? Model is the same so seems no difference.
            posX = 20,
            posY = 60,
            viewportScale = 6.5,
            zoom = 0.5,
            customRotation = {
                x = 0,
                y = 0,
                z = 0,
                rotationRad = 1.57,
                pitch = -0.9
            },
            slot = "MAINHANDSLOT"
        },
        achievement = 426,
        guideFrame = "LegendaryArmory_GuideFrameAzzinothTemplate"
    },
    -- Thori'dal, the Stars' Fury
    {
        expansion = LE_EXPANSION_BURNING_CRUSADE,
        itemCodeMain = 34334,
        appearanceMain = {
            id = 8925,
            posX = 10,
            posY = 20,
            viewportScale = 3.7,
            slot = "MAINHANDSLOT"
        },
        achievement = 725,
        guideFrame = "LegendaryArmory_GuideFrameThoridalTemplate"
    },
    -- Val'anyr, Hammer of Ancient Kings
    {
        expansion = LE_EXPANSION_WRATH_OF_THE_LICH_KING,
        itemCodeMain = 46017,
        appearanceMain = {
            id = 11613,
            posX = 10,
            posY = 90,
            viewportScale = 4.7,
            slot = "MAINHANDSLOT"
        },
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
        appearanceMain = {
            id = 12136,
            posX = 50,
            posY = 75,
            viewportScale = 4.7,
            slot = "MAINHANDSLOT"
        },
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
        appearanceMain = {
            id = 15522,
            posX = 50,
            posY = 130,
            viewportScale = 5,
            zoom = 0.8,
            slot = "MAINHANDSLOT"
        },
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
        appearanceMain = {
            id = 16977,
            posX = -110,
            posY = 110,
            viewportScale = 6.5,
            zoom = 0.7,
            customRotation = {
                x = 0,
                y = 0,
                z = 0,
                rotationRad = 1.57,
                pitch = 0.9
            },
            slot = "MAINHANDSLOT"
        },
        appearanceOff = {
            id = 16977,
            posX = 120,
            posY = 20,
            viewportScale = 6.5,
            zoom = 0.7,
            customRotation = {
                x = 0,
                y = 0,
                z = 0,
                rotationRad = -1.57,
                pitch = 0.9
            },
            slot = "MAINHANDSLOT"
        },
        -- appearanceIDMain = 16977,
        -- appearanceIDOff = 16977,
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
        appearanceMain = {
            id = 43276,
            posX = 0,
            posY = 10,
            viewportScale = 4,
            slot = "MAINHANDSLOT"
        },
        achievement = 15191,
        guideFrame = "LegendaryArmory_GuideFrameRaeshalareTemplate"
    },
    -- Nasz'uro, the Unbound Legacy
    {
        expansion = LE_EXPANSION_DRAGONFLIGHT,
        itemCodeMain = 204177,
        appearanceMain = {
            id = 80366,
            posX = -30,
            posY = 110,
            viewportScale = 5,
            slot = "MAINHANDSLOT"
        },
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
        appearanceMain = {
            id = 81425,
            posX = 0,
            posY = 110,
            viewportScale = 4,
            slot = "MAINHANDSLOT"
        },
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

--- Table with data required to retrieve bosses info.
--- Indexes: https://warcraft.wiki.gg/wiki/JournalEncounterID
---@type table<number, BossEncounterInfo>
Config.BOSS_ENCOUNTER_INFO = {
    -- Kil'jaeden (Sunwell Plateau)
    [1596] = {
        instanceID = 580,
        encounterIndex = 6
    },
    -- Sylvanas (Sanctum of Domination)
    [2441] = {
        instanceID = 2450,
        encounterIndex = 10
    },
    -- Illidan (Black Temple)
    [1590] = {
        instanceID = 564,
        encounterIndex = 9
    },
    -- Ragnaros (Molten Core)
    [1528] = {
        instanceID = 409,
        encounterIndex = 10
    }
}
