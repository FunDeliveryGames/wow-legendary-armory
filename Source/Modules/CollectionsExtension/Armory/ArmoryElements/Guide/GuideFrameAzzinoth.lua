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

local CHECKMARK_ICON = "|A:common-icon-checkmark:15:15|a"
local CROSS_ICON = "|A:common-icon-redx:15:15|a"

--#endregion

--- Guide step: Complete a quest.
---@class (exact) GuideFrameAzzinoth : GuideFrameBase, GuideFrameAzzinothXml
LegendaryArmory_GuideFrameAzzinothMixin = CreateFromMixins(LegendaryArmory_GuideFrameBaseMixin)

---@param self GuideFrameAzzinoth
---@param guidePanel PreviewGuidePanelXml
function LegendaryArmory_GuideFrameAzzinothMixin:Init(guidePanel)
    -- Logger:Log("[GuideFrameAzzinoth] Init")
    LegendaryArmory_GuideFrameBaseMixin.Init(self, guidePanel)

    do
        local panel = self.BossPoster
        panel.Header:SetText("WANTED")
        panel.Text:SetText(Lockit.UI_GUIDE_AZZINOTH_TITLE)
    end

    do
        local panel = self.BossInfo
        panel.Location:SetText(Lockit.UI_GUIDE_AZZINOTH_LOCATION)
        panel.Instance:SetText(Lockit.UI_GUIDE_AZZINOTH_INSTANCE)
        panel.DropChance:SetText(Lockit.UI_GUIDE_AZZINOTH_DROP_CHANCE)
    end

    do
        local panel = self.DropDetails
        panel.Text:SetText(Lockit.UI_GUIDE_AZZINOTH_DROP_DETAILS)

        ---@type ItemQualityColorData
        local colorData = ColorManager.GetColorDataForItemQuality(Enum.ItemQuality.Legendary)

        do
            local code = ITEM_CODE_MAIN
            panel.MainHand:SetFrameInfo(API.Definitions.CodeType.Item, code)
            local item = Item:CreateFromItemID(code)
            item:ContinueOnItemLoad(function()
                local hasItem = C_Item.GetItemCount(code, true) > 0
                local icon = hasItem and CHECKMARK_ICON or CROSS_ICON
                local text = string.format("%s %s", icon, _G[item:GetInventoryTypeName()])
                panel.MainHand:SetLabelText(text)
                panel.MainHand:SetDesaturated(not hasItem)
            end)

            if colorData then
                panel.MainHand.IconBorder:SetVertexColor(colorData.r, colorData.g, colorData.b)
            else
                panel.MainHand.IconBorder:Hide()
            end
        end

        do
            local code = ITEM_CODE_OFF
            panel.OffHand:SetFrameInfo(API.Definitions.CodeType.Item, code)
            local item = Item:CreateFromItemID(code)
            item:ContinueOnItemLoad(function()
                local hasItem = C_Item.GetItemCount(code, true) > 0
                local icon = hasItem and CHECKMARK_ICON or CROSS_ICON
                local text = string.format("%s %s", icon, _G[item:GetInventoryTypeName()])
                panel.OffHand:SetLabelText(text)
                panel.OffHand:SetDesaturated(not hasItem)
            end)

            if colorData then
                panel.OffHand.IconBorder:SetVertexColor(colorData.r, colorData.g, colorData.b)
            else
                panel.OffHand.IconBorder:Hide()
            end
        end
    end
end

---@param self GuideFrameAzzinoth
function LegendaryArmory_GuideFrameAzzinothMixin:UpdateKillStatus()
    local kjInfo = Config.BOSS_ENCOUNTER_INFO[ILLIDAN_ENCOUNTER_ID]
    local isKilled = API:IsBossKilled(kjInfo)
    local killText = isKilled
        and Lockit.UI_GUIDE_WEEKLY_STATUS_KILLED
        or Lockit.UI_GUIDE_WEEKLY_STATUS_NOT_KILLED
    self.BossInfo.KillStatus:SetText(killText)

    self.BossPoster.Art:SetDesaturated(isKilled)
end

---@param self GuideFrameAzzinoth
function LegendaryArmory_GuideFrameAzzinothMixin:OnShow()
    -- Logger:Log("[GuideFrameAzzinoth] OnShow")

    self:UpdateKillStatus()
end

--#region Xml annotations

--- `LegendaryArmory_GuideFrameAzzinothTemplate`
---@class GuideFrameAzzinothXml : Frame
---@field Title FontString
---@field DropChance FontString
---@field Location FontString
---@field KillStatus FontString
--#endregion
