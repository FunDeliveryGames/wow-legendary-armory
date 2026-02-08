local addonName, AddonTbl = ...

---@type LegendaryArmory
local LegendaryArmory = AddonTbl.LegendaryArmory

---@type Logger
local Logger = LegendaryArmory.Logger
---@type Config
local Config = LegendaryArmory.Config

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
LegendaryArmory.CollectionsExtension.Armory = Armory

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
        "LegendaryArmoryArmoryFrameTemplate")

    self.Frame = frame
end

--- Initialize Armory.
---@param self Armory
---@param CollectionsJournal Frame
function Armory:Init(CollectionsJournal)
    do
        self:CreateArmoryTabButton(CollectionsJournal)
    end

    do
        self:CreateArmoryFrame(CollectionsJournal)
    end
end
