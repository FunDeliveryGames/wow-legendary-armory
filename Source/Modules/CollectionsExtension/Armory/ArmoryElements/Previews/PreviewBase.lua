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
---@class (exact) PreviewBaseFrame : PreviewBaseFrameXml
---@field CurrentFrame Frame
---@field legendaryFrames table<number, Frame>
LegendaryArmory_PreviewBaseFrameMixin = {}

---@param self PreviewBaseFrame
function LegendaryArmory_PreviewBaseFrameMixin:Refresh()
    -- Logger:Log("[PreviewBaseFrame] Refresh")

    local data = API.CollectionsExtension.Armory.Frame.selectedLegendary

    self.Name:SetText(data.name)

    if data.isOwned then
        self:DisplayOwned(data)
    else
        self:DisplayGuide(data)
    end
end

---@param self PreviewBaseFrame
---@param data LegendaryData
function LegendaryArmory_PreviewBaseFrameMixin:DisplayOwned(data)
    self.GuidePanel:Hide()

    local panel = self.OwnedPanel
    panel.OwnedLabel:SetText(_G["CATALOG_SHOP_PRODUCT_OWNED"])
    panel.DateLabel:SetText(string.format(Lockit.UI_ARMORY_PREVIEW_DATE_SEQUENCE, data.completionDate))

    -- TODO: Setup models for each Legendary.
    do
        local model = panel.Model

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

---@param self PreviewBaseFrame
---@param data LegendaryData
function LegendaryArmory_PreviewBaseFrameMixin:DisplayGuide(data)
    self.OwnedPanel:Hide()
    self.GuidePanel:Show()

    if data.config.frameTemplate then
        local frame = self.legendaryFrames[data.config.itemCodeMain]

        if not frame then
            frame = CreateFrame("Frame", "$parent." .. data.config.itemCodeMain, self, data.config.frameTemplate)
            self.legendaryFrames[data.config.itemCodeMain] = frame
        end

        if self.CurrentFrame then
            self.CurrentFrame:Hide()
        end

        frame:Show()
        self.CurrentFrame = frame
    end
end

---@param self PreviewBaseFrame
function LegendaryArmory_PreviewBaseFrameMixin:OnLoad()
    -- Logger:Log("[PreviewBaseFrame] OnLoad start")

    self.legendaryFrames = {}
end

---@param self PreviewBaseFrame
function LegendaryArmory_PreviewBaseFrameMixin:OnShow()
    -- Logger:Log("[PreviewBaseFrame] OnShow start")
end

--#region Xml annotations

--- `LegendaryArmory_PreviewBaseFrameTemplate`
---@class PreviewBaseFrameXml : Frame
---@field Name FontString
---@field OwnedPanel Frame
---@field GuidePanel Frame
--#endregion
