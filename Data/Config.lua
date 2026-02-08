local addonName, AddonTbl = ...

---@type LegendaryArmory
local LegendaryArmory = AddonTbl.LegendaryArmory

--- Table containing external parameters used by the addon.
---@class Config
local Config = {}
LegendaryArmory.Config = Config

--#region Save Data

--- Account Save Data scheme
---@class (exact) LegendaryArmoryAccountData
---@field logsEnabled boolean Whether logs are enabled.
---@field trackingType WaypointTrackingType Type of tracking used to set waypoints.
Config.DEFAULT_ACCOUNT_DATA = {
    logsEnabled = false,
    trackingType = LegendaryArmory.Definitions.WaypointTrackingType.superTrack
}

--- Character Save Data
---@class (exact) LegendaryArmoryCharacterData
Config.DEFAULT_CHARACTER_DATA = {
}
--#endregion
