local addonName, AddonTbl = ...

---@type LA_API
local API = AddonTbl.LA_API

--- Table containing all addon runtime variables.
---@class Variables
---@field legendariesData LegendaryData[] Table containing all Legendaries' runtime data (refer to [LegendaryData](lua://LegendaryData)).
---@field tomTomAvailable boolean Whether TomTom addon is loaded.
---@field mpeAvailable boolean Whether MapPinEnhanced addon is loaded.
---@field isPTR boolean A flag used to check client version: Mainline or PTR.
local Variables = {
    legendariesData = {},
    tomTomAvailable = false,
    mpeAvailable = false,
    isPTR = (select(4, GetBuildInfo())) >= 120100
}
API.Variables = Variables
