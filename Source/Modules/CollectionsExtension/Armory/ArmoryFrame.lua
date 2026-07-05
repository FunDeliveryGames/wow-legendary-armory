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
function LegendaryArmory_ArmoryFrameMixin:Refresh()
    -- Logger:Log("[ArmoryFrame] Refresh")

    local dataProvider = CreateDataProvider()

    for _, data in ipairs(API.Variables.legendariesData) do
        dataProvider:Insert(data)
    end

    self.LegendariesList:SetDataProvider(dataProvider)
    self.dataProvider = dataProvider

    self:SelectLegendary(self.selectedLegendary or API.Variables.legendariesData[1])
end

---@param self ArmoryFrame
---@param data LegendaryData
function LegendaryArmory_ArmoryFrameMixin:SelectLegendary(data)
    -- Logger:Log("[ArmoryFrame] Select: %d", data.config.itemCodeMain)

    ---@type LegendaryData
    local oldLegendary = self.selectedLegendary or nil

    if oldLegendary then
        if oldLegendary.config.itemCodeMain == data.config.itemCodeMain then
            -- Logger:Log("[ArmoryFrame] The legendary is already selected.")
            self.LegendaryPreview:RefreshModels()
            return
        end

        ---@type LegendaryListButton
        local oldButton = self.LegendariesList:FindFrameByPredicate(function(frame, elementData)
            ---@cast elementData LegendaryData
            return elementData.config.itemCodeMain == oldLegendary.config.itemCodeMain
        end)

        if oldButton then
            -- Logger:Log("[ArmoryFrame] Deselect old: %d", oldLegendary.itemCodeMain)

            oldButton:Deselect()
        end
    end

    ---@type LegendaryListButton
    local newButton = self.LegendariesList:FindFrameByPredicate(function(frame, elementData)
        ---@cast elementData LegendaryData
        return elementData.config.itemCodeMain == data.config.itemCodeMain
    end)

    if newButton then
        newButton:Select()
    end

    self.selectedLegendary = data
    self.LegendaryPreview:Refresh(data)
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
---@field LegendaryPreview PreviewFrame
--#endregion
