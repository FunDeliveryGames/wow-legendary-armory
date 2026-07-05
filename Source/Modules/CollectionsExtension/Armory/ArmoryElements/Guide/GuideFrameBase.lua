local addonName, AddonTbl = ...

---@type LA_API
local API = AddonTbl.LA_API

---@type Logger
local Logger = API.Logger
---@type Config
local Config = API.Config
---@type Lockit
local Lockit = API.Lockit

--#region Constants

--#endregion

--- Guide frames' base Mixin.
---@class (exact) GuideFrameBase : GuideFrameBaseXml
---@field stageFrames GuideFrameBase[]
---@field displayedStage number
LegendaryArmory_GuideFrameBaseMixin = {}

---@param self GuideFrameBase
function LegendaryArmory_GuideFrameBaseMixin:Init()
    self.displayedStage = 1
    self.stageFrames[self.displayedStage]:Show()
end

--- Changes the displayed Guide stage
---@param self GuideFrameBase
function LegendaryArmory_GuideFrameBaseMixin:DisplayStage(number)
    if number < 1 or number > #self.stageFrames then
        Logger:Log("[GuideFrameBase] Attempt to display incorrect stage: %d. Should be [1; %d]!",
            number, #self.stageFrames)
        return
    end

    self.stageFrames[self.displayedStage]:Hide()
    self.stageFrames[number]:Show()
    self.displayedStage = number
end

---@param self GuideFrameBase
---@return number stagesCount Number of stages in the Guide
function LegendaryArmory_GuideFrameBaseMixin:GetStagesCount()
    return #self.stageFrames
end

---@param self GuideFrameBase
---@return number current Number of the displayed stage
function LegendaryArmory_GuideFrameBaseMixin:GetDisplayedStage()
    return self.displayedStage
end

---@param self GuideFrameBase
function LegendaryArmory_GuideFrameBaseMixin:GetCheckmarkIcon(size)
    local width, height = size or 15, size or 15
    return string.format(Lockit.CHECKMARK_ICON, width, height)
end

---@param self GuideFrameBase
function LegendaryArmory_GuideFrameBaseMixin:GetRedCrossIcon(size)
    local width, height = size or 15, size or 15
    return string.format(Lockit.CROSS_ICON, width, height)
end

--#region Xml annotations

--- `LegendaryArmory_GuideFrameBaseTemplate`
---@class GuideFrameBaseXml : Frame
--#endregion
