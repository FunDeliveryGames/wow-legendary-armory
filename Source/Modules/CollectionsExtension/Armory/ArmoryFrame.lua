local addonName, AddonTbl = ...

---@type LegendaryArmory
local LegendaryArmory = AddonTbl.LegendaryArmory

---@type Logger
local Logger = LegendaryArmory.Logger
---@type Config
local Config = LegendaryArmory.Config

--#region Constants

--#endregion

--- A list with all Delves displayed in the EncounterJournal.
---@class (exact) ArmoryFrame : ArmoryFrameXml
LegendaryArmory_ArmoryFrameMixin = {}

---@param self ArmoryFrame
function LegendaryArmory_ArmoryFrameMixin:OnLoad()
    Logger:Log("[ArmoryFrame] OnLoad start")

    -- self.Title:SetText(_G["DELVES_LABEL"])
end

---@param self ArmoryFrame
function LegendaryArmory_ArmoryFrameMixin:OnEvent(event, ...)
    -- Logger:Log("[ArmoryFrame] OnEvent start")
end

---@param self ArmoryFrame
function LegendaryArmory_ArmoryFrameMixin:OnShow()
    -- Logger:Log("[ArmoryFrame] OnShow start")
end

---@param self ArmoryFrame
function LegendaryArmory_ArmoryFrameMixin:OnHide()
    --Logger:Log("[ArmoryFrame] OnHide start")
end

--#region Xml annotations

--- `LegendaryArmoryArmoryFrameTemplate`
---@class ArmoryFrameXml : Frame
---@field Title FontString
--#endregion
