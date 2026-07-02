local addonName, AddonTbl = ...

---@type LA_API
local API = AddonTbl.LA_API

--- Table containing internal variables, enums, etc.
---@class Definitions
local Definitions = {}
API.Definitions = Definitions

--- Game entity ID type used to retrieve its data from the Blizzard API. Primarly used for displaying tooltips of the corresponding type.
---@class (exact) CodeType
---@field Item string Alias for `item`.
---@field Spell string Alias for `spell`.
---@field Currency string Alias for `currency`.
---@field Achievement string Alias for `achievement`.
---@field Toy string Alias for `toy`.
Definitions.CodeType = {
    Item = "item",
    Spell = "spell",
    Currency = "currency",
    Achievement = "achievement",
    Toy = "toy"
}
setmetatable(Definitions.CodeType, {
    __tostring = function()
        return "CodeType"
    end
})

--- Table of Blizzard AddOns which are loaded on demand. Used to initialize addon modules.
---@class (exact) DependencyAddonName
---@field collectionsJournal string `Blizzard_Collections`
---@field tomtom string `TomTom`
---@field mpe string `MapPinEnhanced`
Definitions.DependencyAddonName = {
    collectionsJournal = "Blizzard_Collections",
    tomtom = "TomTom",
    mpe = "MapPinEnhanced"
}

---@class (exact) Link
---@field name string
---@field url string

---@class (exact) Links
---@field CurseForge Link
---@field Wago Link
---@field WoWInt Link
---@field GitHub Link
Definitions.Links = {
    CurseForge = {
        name = "CurseForge",
        url = "https://www.curseforge.com/wow/addons/delve-companion"
    },
    Wago = {
        name = "Wago.io",
        url = "https://addons.wago.io/addons/delve-companion"
    },
    WoWInt = {
        name = "WoW Interface",
        url = "https://www.wowinterface.com/downloads/fileinfo.php?id=26915#info"
    },
    GitHub = {
        name = "GitHub",
        url = "https://github.com/FunDeliveryGames/wow-legendary-armor"
    }
}

---@class ButtonAlias
Definitions.ButtonAlias = {
    leftClick = "LeftButton",
    rightClick = "RightButton"
}

---@class (exact) WaypointTrackingType
---@field superTrack number
---@field tomtom number
---@field mpe number
Definitions.WaypointTrackingType = {
    superTrack = 1,
    tomtom = 2,
    mpe = 3
}

---@class AddonEvents
Definitions.Events = {
    SETTING_CHANGE = "LegendaryArmory.SettingChange", -- Whenever any addon setting is changed.
}

---@class (exact) GuideStepKind
---@field quest number
---@field loot number
---@field reputation number
Definitions.GuideStepKind = {
    quest = 1,
    loot = 2,
    reputation = 3
}

---@class (exact) GuideStepAction
---@field startQuest number
---@field completeQuest number
---@field lootDrop number
---@field obtainItem number
---@field reachLevel number
Definitions.GuideStepAction = {
    startQuest = 1,
    completeQuest = 2,
    lootDrop = 3,
    obtainItem = 4,
    reachLevel = 5
}
