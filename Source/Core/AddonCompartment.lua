local addonName, AddonTbl = ...

---@type LA_API
local API = AddonTbl.LA_API

---@type Logger
local Logger = API.Logger
---@type Lockit
local Lockit = API.Lockit
---@type Config
local Config = API.Config
---@type Definitions
local Definitions = API.Definitions

--#region Addon Compartment

--- Used in `TOC` file for [AddonCompartmentFuncOnEnter](https://warcraft.wiki.gg/wiki/TOC_format#AddonCompartmentFuncOnEnter).
---@param addonName string
---@param menuButtonFrame table
function LegendaryArmory_CompartmentOnEnter(addonName, menuButtonFrame)
    local tooltip = GameTooltip

    tooltip:SetOwner(menuButtonFrame, "ANCHOR_NONE")
    tooltip:SetPoint("TOPRIGHT", menuButtonFrame, "TOPLEFT")
    GameTooltip_SetTitle(tooltip, Lockit.UI_ADDON_NAME, nil, true)
    GameTooltip_AddBlankLineToTooltip(tooltip)
    GameTooltip_AddNormalLine(tooltip, Lockit.UI_COMPARTMENT_DESCRIPTION_LEFT_CLICK, true)
    GameTooltip_AddNormalLine(tooltip, Lockit.UI_COMPARTMENT_DESCRIPTION_RIGHT_CLICK, true)

    tooltip:Show()
end

--- Used in `TOC` file for [AddonCompartmentFuncOnLeave](https://warcraft.wiki.gg/wiki/TOC_format#AddonCompartmentFuncOnLeave).
---@param addonName string
---@param menuButtonFrame table
function LegendaryArmory_CompartmentOnLeave(addonName, menuButtonFrame)
    GameTooltip:Hide()
end

--- Global function to open addon settings. Used in `TOC` file for [AddonCompartmentFunc](https://warcraft.wiki.gg/wiki/TOC_format#AddonCompartmentFunc).
---@param addonName string
---@param buttonName string
function LegendaryArmory_CompartmentOnClick(addonName, buttonName)
    if not (Settings and Settings.OpenToCategory) then
        return
    end

    local id = ""

    if buttonName == Definitions.ButtonAlias.leftClick then
        id = API.AddonSettings.rootCategory:GetID()
    elseif buttonName == Definitions.ButtonAlias.rightClick then
        id = API.AddonSettings.optionsCategory:GetID()
    end

    Settings.OpenToCategory(id)
end

--#endregion
