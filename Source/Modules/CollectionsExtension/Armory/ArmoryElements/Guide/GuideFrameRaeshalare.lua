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

local SYLVANAS_ENCOUNTER_ID = 2441

local ITEM_CODE_RAESHALARE = 186414

--#endregion

--- Guide step: Complete a quest.
---@class (exact) GuideFrameRaeshalare : GuideFrameBase, GuideFrameRaeshalareXml
LegendaryArmory_GuideFrameRaeshalareMixin = CreateFromMixins(LegendaryArmory_GuideFrameBaseMixin)

---@param self GuideFrameRaeshalare
function LegendaryArmory_GuideFrameRaeshalareMixin:Init()
    -- Logger:Log("[GuideFrameRaeshalare] Init")

    self:InitStage1()

    self.stageFrames = {
        self.Stage1
    }

    LegendaryArmory_GuideFrameBaseMixin.Init(self)
end

---@param self GuideFrameRaeshalare
function LegendaryArmory_GuideFrameRaeshalareMixin:InitStage1()
    local stageFrame = self.Stage1

    do
        ---@type CustomActionWidget
        local widget = stageFrame.StageTarget.Bow
        local code = ITEM_CODE_RAESHALARE
        widget:SetFrameInfo(API.Definitions.CodeType.Item, code)

        local item = Item:CreateFromItemID(code)
        item:ContinueOnItemLoad(function()
            local hasItem = C_Item.GetItemCount(code, true) > 0
            local icon = hasItem and self:GetCheckmarkIcon() or self:GetRedCrossIcon()
            local text = string.format("%s %s",
                icon,
                string.format(Lockit.UI_GUIDE_LOOT_ITEM, item:GetItemName()))
            widget:SetLabelText(text)
            widget:SetDesaturated(not hasItem)
            widget:DisplayBorderForQuality(item:GetItemQualityColor())
        end)
    end

    do
        local panel = stageFrame.BossPoster
        panel.Header:SetText("WANTED")
        panel.Text:SetText(Lockit.UI_GUIDE_RAESHALARE_TITLE)
    end

    do
        local panel = stageFrame.BossInfo
        panel.Location:SetText(Lockit.UI_GUIDE_RAESHALARE_LOCATION)
        panel.Instance:SetText(Lockit.UI_GUIDE_RAESHALARE_INSTANCE)
        panel.DropChance:SetText(Lockit.UI_GUIDE_RAESHALARE_DROP_CHANCE)
    end
end

---@param self GuideFrameRaeshalare
function LegendaryArmory_GuideFrameRaeshalareMixin:UpdateKillStatus()
    local kjInfo = Config.BOSS_ENCOUNTER_INFO[SYLVANAS_ENCOUNTER_ID]
    local isKilled = API:IsBossKilled(kjInfo)
    local killText = isKilled
        and Lockit.UI_GUIDE_WEEKLY_STATUS_KILLED
        or Lockit.UI_GUIDE_WEEKLY_STATUS_NOT_KILLED
    self.Stage1.BossInfo.KillStatus:SetText(killText)

    self.Stage1.BossPoster.Art:SetDesaturated(isKilled)
end

---@param self GuideFrameRaeshalare
function LegendaryArmory_GuideFrameRaeshalareMixin:OnShow()
    -- Logger:Log("[GuideFrameRaeshalare] OnShow")

    self:UpdateKillStatus()
end

--#region Xml annotations

--- `LegendaryArmory_GuideFrameRaeshalareTemplate`
---@class GuideFrameRaeshalareXml : GuideFrameBaseXml
---@field Title FontString
---@field DropChance FontString
---@field Location FontString
---@field KillStatus FontString
--#endregion
