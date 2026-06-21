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
---@class (exact) GuideLootFrame : GuideLootFrameXml
LegendaryArmory_GuideLootFrameMixin = {}

---@param self GuideLootFrame
function LegendaryArmory_GuideLootFrameMixin:OnLoad()
    -- Logger:Log("[GuideLootFrame] OnLoad start")
end

---@param self GuideLootFrame
function LegendaryArmory_GuideLootFrameMixin:OnShow()
end

---@param self GuideLootFrame
---@param itemCode number
---@param action GuideStepAction
---@param required number
function LegendaryArmory_GuideLootFrameMixin:Init(itemCode, action, required)
    -- Logger:Log("[GuideLootFrame] SetQuest")
    local currentAmount = C_Item.GetItemCount(itemCode, true)
    do
        local item = Item:CreateFromItemID(itemCode)
        item:ContinueOnItemLoad(function()
            local name = item:GetItemQualityColor().color:WrapTextInColorCode(item:GetItemName())
            local locale = action == API.Definitions.GuideStepAction.lootDrop
                and Lockit.UI_ARMORY_PREVIEW_GUIDE_LOOT_TITLE
                or Lockit.UI_ARMORY_PREVIEW_GUIDE_OBTAIN_TITLE
            self.Title:SetText(string.format(locale, name, currentAmount, required))
        end)
    end

    do
        local texture = currentAmount >= required and COMPLETE_TEXTURE
            or INCOMPLETE_TEXTURE

        self.CompleteState:SetAtlas(texture)
    end
end

--#region Xml annotations

--- `LegendaryArmory_GuideLootFrameTemplate`
---@class GuideLootFrameXml : Frame
---@field Title FontString
---@field CompleteState Texture
--#endregion
