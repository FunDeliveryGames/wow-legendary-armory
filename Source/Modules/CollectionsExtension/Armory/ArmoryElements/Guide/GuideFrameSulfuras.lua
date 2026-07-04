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

local RAGNAROS_ENCOUNTER_ID = 1528

local ITEM_CODE_SULFURAS = 17182

local ITEM_CODE_EYE = 17204
local REQUIRED_EYE = 1

local ITEM_CODE_HAMMER = 17193
local ITEM_CODE_PLANS = 18592

local ITEM_CODE_INGOT = 17203
local REQUIRED_INGOT = 8

local ITEM_CODE_DARK_BAR = 11371
local REQUIRED_DARK_BAR = 20

local ITEM_CODE_ARCANITE_BAR = 12360
local REQUIRED_ARCANITE_BAR = 50

local ITEM_CODE_ESSENCE = 7078
local REQUIRED_ESSENCE = 25

local ITEM_CODE_BLOOD = 11382
local REQUIRED_BLOOD = 10

local ITEM_CODE_LAVA = 17011
local REQUIRED_LAVA = 10

local ITEM_CODE_FIERY = 17010
local REQUIRED_FIERY = 10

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

    self:InitStage1()
    self:InitStage2()
    self:InitStage3()

    self.stageFrames = {
        self.Stage1,
        self.Stage2,
        self.Stage3
    }

    LegendaryArmory_GuideFrameBaseMixin.Init(self)
end

