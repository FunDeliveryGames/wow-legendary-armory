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
---@class (exact) ArmoryFrame : ArmoryFrameXml
---@field dataProvider table
---@field selectedLegendary LegendaryListButton
LegendaryArmory_ArmoryFrameMixin = {}

---@param self ArmoryFrame
function LegendaryArmory_ArmoryFrameMixin:UpdatePreview()
    -- Logger:Log("[ArmoryFrame] Preview update")

    local data = self.selectedLegendary:GetElementData()
    local item = Item:CreateFromItemID(data.itemCodeMain)

    item:ContinueOnItemLoad(function()
        local name = data.isItemSet
            and C_Item.GetItemSetInfo(data.itemSetID)
            or item:GetItemName()
        self.LegendaryPreview.Name:SetText(name)
    end)
end

---@param self ArmoryFrame
function LegendaryArmory_ArmoryFrameMixin:UpdateList()
    -- Logger:Log("[ArmoryFrame] List update")

    local newDataProvider = CreateDataProvider()

    for _, data in ipairs(Config.Legendaries) do
        newDataProvider:Insert(data)
    end

    self.LegendariesList:SetDataProvider(newDataProvider)
    self.dataProvider = newDataProvider

    self:SelectLegendary(self.selectedLegendary)
end

---@param self ArmoryFrame
---@param newLegendary LegendaryListButton
function LegendaryArmory_ArmoryFrameMixin:SelectLegendary(newLegendary)
    if newLegendary == nil then
        -- Nothing has been selected before, force to select the 1st in the list
        newLegendary = self.LegendariesList:FindFrameByPredicate(function(frame, elementData)
            ---@cast elementData LegendaryData
            return elementData.itemCodeMain == Config.Legendaries[1].itemCodeMain
        end)
        self.selectedLegendary = newLegendary
    end

    local oldLegendary = self.selectedLegendary
    local oldItemCode = oldLegendary:GetElementData().itemCodeMain

    local newItemCode = newLegendary:GetElementData().itemCodeMain
    self.selectedLegendary = newLegendary

    -- Logger:Log("[ArmoryFrame] Select: %d", newItemCode)

    self:UpdatePreview()

    newLegendary:Select()

    if oldItemCode ~= newItemCode then
        oldLegendary:Deselect()
    end
end

---@param self ArmoryFrame
function LegendaryArmory_ArmoryFrameMixin:OnLoad()
    -- Logger:Log("[ArmoryFrame] OnLoad start")

    do
        local view = CreateScrollBoxListLinearView();
        local topPadding = 0
        local bottomPadding = 0
        local leftPadding = 2
        local rightPadding = 0
        local vertSpacing = 0
        view:SetPadding(topPadding, bottomPadding, leftPadding, rightPadding, vertSpacing);

        ---@param button LegendaryListButton
        local function OnClickCallback(button)
            self:SelectLegendary(button)
        end

        ---@param button LegendaryListButton
        ---@param elementData LegendaryData
        local function LegendaryListButtonInitializer(button, elementData)
            button:Init(elementData, OnClickCallback)
        end

        view:SetElementInitializer("LegendaryArmory_LegendaryListButtonTemplate", LegendaryListButtonInitializer)

        ScrollUtil.InitScrollBoxListWithScrollBar(self.LegendariesList, self.ScrollBar, view);
    end
end

---@param self ArmoryFrame
function LegendaryArmory_ArmoryFrameMixin:OnShow()
    -- Logger:Log("[ArmoryFrame] OnShow start")

    self:UpdateList()
end

---@param self ArmoryFrame
function LegendaryArmory_ArmoryFrameMixin:OnEvent(event, ...)
    -- Logger:Log("[ArmoryFrame] OnEvent start")
end

---@param self ArmoryFrame
function LegendaryArmory_ArmoryFrameMixin:OnHide()
    --Logger:Log("[ArmoryFrame] OnHide start")
end

--#region Xml annotations

--- `LegendaryArmory_ArmoryFrameTemplate`
---@class ArmoryFrameXml : Frame
---@field LeftInset Frame
---@field LegendariesList Frame
---@field ScrollBar EventFrame
---@field RightInset Frame
---@field LegendaryPreview Frame
--#endregion
