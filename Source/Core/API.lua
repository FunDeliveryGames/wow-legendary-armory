local addonName, AddonTbl = ...

--- Addon API table containing references to all components.
---@class LA_API
---@field Logger Logger
---@field Config Config
---@field Lockit Lockit
---@field Definitions Definitions
---@field Variables Variables
---@field AddonSettings LegendaryArmorySettings
---@field CollectionsExtension CollectionsExtension
local LA_API = {}
AddonTbl.LA_API = LA_API
