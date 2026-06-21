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

--#endregion

--- Preview frame containing information on whether the Legendary is owned and how to get it.
---@class (exact) PreviewFrame : PreviewFrameXml
LegendaryArmory_PreviewFrameMixin = {}

---@param self PreviewFrame
---@param data LegendaryData
function LegendaryArmory_PreviewFrameMixin:Refresh(data)
    Logger:Log("[PreviewFrame] Refresh")

    self.Name:SetText(data.name)

    if data.isOwned then
        self:DisplayOwned(data)
    else
        self:DisplayGuide(data)
    end
end

---@param self PreviewFrame
---@param data LegendaryData
function LegendaryArmory_PreviewFrameMixin:DisplayOwned(data)
    -- Logger:Log("[PreviewFrame] DisplayOwned")
    self.GuidePanel:Hide()

    local panel = self.OwnedPanel
    panel.DateLabel:SetText(string.format(Lockit.UI_ARMORY_PREVIEW_OWNED_DATE_SEQUENCE, data.completionDate))

    -- TODO: Setup models for each Legendary.
    do
        local model = panel.ModelMain

        local appearanceID = data.config.appearanceIDMain
        local x, y, mod = 78, 104, 3
        model:SetSize(x * mod, y * mod)
        model:Show()

        local transmogLocation = TransmogUtil.GetTransmogLocation("MAINHANDSLOT", Enum.TransmogType.Appearance, false)
        local cameraVariation = TransmogUtil.GetCameraVariation(transmogLocation)
        local cameraID = C_TransmogCollection.GetAppearanceCameraID(appearanceID, cameraVariation)
        Model_ApplyUICamera(model, cameraID)
        model:SetItemAppearance(appearanceID)
    end

    panel:Show()
end

---@param self PreviewFrame
---@param data LegendaryData
function LegendaryArmory_PreviewFrameMixin:DisplayGuide(data)
    -- Logger:Log("[PreviewFrame] DisplayGuide")
    self.OwnedPanel:Hide()

    local panel = self.GuidePanel
    panel:Show()

    local dataProvider = CreateDataProvider()

    for index, guideStep in ipairs(data.config.guideSteps) do
        dataProvider:Insert(guideStep)
    end

    panel.StepsList:Show()
    panel.StepsList:SetDataProvider(dataProvider)
end

---@param self PreviewFrame
function LegendaryArmory_PreviewFrameMixin:OnLoad()
    Logger:Log("[PreviewFrame] OnLoad start")

    do
        local panel = self.OwnedPanel
        panel.OwnedLabel:SetText(_G["CATALOG_SHOP_PRODUCT_OWNED"])
    end

    do
        local panel = self.GuidePanel
        panel.HeaderLabel:SetText(Lockit.UI_ARMORY_PREVIEW_GUIDE_HEADER)

        -- local indent = 10 -- TBD for CreateScrollBoxListTreeListView
        local topPadding = 0
        local bottomPadding = 0
        local leftPadding = 10
        local rightPadding = 25
        local vertSpacing = 5
        local view = CreateScrollBoxListLinearView(topPadding, bottomPadding,
            leftPadding, rightPadding, vertSpacing)

        view:SetElementFactory(
        ---@param factory any
        ---@param elementData GuideStepConfig
            function(factory, elementData)
                local stepKind = elementData.kind

                if stepKind == API.Definitions.GuideStepKind.quest then
                    --- Setup Guide Quest.
                    ---@param frame GuideQuestFrame
                    ---@param data GuideStepConfig
                    local function GuideQuestInitializer(frame, data)
                        frame:Init(data.questID, data.action)
                    end

                    factory("LegendaryArmory_GuideQuestFrameTemplate", GuideQuestInitializer)
                elseif stepKind == API.Definitions.GuideStepKind.loot then
                    --- Setup Guide loot item.
                    ---@param frame GuideLootFrame
                    ---@param data GuideStepConfig
                    local function GuideLootInitializer(frame, data)
                        frame:Init(data.itemCode, data.action, data.requiredAmount, data.indentLevel)
                    end

                    factory("LegendaryArmory_GuideLootFrameTemplate", GuideLootInitializer)
                else
                    Logger:Log("[PreviewFrame] Steps Factory: unknown elementData `%s`", stepKind)
                    factory("Frame")
                end
            end
        )

        ScrollUtil.InitScrollBoxListWithScrollBar(panel.StepsList, panel.ScrollBar, view)
    end
end

---@param self PreviewFrame
function LegendaryArmory_PreviewFrameMixin:OnShow()
    -- Logger:Log("[PreviewFrame] OnShow start")
end

--#region Xml annotations

--- `LegendaryArmory_PreviewFrameTemplate`
---@class PreviewFrameXml : Frame
---@field Name FontString
---@field OwnedPanel Frame
---@field GuidePanel Frame
--#endregion
