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

local MODEL_BASE_SIZE_X = 78
local MODEL_BASE_SIZE_Y = 104

--#endregion

--- Preview frame containing information on whether the Legendary is owned and how to get it.
---@class (exact) PreviewFrame : PreviewFrameXml
---@field GuideFrames table<number, GuideFrameBase>
---@field displayedData LegendaryData
---@field shownGuideID number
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

        -- -- For tests
        -- local model = panel.ModelMain

        -- -- Left button - drag
        -- model:SetMovable(true)
        -- model:EnableMouse(true)
        -- model:RegisterForDrag("LeftButton")

        -- model:SetScript("OnDragStart", function(self)
        --     self:StartMoving()
        -- end)
        -- model:SetScript("OnDragStop", function(self)
        --     self:StopMovingOrSizing()

        --     local cx, cy = self:GetCenter()
        --     local tx, ty = panel:GetCenter()

        --     local scale = panel:GetEffectiveScale()

        --     local x = (cx - tx) / scale
        --     local y = (cy - ty) / scale

        --     self:ClearAllPoints()
        --     self:SetPoint("CENTER", panel, "CENTER", x, y)
        -- end)

        -- -- Right button - rotation
        -- local rotating = false
        -- local lastX, lastY

        -- local posX, posY, posZ = model:GetPosition()
        -- local facing = 0

        -- model:SetScript("OnMouseDown", function(self, button)
        --     if button ~= "RightButton" then
        --         return
        --     end

        --     rotating = true

        --     lastX, lastY = GetCursorPosition()

        --     posX, posY, posZ = self:GetPosition()
        --     facing = self:GetFacing() or 0
        -- end)

        -- model:SetScript("OnMouseUp", function(self, button)
        --     if button == "RightButton" then
        --         rotating = false
        --     elseif button == "LeftButton" then
        --         Logger:Log("===============")
        --         -- for i = 1, panel.ModelMain:GetNumPoints() do
        --         --     print(i, panel.ModelMain:GetPoint(i))
        --         -- end
        --         Logger:Log("===============")
        --         print("Viewport: ", panel.ModelMain:GetSize())
        --         print("Scale: ", panel.ModelMain:GetScale())
        --         print("Model scale: ", panel.ModelMain:GetModelScale())
        --         print("Model pos: ", panel.ModelMain:GetPosition())
        --         print("Camera pos: ", panel.ModelMain:GetCameraPosition())
        --         Logger:Log("===============")
        --     end
        -- end)

        -- model:SetScript("OnUpdate", function(self)
        --     if not rotating then
        --         return
        --     end

        --     local x, y = GetCursorPosition()

        --     local dx = x - lastX
        --     local dy = y - lastY

        --     lastX = x
        --     lastY = y

        --     -- horizontal mouse = rotate
        --     facing = facing - dx * 0.01
        --     self:SetFacing(facing)

        --     -- vertical mouse = move model up/down
        --     posZ = posZ + dy * 0.002
        --     self:SetPosition(posX, posY, posZ)
        -- end)
    end

    do
        local switcher = self.GuidePanel.StageSwitcher

        local function PreviousStage()
            local currentGuide = self.GuideFrames[self.shownGuideID]
            local displayed = currentGuide:GetDisplayedStage()
            local new = displayed - 1

            if new < 1 then
                return
            end

            currentGuide:DisplayStage(new)
            self:RefreshSwitcher(new)
        end
        switcher.Backward:SetScript("OnClick", PreviousStage)

        local function NextStage()
            local currentGuide = self.GuideFrames[self.shownGuideID]
            local displayed = currentGuide:GetDisplayedStage()
            local new = displayed + 1

            if new > currentGuide:GetStagesCount() then
                return
            end

            currentGuide:DisplayStage(new)
            self:RefreshSwitcher(new)
        end
        switcher.Forward:SetScript("OnClick", NextStage)

        switcher:SetScript("OnMouseWheel", function(switcher, delta)
            if delta == -1 then
                NextStage()
            elseif delta == 1 then
                PreviousStage()
            end
        end)
    end

    do
        local panel = self.GuidePanel
        panel.HeaderLabel:SetText(Lockit.UI_ARMORY_PREVIEW_GUIDE_HEADER)

        panel.HideGuide:SetScript("OnClick", function()
            self.GuidePanel:Hide()
            self:DisplayOwned()
        end)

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

    self.shownGuideID = nil
end

---@param self PreviewFrame
---@param data LegendaryData
function LegendaryArmory_PreviewFrameMixin:Refresh(data)
    -- Logger:Log("[PreviewFrame] Refresh")

    self.displayedData = data
    self.Name:SetText(data.name)

    if data.isUnlockedByCharacter then
        self:HideAllGuides()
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

    self:RefreshModels()

    panel:Show()
end

