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

local COMPLETE_TEXTURE = "common-icon-checkmark"
local INCOMPLETE_TEXTURE = "common-icon-redx"
--#endregion

--- Guide step: Complete a quest.
---@class (exact) GuideQuestFrame : GuideQuestFrameXml
LegendaryArmory_GuideQuestFrameMixin = {}

---@param self GuideQuestFrame
function LegendaryArmory_GuideQuestFrameMixin:OnLoad()
    -- Logger:Log("[GuideQuestFrame] OnLoad start")
end

---@param self GuideQuestFrame
function LegendaryArmory_GuideQuestFrameMixin:OnShow()
end

---@param self GuideQuestFrame
---@param questID number
---@param action GuideStepAction
function LegendaryArmory_GuideQuestFrameMixin:Init(questID, action)
    -- Logger:Log("[GuideQuestFrame] SetQuest")
    do
        local name = C_QuestLog.GetTitleForQuestID(questID)
        name = _G["NORMAL_FONT_COLOR"]:WrapTextInColorCode(name)

        local locale = action == API.Definitions.GuideStepAction.startQuest
            and Lockit.UI_ARMORY_PREVIEW_GUIDE_QUEST_START_TITLE
            or Lockit.UI_ARMORY_PREVIEW_GUIDE_QUEST_COMPLETE_TITLE
        self.Title:SetText(string.format(locale, name))
    end

    do
        local texture = C_QuestLog.IsQuestFlaggedCompleted(questID) and COMPLETE_TEXTURE
            or INCOMPLETE_TEXTURE

        self.CompleteState:SetAtlas(texture)
    end
end

--#region Xml annotations

--- `LegendaryArmory_GuideQuestFrameTemplate`
---@class GuideQuestFrameXml : Frame
---@field Title FontString
---@field CompleteState Texture
--#endregion
