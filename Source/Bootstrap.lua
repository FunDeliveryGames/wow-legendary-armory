local addonName, AddonTbl = ...

---@type LegendaryArmory
local LegendaryArmory = AddonTbl.LegendaryArmory

---@type Logger
local Logger = LegendaryArmory.Logger
---@type Config
local Config = LegendaryArmory.Config

---@class Bootstrap
local Bootstrap = {}

-- Check whether any optional dependencies are loaded.
---@param self Bootstrap
function Bootstrap:ProcessOptionalDependencies()
    LegendaryArmory.Variables.tomTomAvailable = TomTom ~= nil
    LegendaryArmory.Variables.mpeAvailable = MapPinEnhanced ~= nil
end

---@param self Bootstrap
function Bootstrap:OnAddonLoaded()
    -- Logger:Log("[LegendaryArmory Bootstrap] OnAddonLoaded start...")

    self:ProcessOptionalDependencies() -- Should be before any other initializations!

    LegendaryArmory.AddonSettings:ProcessAccountSave()
    LegendaryArmory.AddonSettings:ProcessCharacterSave()

    -- Logger:Log("[LegendaryArmory Bootstrap] OnAddonLoaded finish")
end

---@param self Bootstrap
function Bootstrap:OnPlayerLogin()
    -- Logger:Log("[LegendaryArmory Bootstrap] OnPlayerLogin start...")

    LegendaryArmory.AddonSettings:Init()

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
