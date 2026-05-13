local addonName, AddonTbl = ...

---@type LA_API
local API = AddonTbl.LA_API

---@type Logger
local Logger = API.Logger
---@type Config
local Config = API.Config

---@class Bootstrap
local Bootstrap = {}

-- Check whether any optional dependencies are loaded.
---@param self Bootstrap
function Bootstrap:ProcessOptionalDependencies()
    API.Variables.tomTomAvailable = TomTom ~= nil
    API.Variables.mpeAvailable = MapPinEnhanced ~= nil
end

---@param self Bootstrap
function Bootstrap:OnAddonLoaded()
    -- Logger:Log("[LegendaryArmory Bootstrap] OnAddonLoaded start...")

    self:ProcessOptionalDependencies() -- Should be before any other initializations!

    API.AddonSettings:ProcessAccountSave()
    API.AddonSettings:ProcessCharacterSave()

    -- Logger:Log("[LegendaryArmory Bootstrap] OnAddonLoaded finish")
end

---@param self Bootstrap
function Bootstrap:OnPlayerLogin()
    -- Logger:Log("[LegendaryArmory Bootstrap] OnPlayerLogin start...")

    API.AddonSettings:Init()

    API:InitLegendaryData()
    API:UpdateLegendaryData()

    -- Logger:Log("[LegendaryArmory Bootstrap] OnPlayerLogin finish")
end

-- 1st
EventUtil.ContinueOnAddOnLoaded(addonName, function()
    Logger:Init()
    Bootstrap:OnAddonLoaded()
end)

-- 2nd
EventRegistry:RegisterFrameEventAndCallback("PLAYER_LOGIN", function()
    Bootstrap:OnPlayerLogin()
end)
