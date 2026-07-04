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
---@class (exact) GuideFrameBase : GuideFrameBaseXml
LegendaryArmory_GuideFrameBaseMixin = {}

---@param self GuideFrameBase
function LegendaryArmory_GuideFrameBaseMixin:Init()
    -- Virtual, exact init done in the inherited frames for the actual guides
end

--#region Xml annotations

--- `LegendaryArmory_GuideFrameBaseTemplate`
---@class GuideFrameBaseXml : Frame
--#endregion