-- TODO: Refactor
---@param self PreviewFrame
function LegendaryArmory_PreviewFrameMixin:RefreshModels()
    local data = self.displayedData
    local panel = self.OwnedPanel

    do
        local model = panel.ModelMain
        local appearanceData = data.config.appearanceMain

        if appearanceData then
            local appearanceID = appearanceData.id
            model:SetScale(1)
            model:ClearAllPoints()
            model:SetPoint("CENTER", panel, "CENTER", appearanceData.posX, appearanceData.posY)
            model:Show()

            local transmogLocation = TransmogUtil.GetTransmogLocation(appearanceData.slot, Enum.TransmogType.Appearance,
                false)
            local cameraVariation = TransmogUtil.GetCameraVariation(transmogLocation)
            local cameraID = C_TransmogCollection.GetAppearanceCameraID(appearanceID, cameraVariation)

            -- Order matters!
            Model_ApplyUICamera(model, cameraID)  -- 1
            model:SetItemAppearance(appearanceID) -- 2
            model:SetSize(MODEL_BASE_SIZE_X * appearanceData.viewportScale,
                MODEL_BASE_SIZE_Y * appearanceData.viewportScale)
            if appearanceData.zoom then
                -- TODO: It affects the whole frame, not just the model. Need to replace it with Camera scale or smth similar.
                model:SetScale(appearanceData.zoom) -- 3
            end

            if appearanceData.customRotation then
                model:SetPosition(appearanceData.customRotation.x,
                    appearanceData.customRotation.y,
                    appearanceData.customRotation.z)
                model:SetRotation(appearanceData.customRotation.rotationRad)
                model:SetPitch(appearanceData.customRotation.pitch)
            end
        else
            model:Hide()
        end
    end

    do
        local model = panel.ModelOff
        local appearanceData = data.config.appearanceOff

        if appearanceData then
            local appearanceID = appearanceData.id
            model:SetScale(1)
            model:ClearAllPoints()
            model:SetPoint("CENTER", panel, "CENTER", appearanceData.posX, appearanceData.posY)
            model:Show()

            local transmogLocation = TransmogUtil.GetTransmogLocation(appearanceData.slot, Enum.TransmogType.Appearance,
                false)
            local cameraVariation = TransmogUtil.GetCameraVariation(transmogLocation)
            local cameraID = C_TransmogCollection.GetAppearanceCameraID(appearanceID, cameraVariation)

            -- Order matters!
            Model_ApplyUICamera(model, cameraID)  -- 1
            model:SetItemAppearance(appearanceID) -- 2
            model:SetSize(MODEL_BASE_SIZE_X * appearanceData.viewportScale,
                MODEL_BASE_SIZE_Y * appearanceData.viewportScale)
            if appearanceData.zoom then
                -- TODO: It affects the whole frame, not just the model. Need to replace it with Camera scale or smth similar.
                model:SetScale(appearanceData.zoom) -- 3
            end

            if appearanceData.customRotation then
                model:SetPosition(appearanceData.customRotation.x,
                    appearanceData.customRotation.y,
                    appearanceData.customRotation.z)
                model:SetRotation(appearanceData.customRotation.rotationRad)
                model:SetPitch(appearanceData.customRotation.pitch)
            end
        else
            model:Hide()
        end
    end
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
    panel.HideGuide:SetShown(data.isUnlockedByCharacter)

    if data.config.guideFrame then
        panel.ScrollBar:Hide()
        panel.StepsList:Hide()
        self:HideAllGuides()
        panel.StageSwitcher:Show()

        local guideFrame = self.GuideFrames[data.config.itemCodeMain]
        if guideFrame then
            guideFrame:Show()
        else
            guideFrame = CreateFrame("Frame", "$parent.GuideFrame_" .. data.config.itemCodeMain,
                panel, data.config.guideFrame)
            guideFrame:ClearAllPoints()
            guideFrame:SetPoint("TOPLEFT", panel.StageSwitcher, "BOTTOMLEFT")
            guideFrame:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT")
            guideFrame:Init()

            self.GuideFrames[data.config.itemCodeMain] = guideFrame
        end

        self.shownGuideID = data.config.itemCodeMain
        self:RefreshSwitcher(guideFrame:GetDisplayedStage())
    else
        self:HideAllGuides()
        panel.StageSwitcher:Hide()

        local dataProvider = CreateDataProvider()

        for index, guideStep in ipairs(data.config.guideSteps) do
            dataProvider:Insert(guideStep)
        end

        panel.ScrollBar:Show()
        panel.StepsList:Show()
        panel.StepsList:SetDataProvider(dataProvider)
    end
end

---@param self PreviewFrame
---@param current number
function LegendaryArmory_PreviewFrameMixin:RefreshSwitcher(current)
    local switcher = self.GuidePanel.StageSwitcher

    if not self.shownGuideID then
        switcher.StageLabel:SetText("ERROR")
        return
    end

    local total = self.GuideFrames[self.shownGuideID]:GetStagesCount()
    local stageText = string.format(Lockit.UI_ARMORY_PREVIEW_GUIDE_STAGE_COUNTER, current, total)
    switcher.StageLabel:SetText(stageText)

    if current == 1 then
        switcher.Backward:Disable()
        if total == 1 then
            switcher.Forward:Disable()
        else
            switcher.Forward:Enable()
        end
    elseif current == total then
        switcher.Backward:Enable()
        switcher.Forward:Disable()
    else
        switcher.Backward:Enable()
        switcher.Forward:Enable()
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
---@field ModelOff DressUpModel
---@field OwnedLabel FontString
---@field DateLabel FontString

--- `LegendaryArmory_PreviewFrameTemplate`
---@class PreviewFrameXml : Frame
---@field Name FontString
---@field OwnedPanel PreviewOwnedPanelXml
---@field GuidePanel PreviewGuidePanelXml
--#endregion
