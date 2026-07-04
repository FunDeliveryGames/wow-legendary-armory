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

local ITEM_CODE_EYE = 17204
local ITEM_CODE_HAMMER = 17193

local REQUIRED_EYE = 1
local REQUIRED_HAMMER = 1

local RAGNAROS_ENCOUNTER_ID = 1528

local CHECKMARK_ICON = "|A:common-icon-checkmark:15:15|a"
local CROSS_ICON = "|A:common-icon-redx:15:15|a"

--#endregion

--- Guide step: Complete a quest.
---@class (exact) GuideFrameSulfuras : GuideFrameBase, GuideFrameSulfurasXml
LegendaryArmory_GuideFrameSulfurasMixin = CreateFromMixins(LegendaryArmory_GuideFrameBaseMixin)

---@param self GuideFrameSulfuras
function LegendaryArmory_GuideFrameSulfurasMixin:OnShow()
    -- Logger:Log("[GuideFrameSulfuras] OnShow")

    self:UpdateKillStatus()
end

---@param self GuideFrameSulfuras
function LegendaryArmory_GuideFrameSulfurasMixin:Init()
    -- Logger:Log("[GuideFrameSulfuras] Init")

    -- self:InitStage1()
    self:InitStage2()

    self.Stage2:Show()

    -- do
    --     local panel = self.DropDetails
    --     panel.Text:SetText(Lockit.UI_GUIDE_AZZINOTH_DROP_DETAILS)


    --     do
    --         local code = ITEM_CODE_HAMMER
    --         panel.OffHand:SetFrameInfo(API.Definitions.CodeType.Item, code)
    --         local item = Item:CreateFromItemID(code)
    --         item:ContinueOnItemLoad(function()
    --             local hasItem = C_Item.GetItemCount(code, true) > 0
    --             local icon = hasItem and CHECKMARK_ICON or CROSS_ICON
    --             local text = string.format("%s %s", icon, _G[item:GetInventoryTypeName()])
    --             panel.OffHand:SetLabelText(text)
    --             panel.OffHand:SetDesaturated(not hasItem)
    --         end)

    --         if colorData then
    --             panel.OffHand.IconBorder:SetVertexColor(colorData.r, colorData.g, colorData.b)
    --         else
    --             panel.OffHand.IconBorder:Hide()
    --         end
    --     end
    -- end
end

---@param self GuideFrameSulfuras
function LegendaryArmory_GuideFrameSulfurasMixin:InitStage1()
    local stageFrame = self.Stage1

    do
        ---@type CustomActionWidget
        local eyeFrame = stageFrame.StageTarget.Eye
        local code = ITEM_CODE_EYE
        eyeFrame:SetFrameInfo(API.Definitions.CodeType.Item, code)

        local item = Item:CreateFromItemID(code)
        item:ContinueOnItemLoad(function()
            local current, reguired = C_Item.GetItemCount(code, true), REQUIRED_EYE
            local collected = current >= reguired
            local icon = collected and CHECKMARK_ICON or CROSS_ICON
            local text = string.format("%s %s",
                icon,
                string.format(Lockit.UI_ARMORY_PREVIEW_GUIDE_LOOT_TITLE, item:GetItemName(), current, reguired)
            )
            eyeFrame:SetLabelText(text)
            eyeFrame:SetDesaturated(not collected)
            eyeFrame:DisplayBorderForQuality(item:GetItemQualityColor())
        end)
    end

    do
        local panel = stageFrame.BossPoster
        panel.Header:SetText("WANTED")
        panel.Text:SetText(Lockit.UI_GUIDE_SULFURAS_TITLE)
    end

    do
        local panel = stageFrame.BossInfo
        panel.Location:SetText(Lockit.UI_GUIDE_SULFURAS_LOCATION)
        panel.Instance:SetText(Lockit.UI_GUIDE_SULFURAS_INSTANCE)
        panel.DropChance:SetText(Lockit.UI_GUIDE_SULFURAS_EYE_DROP_CHANCE)
    end
end

---@param self GuideFrameSulfuras
function LegendaryArmory_GuideFrameSulfurasMixin:InitStage2()
    local stageFrame = self.Stage2

    do
        ---@type CustomActionWidget
        local hammerFrame = stageFrame.StageTarget.Hammer
        local code = ITEM_CODE_HAMMER
        hammerFrame:SetFrameInfo(API.Definitions.CodeType.Item, code)

        local item = Item:CreateFromItemID(code)
        item:ContinueOnItemLoad(function()
            local current, reguired = C_Item.GetItemCount(code, true), REQUIRED_HAMMER
            local collected = current >= reguired
            local icon = collected and CHECKMARK_ICON or CROSS_ICON
            local text = string.format("%s %s",
                icon,
                string.format(Lockit.UI_ARMORY_PREVIEW_GUIDE_OBTAIN_TITLE, item:GetItemName(), current, reguired)
            )
            hammerFrame:SetLabelText(text)
            hammerFrame:SetDesaturated(not collected)
            hammerFrame:DisplayBorderForQuality(item:GetItemQualityColor())
        end)
    end
end

---@param self GuideFrameSulfuras
function LegendaryArmory_GuideFrameSulfurasMixin:UpdateKillStatus()
    local kjInfo = Config.BOSS_ENCOUNTER_INFO[RAGNAROS_ENCOUNTER_ID]
    local isKilled = API:IsBossKilled(kjInfo)
    local killText = isKilled
        and Lockit.UI_GUIDE_WEEKLY_STATUS_KILLED
        or Lockit.UI_GUIDE_WEEKLY_STATUS_NOT_KILLED
    self.Stage1.BossInfo.KillStatus:SetText(killText)

    self.Stage1.BossPoster.Art:SetDesaturated(isKilled)
end

--#region Xml annotations

--- `LegendaryArmory_GuideFrameSulfurasTemplate`
---@class GuideFrameSulfurasXml : GuideFrameBaseXml
---@field Title FontString
---@field DropChance FontString
---@field Location FontString
---@field KillStatus FontString
--#endregion
