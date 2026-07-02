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

--- Guide frames' base Mixin.
--- Main purpose for now: provide a base class to be used as a type and guarantee Init function availability.
---@class (exact) GuideFrameBase : GuideFrameBaseXml
LegendaryArmory_GuideFrameBaseMixin = {}

---@param self GuideFrameBase
---@param guidePanel PreviewGuidePanelXml
function LegendaryArmory_GuideFrameBaseMixin:Init(guidePanel)
    self:ClearAllPoints()
    self:SetPoint("TOPLEFT", guidePanel.HeaderLabel, "BOTTOMLEFT")
    self:SetPoint("BOTTOMRIGHT", guidePanel, "BOTTOMRIGHT")
end

--#region Xml annotations

---@class GuideFrameBaseXml : Frame
--#endregion
