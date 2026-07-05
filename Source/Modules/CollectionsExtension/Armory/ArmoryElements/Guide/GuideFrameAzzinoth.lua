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

local ITEM_CODE_MAIN = 32837
local ITEM_CODE_OFF = 32838

local ILLIDAN_ENCOUNTER_ID = 1590

--#endregion

---@class (exact) GuideFrameAzzinoth : GuideFrameBase, GuideFrameAzzinothXml
LegendaryArmory_GuideFrameAzzinothMixin = CreateFromMixins(LegendaryArmory_GuideFrameBaseMixin)

---@param self GuideFrameAzzinoth
function LegendaryArmory_GuideFrameAzzinothMixin:Init()
    -- Logger:Log("[GuideFrameAzzinoth] Init")

    self:InitStage1()

    self.stageFrames = {
        self.Stage1
    }

    LegendaryArmory_GuideFrameBaseMixin.Init(self)
end

---@param self GuideFrameAzzinoth
function LegendaryArmory_GuideFrameAzzinothMixin:InitStage1()
    local stageFrame = self.Stage1

    do
        ---@type CustomActionWidget
        local widget = stageFrame.StageTarget.MainHand
        local code = ITEM_CODE_MAIN
        widget:SetFrameInfo(API.Definitions.CodeType.Item, code)

        local item = Item:CreateFromItemID(code)
        item:ContinueOnItemLoad(function()
            local hasItem = C_Item.GetItemCount(code, true) > 0
            local icon = hasItem and self:GetCheckmarkIcon() or self:GetRedCrossIcon()
            local text = string.format("%s %s (%s)",
                icon,
                string.format(Lockit.UI_GUIDE_LOOT_ITEM, item:GetItemName()),
                _G[item:GetInventoryTypeName()])
            widget:SetLabelText(text)
            widget:SetDesaturated(not hasItem)
            widget:DisplayBorderForQuality(item:GetItemQualityColor())
        end)
    end

    do
        ---@type CustomActionWidget
        local widget = stageFrame.StageTarget.OffHand
        local code = ITEM_CODE_OFF
        widget:SetFrameInfo(API.Definitions.CodeType.Item, code)

        local item = Item:CreateFromItemID(code)
        item:ContinueOnItemLoad(function()
            local hasItem = C_Item.GetItemCount(code, true) > 0
            local icon = hasItem and self:GetCheckmarkIcon() or self:GetRedCrossIcon()
            local text = string.format("%s %s (%s)",
                icon,
                string.format(Lockit.UI_GUIDE_LOOT_ITEM, item:GetItemName()),
                _G[item:GetInventoryTypeName()])
            widget:SetLabelText(text)
            widget:SetDesaturated(not hasItem)
            widget:DisplayBorderForQuality(item:GetItemQualityColor())
        end)
    end

    do
        local panel = stageFrame.BossPoster
        panel.Header:SetText("WANTED")
        panel.Text:SetText(Lockit.UI_GUIDE_AZZINOTH_TITLE)
    end

    do
        local panel = stageFrame.BossInfo
        panel.Location:SetText(Lockit.UI_GUIDE_AZZINOTH_LOCATION)
        panel.Instance:SetText(Lockit.UI_GUIDE_AZZINOTH_INSTANCE)
        panel.DropChance:SetText(Lockit.UI_GUIDE_AZZINOTH_DROP_CHANCE)
    end
end

---@param self GuideFrameAzzinoth
function LegendaryArmory_GuideFrameAzzinothMixin:UpdateKillStatus()
    local kjInfo = Config.BOSS_ENCOUNTER_INFO[ILLIDAN_ENCOUNTER_ID]
    local isKilled = API:IsBossKilled(kjInfo)
    local killText = isKilled
        and Lockit.UI_GUIDE_WEEKLY_STATUS_KILLED
        or Lockit.UI_GUIDE_WEEKLY_STATUS_NOT_KILLED
    self.Stage1.BossInfo.KillStatus:SetText(killText)

    self.Stage1.BossPoster.Art:SetDesaturated(isKilled)
end

---@param self GuideFrameAzzinoth
function LegendaryArmory_GuideFrameAzzinothMixin:OnShow()
    -- Logger:Log("[GuideFrameAzzinoth] OnShow")

    self:UpdateKillStatus()
end

--#region Xml annotations

--- `LegendaryArmory_GuideFrameAzzinothTemplate`
---@class GuideFrameAzzinothXml : GuideFrameBaseXml
---@field Title FontString
---@field DropChance FontString
---@field Location FontString
---@field KillStatus FontString
--#endregion