---@param self GuideFrameSulfuras
function LegendaryArmory_GuideFrameSulfurasMixin:InitStage1()
    local stageFrame = self.Stage1

    do
        ---@type CustomActionWidget
        local widget = stageFrame.StageTarget.Eye
        local code = ITEM_CODE_EYE
        widget:SetFrameInfo(API.Definitions.CodeType.Item, code)

        local item = Item:CreateFromItemID(code)
        item:ContinueOnItemLoad(function()
            local current, required = C_Item.GetItemCount(code, true), REQUIRED_EYE
            local collected = current >= required
            local icon = collected and CHECKMARK_ICON or CROSS_ICON
            local text = string.format("%s %s",
                icon,
                string.format(Lockit.UI_ARMORY_PREVIEW_GUIDE_LOOT_TITLE, item:GetItemName(), current, required)
            )
            widget:SetLabelText(text)
            widget:SetDesaturated(not collected)
            widget:DisplayBorderForQuality(item:GetItemQualityColor())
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
        local widget = stageFrame.StageTarget.Hammer
        local code = ITEM_CODE_HAMMER
        widget:SetFrameInfo(API.Definitions.CodeType.Item, code)

        local item = Item:CreateFromItemID(code)
        item:ContinueOnItemLoad(function()
            local current = C_Item.GetItemCount(code, true, false, true, true)
            local collected = current > 0
            local icon = collected and CHECKMARK_ICON or CROSS_ICON
            local text = string.format("%s %s",
                icon,
                string.format(Lockit.UI_GUIDE_SULFURAS_HAMMER_OBTAIN_ITEM, item:GetItemName()))
            widget:SetLabelText(text)
            widget:SetDesaturated(not collected)
            widget:DisplayBorderForQuality(item:GetItemQualityColor())
        end)
    end

    stageFrame.CraftMode.Title:SetText(Lockit.UI_GUIDE_SULFURAS_HAMMER_CRAFT_TITLE)
    stageFrame.CraftMode.NoteText:SetText(Lockit.UI_GUIDE_SULFURAS_HAMMER_CRAFT_NOTE)

    do
        ---@type CustomActionWidget
        local widget = stageFrame.CraftMode.Plans
        local code = ITEM_CODE_PLANS
        widget:SetFrameInfo(API.Definitions.CodeType.Item, code)

        local item = Item:CreateFromItemID(code)
        item:ContinueOnItemLoad(function()
            widget:DisplayBorderForQuality(item:GetItemQualityColor())
        end)
    end

    do
        ---@type CustomActionWidget
        local widget = stageFrame.CraftMode.Ingot
        local code = ITEM_CODE_INGOT
        widget:SetFrameInfo(API.Definitions.CodeType.Item, code)

        local item = Item:CreateFromItemID(code)
        item:ContinueOnItemLoad(function()
            local current, required = C_Item.GetItemCount(code, true, false, true, true), REQUIRED_INGOT
            local collected = current >= required
            local text = string.format("%d/%d", current, required)
            widget:SetLabelText(text)
            widget:SetDesaturated(not collected)
            widget:DisplayBorderForQuality(item:GetItemQualityColor())

            stageFrame.CraftMode.InfoText:SetText(string.format(Lockit.UI_GUIDE_SULFURAS_HAMMER_CRAFT_INFO,
                item:GetItemName(), REQUIRED_INGOT + 1))
        end)
    end

    do
        ---@type CustomActionWidget
        local widget = stageFrame.CraftMode.DarkBar
        local code = ITEM_CODE_DARK_BAR
        widget:SetFrameInfo(API.Definitions.CodeType.Item, code)

        local item = Item:CreateFromItemID(code)
        item:ContinueOnItemLoad(function()
            local current, required = C_Item.GetItemCount(code, true, false, true, true), REQUIRED_DARK_BAR
            local collected = current >= required
            local text = string.format("%d/%d", current, required)
            widget:SetLabelText(text)
            widget:SetDesaturated(not collected)
            widget:DisplayBorderForQuality(item:GetItemQualityColor())
        end)
    end

    do
        ---@type CustomActionWidget
        local widget = stageFrame.CraftMode.ArcaniteBar
        local code = ITEM_CODE_ARCANITE_BAR
        widget:SetFrameInfo(API.Definitions.CodeType.Item, code)

        local item = Item:CreateFromItemID(code)
        item:ContinueOnItemLoad(function()
            local current, required = C_Item.GetItemCount(code, true, false, true, true), REQUIRED_ARCANITE_BAR
            local collected = current >= required
            local text = string.format("%d/%d", current, required)
            widget:SetLabelText(text)
            widget:SetDesaturated(not collected)
            widget:DisplayBorderForQuality(item:GetItemQualityColor())
        end)
    end

    do
        ---@type CustomActionWidget
        local widget = stageFrame.CraftMode.Blood
        local code = ITEM_CODE_BLOOD
        widget:SetFrameInfo(API.Definitions.CodeType.Item, code)

        local item = Item:CreateFromItemID(code)
        item:ContinueOnItemLoad(function()
            local current, required = C_Item.GetItemCount(code, true, false, true, true), REQUIRED_BLOOD
            local collected = current >= required
            local text = string.format("%d/%d", current, required)
            widget:SetLabelText(text)
            widget:SetDesaturated(not collected)
            widget:DisplayBorderForQuality(item:GetItemQualityColor())
        end)
    end

    do
        ---@type CustomActionWidget
        local widget = stageFrame.CraftMode.Essence
        local code = ITEM_CODE_ESSENCE
        widget:SetFrameInfo(API.Definitions.CodeType.Item, code)

        local item = Item:CreateFromItemID(code)
        item:ContinueOnItemLoad(function()
            local current, required = C_Item.GetItemCount(code, true, false, true, true), REQUIRED_ESSENCE
            local collected = current >= required
            local text = string.format("%d/%d", current, required)
            widget:SetLabelText(text)
            widget:SetDesaturated(not collected)
            widget:DisplayBorderForQuality(item:GetItemQualityColor())
        end)
    end

    do
        ---@type CustomActionWidget
        local widget = stageFrame.CraftMode.Lava
        local code = ITEM_CODE_LAVA
        widget:SetFrameInfo(API.Definitions.CodeType.Item, code)

        local item = Item:CreateFromItemID(code)
        item:ContinueOnItemLoad(function()
            local current, required = C_Item.GetItemCount(code, true, false, true, true), REQUIRED_LAVA
            local collected = current >= required
            local text = string.format("%d/%d", current, required)
            widget:SetLabelText(text)
            widget:SetDesaturated(not collected)
            widget:DisplayBorderForQuality(item:GetItemQualityColor())
        end)
    end

    do
        ---@type CustomActionWidget
        local widget = stageFrame.CraftMode.Fiery
        local code = ITEM_CODE_FIERY
        widget:SetFrameInfo(API.Definitions.CodeType.Item, code)

        local item = Item:CreateFromItemID(code)
        item:ContinueOnItemLoad(function()
            local current, required = C_Item.GetItemCount(code, true, false, true, true), REQUIRED_FIERY
            local collected = current >= required
            local text = string.format("%d/%d", current, required)
            widget:SetLabelText(text)
            widget:SetDesaturated(not collected)
            widget:DisplayBorderForQuality(item:GetItemQualityColor())
        end)
    end

    stageFrame.BuyMode.OrLabel:SetText(Lockit.UI_GUIDE_SULFURAS_HAMMER_BUY_OR)
    stageFrame.BuyMode.Title:SetText(Lockit.UI_GUIDE_SULFURAS_HAMMER_BUY_TITLE)
end

---@param self GuideFrameSulfuras
function LegendaryArmory_GuideFrameSulfurasMixin:InitStage3()
    local stageFrame = self.Stage3

    stageFrame.StageTarget.Title:SetText(Lockit.UI_GUIDE_SULFURAS_FINISH_TITLE)

    do
        ---@type CustomActionWidget
        local widget = stageFrame.FinishFrame.Eye
        local code = ITEM_CODE_EYE
        widget:SetFrameInfo(API.Definitions.CodeType.Item, code)

        local item = Item:CreateFromItemID(code)
        item:ContinueOnItemLoad(function()
            local current, required = C_Item.GetItemCount(code, true), REQUIRED_EYE
            local collected = current >= required
            widget:SetLabelText(item:GetItemName())
            widget:SetDesaturated(not collected)
            widget:DisplayBorderForQuality(item:GetItemQualityColor())
        end)
    end

    do
        ---@type CustomActionWidget
        local widget = stageFrame.FinishFrame.Hammer
        local code = ITEM_CODE_HAMMER
        widget:SetFrameInfo(API.Definitions.CodeType.Item, code)

        local item = Item:CreateFromItemID(code)
        item:ContinueOnItemLoad(function()
            local current = C_Item.GetItemCount(code, true, false, true, true)
            local collected = current > 0
            widget:SetLabelText(item:GetItemName())
            widget:SetDesaturated(not collected)
            widget:DisplayBorderForQuality(item:GetItemQualityColor())
        end)
    end

    do
        ---@type CustomActionWidget
        local widget = stageFrame.FinishFrame.Sulfuras
        local code = ITEM_CODE_SULFURAS
        widget:SetFrameInfo(API.Definitions.CodeType.Item, code)

        local item = Item:CreateFromItemID(code)
        item:ContinueOnItemLoad(function()
            local current = C_Item.GetItemCount(code, true)
            local collected = current > 0
            widget:SetLabelText(item:GetItemName())
            widget:SetDesaturated(not collected)
            widget:DisplayBorderForQuality(item:GetItemQualityColor())
        end)
    end

    stageFrame.FinishFrame.InfoText:SetText(Lockit.UI_GUIDE_SULFURAS_FINISH_EQUIP_ITEM)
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
