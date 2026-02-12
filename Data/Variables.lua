local addonName, AddonTbl = ...

---@type LA_API
local API = AddonTbl.LA_API

--- Table containing all addon runtime variables.
---@class Variables
---@field isPTR boolean A flag used to check client version: Mainline or PTR.
---@field tomTomAvailable boolean Whether TomTom addon is loaded.
---@field mpeAvailable boolean Whether MapPinEnhanced addon is loaded.
local Variables = {
    isPTR = (select(4, GetBuildInfo())) >= 120001,
    tomTomAvailable = false,
    mpeAvailable = false
}
API.Variables = Variables
