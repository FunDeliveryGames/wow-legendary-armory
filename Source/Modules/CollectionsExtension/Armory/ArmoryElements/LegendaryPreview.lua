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
---@field GuideFrames table<number, Frame>
---@field displayedData LegendaryData
LegendaryArmory_PreviewFrameMixin = {}

---@param self PreviewFrame
function LegendaryArmory_PreviewFrameMixin:OnLoad()
    -- Logger:Log("[PreviewFrame] OnLoad start")

    self.GuideFrames = {}

    do
        local panel = self.OwnedPanel
        panel.OwnedLabel:SetText(_G["CRITERIA_COMPLETED"])
        panel.ShowGuide:SetScript("OnClick", function()
            self.OwnedPanel:Hide()
            self:DisplayGuide()
        end)
    end

    do
        local panel = self.GuidePanel
        panel.HeaderLabel:SetText(Lockit.UI_ARMORY_PREVIEW_GUIDE_HEADER)

        panel.HideGuide:SetScript("OnClick", function()
            self.GuidePanel:Hide()
            self:DisplayOwned()
        end)

        panel.StageSwitcher.Backward:Disable()
        panel.StageSwitcher.Forward:Disable()

        do
            local topPadding = 5
            local bottomPadding = 20
            local leftPadding = 10
            local rightPadding = 25
            local vertSpacing = 5
            local view = CreateScrollBoxListLinearView(topPadding, bottomPadding,
                leftPadding, rightPadding, vertSpacing)

            view:SetElementInitializer(
                "LegendaryArmory_GuideStepFrameTemplate",
                ---@param frame GuideStepFrame
                ---@param elementData GuideStepConfig
                function(frame, elementData)
                    frame:Init(elementData)
                end
            )

            view:SetElementExtent(40)

            ScrollUtil.InitScrollBoxListWithScrollBar(panel.StepsList, panel.ScrollBar, view)
        end
    end
end

---@param self PreviewFrame
function LegendaryArmory_PreviewFrameMixin:OnShow()
    -- Logger:Log("[PreviewFrame] OnShow start")
end

---@param self PreviewFrame
function LegendaryArmory_PreviewFrameMixin:OnHide()
    -- Logger:Log("[PreviewFrame] OnHide start")
end

---@param self PreviewFrame
function LegendaryArmory_PreviewFrameMixin:HideAllGuides()
    for _, frame in pairs(self.GuideFrames) do
        frame:Hide()
    end
end

---@param self PreviewFrame
---@param data LegendaryData
function LegendaryArmory_PreviewFrameMixin:Refresh(data)
    -- Logger:Log("[PreviewFrame] Refresh")

    self.displayedData = data
    self.Name:SetText(data.name)

    if data.isOwned then
        self.GuidePanel:Hide()
        self:DisplayOwned()
    else
        self.OwnedPanel:Hide()
        self:DisplayGuide()
    end
end

---@param self PreviewFrame
function LegendaryArmory_PreviewFrameMixin:DisplayOwned()
    -- Logger:Log("[PreviewFrame] DisplayOwned")

    local data = self.displayedData
    if not data then
        return
    end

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
function LegendaryArmory_PreviewFrameMixin:DisplayGuide()
    -- Logger:Log("[PreviewFrame] DisplayGuide")

    local data = self.displayedData
    if not data then
        return
    end

    local panel = self.GuidePanel
    panel:Show()
    panel.HideGuide:SetShown(data.isOwned)

    if data.config.guideFrame then
        panel.ScrollBar:Hide()
        panel.StepsList:Hide()
        self:HideAllGuides()

        local guideFrame = self.GuideFrames[data.config.itemCodeMain]
        if guideFrame then
            guideFrame:Show()
        else
            ---@type GuideFrameBase
            local frame = CreateFrame("Frame", "$parent.GuideFrame_" .. data.config.itemCodeMain,
                panel, data.config.guideFrame)
            frame:ClearAllPoints()
            frame:SetPoint("TOPLEFT", panel.StageSwitcher, "BOTTOMLEFT")
            frame:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT")
            frame:Init()

            self.GuideFrames[data.config.itemCodeMain] = frame
        end
    else
        self:HideAllGuides()

        local dataProvider = CreateDataProvider()

        for index, guideStep in ipairs(data.config.guideSteps) do
            dataProvider:Insert(guideStep)
        end

        panel.ScrollBar:Show()
        panel.StepsList:Show()
        panel.StepsList:SetDataProvider(dataProvider)
    end
end

--#region Xml annotations

---@class PreviewGuideStageSwitcherXml : Frame
---@field StageLabel FontString
---@field Backward Button
---@field Forward Button

---@class PreviewGuidePanelXml : Frame
---@field HeaderLabel FontString
---@field StageSwitcher PreviewGuideStageSwitcherXml
---@field HideGuide Button
---@field StepsList Frame
---@field ScrollBar EventFrame

---@class PreviewOwnedPanelXml : Frame
---@field ModelMain DressUpModel
---@field OwnedLabel FontString
---@field DateLabel FontString

--- `LegendaryArmory_PreviewFrameTemplate`
---@class PreviewFrameXml : Frame
---@field Name FontString
---@field OwnedPanel PreviewOwnedPanelXml
---@field GuidePanel PreviewGuidePanelXml
--#endregion
