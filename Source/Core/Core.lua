local addonName, AddonTbl = ...

--- Addon master-table containing references to all components.
---@class LegendaryArmory
---@field Logger Logger
---@field Config Config
---@field Lockit Lockit
---@field Definitions Definitions
---@field Variables Variables
---@field AddonSettings LegendaryArmorySettings
---@field CollectionsExtension CollectionsExtension
local LegendaryArmory = {}
AddonTbl.LegendaryArmory = LegendaryArmory
