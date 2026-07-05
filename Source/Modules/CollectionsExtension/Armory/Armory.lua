local addonName, AddonTbl = ...

---@type LA_API
local API = AddonTbl.LA_API

---@type Logger
local Logger = API.Logger
---@type Config
local Config = API.Config

--#region Constants

---@type string
local ARMORY_TAB_PARENT_KEY = "ArmoryTab"

---@type integer
local CJ_ARMORY_TAB_BUTTON_ID = 7
--#endregion

---@class Armory
---@field Frame ArmoryFrame
---@field TabButton Button
local Armory = {}
API.CollectionsExtension.Armory = Armory

--- Create a tab button in CollectionsJournal to open Armory.
---@param self Armory
---@param CollectionsJournal Frame
function Armory:CreateArmoryTabButton(CollectionsJournal)
    ---@type Button
    local button = CreateFrame("Button", "$parent." .. ARMORY_TAB_PARENT_KEY, CollectionsJournal,
        "CollectionsJournalTab")
    button:SetParentKey(ARMORY_TAB_PARENT_KEY)
    button:SetText(_G["LOOT_JOURNAL_LEGENDARIES"])
    button:SetID(CJ_ARMORY_TAB_BUTTON_ID)

    self.TabButton = button
end

--- Create Armory frame in CollectionsJournal.
---@param self Armory
---@param CollectionsJournal Frame
function Armory:CreateArmoryFrame(CollectionsJournal)
    ---@type ArmoryFrame
    local frame = CreateFrame("Frame", "$parent.ArmoryFrame", CollectionsJournal,
        "LegendaryArmory_ArmoryFrameTemplate")

    self.Frame = frame
end

-- Some quests are different for Alliance and Horde. By default, Config is set for Alliance. This function override all questIDs to if the character is Horde.
---@param self Armory
function Armory:OverrideFactionQuests()
    -- Logger:Log("[Armory] Checking faction")
    local faction = UnitFactionGroup("player")

    if faction and faction == "Horde" then
        -- Logger:Log("Horde detected")
        -- Dragonwrath
        do
            local guide = Config.LEGENDARIES[7].guideSteps
            if guide then
                guide[1].questID = 29452
                guide[2].questID = 29129
                guide[#guide - 1].questID = 29308
                guide[#guide].questID = 29309
            end
        end
    end
end

--- Initialize Armory.
---@param self Armory
---@param CollectionsJournal Frame
function Armory:Init(CollectionsJournal)
    -- Logger:Log("[Armory] Init!")
    self:OverrideFactionQuests()

    do
        self:CreateArmoryTabButton(CollectionsJournal)
    end

    do
        self:CreateArmoryFrame(CollectionsJournal)
    end
end
