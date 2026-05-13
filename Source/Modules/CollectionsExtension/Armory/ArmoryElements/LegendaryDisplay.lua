local addonName, AddonTbl = ...

---@type LA_API
local API = AddonTbl.LA_API

---@type Logger
local Logger = API.Logger
---@type Config
local Config = API.Config

--#region Constants

--#endregion

---@class (exact) LegendaryDisplayFrame : LegendaryDisplayFrameXml
LegendaryArmory_LegendaryDisplayFrameMixin = {}

---@param self LegendaryDisplayFrame
---@param selectedItemCode number
function LegendaryArmory_LegendaryDisplayFrameMixin:DisplayModel(selectedItemCode)
    Logger:Log("[LegendaryDisplayFrame] Update to display: %d", selectedItemCode)

    ---@type number,LegendaryConfig
    local _, data = FindInTableIf(Config.LEGENDARIES, function(legendaryData)
        ---@cast legendaryData LegendaryConfig
        return selectedItemCode == legendaryData.itemCodeMain
    end)

    local model = self.Model

    if data == nil then
        Logger:Log("[LegendaryDisplayFrame] Cannot find legendary data")
        model:Hide()
        return
    end

    local appearanceID = data.appearanceIDMain
    model:Show()

    local transmogLocation = TransmogUtil.GetTransmogLocation("MAINHANDSLOT", Enum.TransmogType.Appearance, false)
    local cameraVariation = TransmogUtil.GetCameraVariation(transmogLocation)
    local cameraID = C_TransmogCollection.GetAppearanceCameraID(appearanceID, cameraVariation)
    Model_ApplyUICamera(model, cameraID)
    model:SetItemAppearance(appearanceID)
end

---@param self LegendaryDisplayFrame
function LegendaryArmory_LegendaryDisplayFrameMixin:OnLoad()
    -- Logger:Log("[LegendaryDisplayFrame] OnLoad")
    do
        Logger:Log("[LegendaryDisplayFrame] FIX ME!!!")
        return
    end

    do
        local model = self.Model
        local sizeMult = 2
        model:SetSize(model:GetWidth() * sizeMult, model:GetHeight() * sizeMult)

        model:EnableMouse(true)
        model:EnableMouseWheel(true)

        local sensitivityRotate = 0.01
        local sensitivityPan = 0.005

        -- State
        local yaw = 0
        local pitch = 0
        local posX, posY, posZ = model:GetPosition()

        local zoomSpeed = 0.1

        model:SetScript("OnMouseDown", function(self, button)
            self.dragButton = button
            self.isDragging = true
        end)

        model:SetScript("OnMouseUp", function(self)
            self.isDragging = false
            self.dragButton = nil
        end)

        model:SetScript("OnMouseWheel", function(self, delta)
            posX = posX + delta * zoomSpeed

            self:SetPosition(posX, posY, posZ)
        end)

        model:SetScript("OnUpdate", function(self, elapsed)
            if not self.isDragging then return end

            local deltaX, deltaY = GetCursorDelta()
            ResetCursor() -- prevents hitting screen edges

            if self.dragButton == "RightButton" then
                -- ORBIT ROTATION
                yaw = yaw + deltaX * sensitivityRotate
                pitch = pitch - deltaY * sensitivityRotate

                -- Clamp pitch to prevent flipping
                -- pitch = math.max(-math.pi / 3, math.min(math.pi / 3, pitch))

                self:SetFacing(yaw)
                self:SetPitch(pitch)
            elseif self.dragButton == "LeftButton" then
                posY = posY + deltaX * sensitivityPan
                posZ = posZ + deltaY * sensitivityPan

                self:SetPosition(posX, posY, posZ)
            elseif self.dragButton == "MiddleButton" then
                Logger:Log("Info:")
                Logger:Log("Pos: %f; %f; %f", self:GetPosition())
                Logger:Log("Rot: %f; %f;", self:GetCameraFacing(), self:GetPitch())
            end
        end)
    end
end

--#region Xml annotations

--- `LegendaryArmory_LegendaryDisplayFrameTemplate`
---@class LegendaryDisplayFrameXml : Frame
---@field Background texture
---@field ShadowOverlay Frame
---@field Model DressUpModel
---@field ModelSceneControls Frame
--#endregion
