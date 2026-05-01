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
---@field selectedLegendary LegendaryData
LegendaryArmory_ArmoryFrameMixin = {}

---@param self ArmoryFrame
function LegendaryArmory_ArmoryFrameMixin:UpdatePreview()
    -- Logger:Log("[ArmoryFrame] Preview update")

    local data = self.selectedLegendary
    local item = Item:CreateFromItemID(data.itemCodeMain)

    item:ContinueOnItemLoad(function()
        local name = data.isItemSet and C_Item.GetItemSetInfo(data.itemSetID)
            or item:GetItemName()
        self.LegendaryPreview.Name:SetText(name)
    end)
end

---@param self ArmoryFrame
function LegendaryArmory_ArmoryFrameMixin:Refresh()
    -- Logger:Log("[ArmoryFrame] Refresh")

    local newDataProvider = CreateDataProvider()

    for _, data in ipairs(Config.Legendaries) do
        newDataProvider:Insert(data)
    end

    self.LegendariesList:SetDataProvider(newDataProvider)
    self.dataProvider = newDataProvider

    self:SelectLegendary(self.selectedLegendary or Config.Legendaries[1])
end

---@param self ArmoryFrame
---@param data LegendaryData
function LegendaryArmory_ArmoryFrameMixin:SelectLegendary(data)
    -- Logger:Log("[ArmoryFrame] Select: %d", data.itemCodeMain)

    ---@type LegendaryData
    local oldLegendary = self.selectedLegendary or nil

    if oldLegendary then
        if oldLegendary.itemCodeMain == data.itemCodeMain then
            -- Logger:Log("[ArmoryFrame] The legendary is already selected.")
            return
        end

        ---@type LegendaryListButton
        local oldButton = self.LegendariesList:FindFrameByPredicate(function(frame, elementData)
            ---@cast elementData LegendaryData
            return elementData.itemCodeMain == oldLegendary.itemCodeMain
        end)

        if oldButton then
            -- Logger:Log("[ArmoryFrame] Deselect old: %d", oldLegendary.itemCodeMain)

            oldButton:Deselect()
        end
    end

    ---@type LegendaryListButton
    local newButton = self.LegendariesList:FindFrameByPredicate(function(frame, elementData)
        ---@cast elementData LegendaryData
        return elementData.itemCodeMain == data.itemCodeMain
    end)

    if newButton then
        newButton:Select()
    end

    self.selectedLegendary = data
    self:UpdatePreview()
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

        ---@param data LegendaryData
        local function OnClickCallback(data)
            self:SelectLegendary(data)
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

    self:Refresh()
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
