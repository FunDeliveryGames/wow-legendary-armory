local addonName, AddonTbl = ...

---@type LA_API
local API = AddonTbl.LA_API

---@type Logger
local Logger = API.Logger
---@type Config
local Config = API.Config

--#region Constants

--#endregion

--- A list with all Delves displayed in the EncounterJournal.
---@class (exact) LegendaryListButton : LegendaryListButtonXml
---@field isSelected boolean
---@field clickCallback fun(button: LegendaryListButton)
---@field GetElementData fun(): LegendaryData -- Added by WoW API as part of DataProvider logic
LegendaryArmory_LegendaryListButtonMixin = {}

---@param self LegendaryListButton
---@param data LegendaryData
---@param clickCallback fun(button: LegendaryListButton)
function LegendaryArmory_LegendaryListButtonMixin:Init(data, clickCallback)
    -- Logger:Log("[LegendaryListButton] Init start")

    self.Background:SetVertexColor(1, 1, 1, 1)

    local colorData = ITEM_QUALITY_COLORS[Enum.ItemQuality.Legendary]
    if colorData then
        self.IconBorder:SetVertexColor(colorData.r, colorData.g, colorData.b)
    else
        self.IconBorder:Hide()
    end

    do
        local item = Item:CreateFromItemID(data.itemCodeMain)
        item:ContinueOnItemLoad(function()
            local name = data.isItemSet
                and C_Item.GetItemSetInfo(data.itemSetID)
                or item:GetItemName()
            self.Name:SetText(name)
            self.Icon:SetTexture(item:GetItemIcon())
        end)
    end

    self.clickCallback = clickCallback
end

---@param self LegendaryListButton
function LegendaryArmory_LegendaryListButtonMixin:Select()
    self.isSelected = true
    self.SelectedTexture:Show()
end

---@param self LegendaryListButton
function LegendaryArmory_LegendaryListButtonMixin:Deselect()
    self.isSelected = false
    self.SelectedTexture:Hide()
end

---@param self LegendaryListButton
function LegendaryArmory_LegendaryListButtonMixin:OnShow()
    -- Logger:Log("[LegendaryListButton] OnShow start")
end

---@param self LegendaryListButton
function LegendaryArmory_LegendaryListButtonMixin:OnClick()
    -- Logger:Log("[LegendaryListButton] OnClick start")

    if self.clickCallback then
        self.clickCallback(self)
    end
end

---@param self LegendaryListButton
function LegendaryArmory_LegendaryListButtonMixin:OnHide()
    --Logger:Log("[LegendaryListButton] OnHide start")
end

--#region Xml annotations

--- `LegendaryArmory_LegendaryListButtonTemplate`
---@class LegendaryListButtonXml : Button
---@field Name FontString
---@field Icon texture
---@field IconBorder texture
---@field Background texture
---@field SelectedTexture texture
--#endregion
