local addonName, AddonTbl = ...

---@type LA_API
local API = AddonTbl.LA_API

---@type Logger
local Logger = API.Logger
---@type Config
local Config = API.Config

--#region Constants

--#endregion

--- Preview frame containing information on whether the Legendary is owned and how to get it.
---@class (exact) PreviewBaseFrame : PreviewBaseFrameXml
---@field CurrentFrame Frame
---@field legendaryFrames table<number, Frame>
LegendaryArmory_PreviewBaseFrameMixin = {}

function LegendaryArmory_PreviewBaseFrameMixin:Refresh()
    -- Logger:Log("[PreviewBaseFrame] Preview update")

    local data = API.CollectionsExtension.Armory.Frame.selectedLegendary

    self.Name:SetText(data.name)

    self.OwnedPanel:SetShown(data.isOwned)
    self.GuidePanel:SetShown(not data.isOwned)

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

function LegendaryArmory_PreviewBaseFrameMixin:OnLoad()
    -- Logger:Log("[PreviewBaseFrame] OnLoad start")

    self.legendaryFrames = {}
end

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
