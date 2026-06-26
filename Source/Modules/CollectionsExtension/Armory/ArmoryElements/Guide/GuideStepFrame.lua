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

local STEP_TITLE_INDENT = 10

local LOCKIT_QUEST_TITLE_MASK = "CONFIG_QUEST_%s_TITLE"
--#endregion

--- Guide step: Complete a quest.
---@class (exact) GuideStepFrame : GuideStepFrameXml
LegendaryArmory_GuideStepFrameMixin = {}

---@param self GuideStepFrame
---@param data GuideStepConfig
function LegendaryArmory_GuideStepFrameMixin:Init(data)
    -- Logger:Log("[GuideStepFrame] Init")

    do
        self.Title:SetWidth(340)
        self.Title:SetText("GUIDE_STEP")
        self.Title:ClearAllPoints()
        self.Title:SetPoint("LEFT")
    end

    local stepKind = data.kind

    if stepKind == API.Definitions.GuideStepKind.quest then
        self:SetQuest(data.questID, data.action)
    elseif stepKind == API.Definitions.GuideStepKind.loot then
        self:SetLoot(data.itemCode, data.action, data.requiredAmount)
    elseif stepKind == API.Definitions.GuideStepKind.reputation then
        self:SetReputation(data.factionID, data.standing)
    else
        Logger:Log("[GuideStepFrame] Unknown step kind `%s`", stepKind)
    end

    if data.indentLevel ~= nil then
        self:AddTitleIndent(data.indentLevel)
    end
end

---@param self GuideStepFrame
---@param questID number
---@param action GuideStepAction
function LegendaryArmory_GuideStepFrameMixin:SetQuest(questID, action)
    local locale = action == API.Definitions.GuideStepAction.startQuest
        and Lockit.UI_ARMORY_PREVIEW_GUIDE_QUEST_START_TITLE
        or Lockit.UI_ARMORY_PREVIEW_GUIDE_QUEST_COMPLETE_TITLE

    do
        local localeKey = string.format(LOCKIT_QUEST_TITLE_MASK, questID)
        local title = Lockit[localeKey] or "UNKNOWN_ERROR"

        title = _G["NORMAL_FONT_COLOR"]:WrapTextInColorCode(title)
        self.Title:SetText(string.format(locale, title))
    end

    self:MarkComplete(C_QuestLog.IsQuestFlaggedCompleted(questID))
end

---@param self GuideStepFrame
---@param itemCode number
---@param action GuideStepAction
---@param requiredAmount number
function LegendaryArmory_GuideStepFrameMixin:SetLoot(itemCode, action, requiredAmount)
    local currentAmount = C_Item.GetItemCount(itemCode, true)

    local item = Item:CreateFromItemID(itemCode)
    item:ContinueOnItemLoad(function()
        local name = item:GetItemQualityColor().color:WrapTextInColorCode(item:GetItemName())
        local locale = action == API.Definitions.GuideStepAction.lootDrop
            and Lockit.UI_ARMORY_PREVIEW_GUIDE_LOOT_TITLE
            or Lockit.UI_ARMORY_PREVIEW_GUIDE_OBTAIN_TITLE

        local text = string.format(locale, name, currentAmount, requiredAmount)
        self.Title:SetText(text)
    end)

    self:MarkComplete(currentAmount >= requiredAmount)
end

---@param self GuideStepFrame
---@param factionID number
---@param requiredStanding number
function LegendaryArmory_GuideStepFrameMixin:SetReputation(factionID, requiredStanding)
    local info = C_Reputation.GetFactionDataByID(factionID)
    if not info then
        return
    end

    local standing = _G["NORMAL_FONT_COLOR"]:WrapTextInColorCode(_G["FACTION_STANDING_LABEL" .. requiredStanding])
    local factionName = _G["NORMAL_FONT_COLOR"]:WrapTextInColorCode(info.name)
    local text = string.format(Lockit.UI_ARMORY_PREVIEW_GUIDE_REPUTATION_TITLE, standing, factionName)
    self.Title:SetText(text)

    self:MarkComplete(info.currentStanding >= requiredStanding)
end

---@param self GuideStepFrame
---@param isComplete boolean
function LegendaryArmory_GuideStepFrameMixin:MarkComplete(isComplete)
    local texture = isComplete and COMPLETE_TEXTURE or INCOMPLETE_TEXTURE
    self.CompleteState:SetAtlas(texture)
end

---@param self GuideStepFrame
---@param indentLevel number
function LegendaryArmory_GuideStepFrameMixin:AddTitleIndent(indentLevel)
    local xOffset = STEP_TITLE_INDENT * indentLevel
    self.Title:ClearAllPoints()
    self.Title:SetPoint("LEFT", xOffset, 0)
    self.Title:SetWidth(self.Title:GetWidth() - xOffset)

    local text = string.format(" - %s", self.Title:GetText())
    self.Title:SetText(text)
end

--#region Xml annotations

--- `LegendaryArmory_GuideStepFrameTemplate`
---@class GuideStepFrameXml : Frame
---@field Title FontString
---@field CompleteState Texture
--#endregion
