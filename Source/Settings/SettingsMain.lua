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

--#region Constants

---@type string
local SETTING_PREFIX = tostring(addonName) .. "_"
--#endregion

--- Class for managing addon settings.
---@class (exact) LegendaryArmorySettings
---@field rootCategory table
---@field optionsCategory table
local AddonSettings = {}
API.AddonSettings = AddonSettings

--#region SavedVariables

--- Add new keys to the existing save.
---@param self LegendaryArmorySettings
---@param saveTbl table
---@param sourceTbl LegendaryArmoryAccountData|LegendaryArmoryCharacterData
function AddonSettings:AddNewKeysToSave(saveTbl, sourceTbl)
    for key, value in pairs(sourceTbl) do
        if saveTbl[key] == nil then
            saveTbl[key] = value
        end
    end
end

--- Clear retired or renamed keys from the save.
---@param self LegendaryArmorySettings
---@param saveTbl table
---@param sourceTbl LegendaryArmoryAccountData|LegendaryArmoryCharacterData
function AddonSettings:RemoveRetiredKeys(saveTbl, sourceTbl)
    for key, value in pairs(saveTbl) do
        if sourceTbl[key] == nil then
            saveTbl[key] = nil
        end
    end
end

--- Init [SavedVariables](https://warcraft.wiki.gg/wiki/TOC_format#SavedVariables). The [default config](lua://LegendaryArmoryAccountData) is used to either init them (e.g. the 1st addon load) or populate with missing fields (e.g. after addon update).
---@param self LegendaryArmorySettings
function AddonSettings:ProcessAccountSave()
    -- LegendaryArmory.Logger:Log("[LegendaryArmorySettings] Init AccountSave...")

    if not LegendaryArmoryAccountData then
        -- No Account save. Create a fresh one.
        ---@type LegendaryArmoryAccountData
        LegendaryArmoryAccountData = CopyTable(Config.DEFAULT_ACCOUNT_DATA)
    else
        self:AddNewKeysToSave(LegendaryArmoryAccountData, Config.DEFAULT_ACCOUNT_DATA)
        self:RemoveRetiredKeys(LegendaryArmoryAccountData, Config.DEFAULT_ACCOUNT_DATA)

        -- Reset Tracking Type to the default if the addon selected in the save is not available.
        if (LegendaryArmoryAccountData.trackingType == Definitions.WaypointTrackingType.tomtom and not API.Variables.tomTomAvailable)
            or (LegendaryArmoryAccountData.trackingType == Definitions.WaypointTrackingType.mpe and not API.Variables.mpeAvailable)
        then
            LegendaryArmoryAccountData.trackingType = Definitions.WaypointTrackingType.superTrack
        end
    end
end

--- Init [SavedVariablesPerCharacter](https://warcraft.wiki.gg/wiki/TOC_format#SavedVariablesPerCharacter). The [default config](lua://LegendaryArmoryCharacterData) is used to either init them (e.g. the 1st addon load) or populate with missing fields (e.g. after addon update).
---@param self LegendaryArmorySettings
function AddonSettings:ProcessCharacterSave()
    -- LegendaryArmory.Logger:Log("[LegendaryArmorySettings] Init CharacterSave...")

    if not LegendaryArmoryCharacterData then
        -- No Character save. Create a fresh one.
        ---@type LegendaryArmoryCharacterData
        LegendaryArmoryCharacterData = CopyTable(Config.DEFAULT_CHARACTER_DATA)
    else
        self:AddNewKeysToSave(LegendaryArmoryCharacterData, Config.DEFAULT_CHARACTER_DATA)
        self:RemoveRetiredKeys(LegendaryArmoryCharacterData, Config.DEFAULT_CHARACTER_DATA)
    end
end

--#endregion

--- This callback will be invoked whenever a setting is modified.
local function OnSettingChanged(setting, value)
    -- Logger:Log("[LegendaryArmorySettings] OnChanged detected...")

    local variableName = gsub(setting:GetVariable(), SETTING_PREFIX, "")

    -- Logger:Log("[LegendaryArmorySettings] Changed var `%s` with value: %s", variableName, tostring(value))
    EventRegistry:TriggerEvent(Definitions.Events.SETTING_CHANGE, variableName, value)
end

--- Create and register an addon Setting.
---@param self LegendaryArmorySettings
---@param category table
---@param varKey string
---@param varTbl LegendaryArmoryAccountData|LegendaryArmoryCharacterData
---@param defaultValue any
---@param displayText string
---@param onChangedCallback function
---@return table|nil
function AddonSettings:RegisterSetting(category, varKey, varTbl, defaultValue, displayText, onChangedCallback)
    if varTbl[varKey] == nil then
        Logger:Log(Lockit.DEBUG_SAVED_VARIABLE_CONFLICT, varTbl, varKey)
        return nil
    end

    local setting = Settings.RegisterAddOnSetting(
        category, SETTING_PREFIX .. varKey,
        varKey, varTbl,
        type(defaultValue), displayText, defaultValue)
    setting:SetValueChangedCallback(onChangedCallback)

    return setting
end

--#region Taint-safe rows

-- Addon code must not leave taint where Blizzard's Settings code reads it: Blizzard's Social page rows then get
-- their `C_Discord.IsUserOAuthed()` calls blocked (ADDON_ACTION_FORBIDDEN), blamed on this addon. Two ways it leaks:
-- 1. The Settings search reads every row's `searchTags` and each matched row's `parentInitializer` without a taint
--    guard. So never call `AddSearchTags`, `SetParentInitializer` or `CreateSettingsCheckboxWithButtonInitializer`.
-- 2. Row frames are pooled by template. Setting up an addon row leaves tainted values on its frame, which a Blizzard
--    row reusing the frame reads. So never use `Settings.CreateCheckbox`, `Settings.CreateDropdown`,
--    `Settings.CreateSlider` or `CreateSettingsListSectionHeaderInitializer`: the helpers below build the same rows
--    from the private templates in `SettingsControlTemplates.xml`, which get their own pools.
--    A new row type needs its own private template there and a helper here.

---@enum (key) RowTemplate
local ROW_TEMPLATE = {
    sectionHeader = "LegendaryArmory_SettingsListSectionHeaderTemplate",
    checkbox = "LegendaryArmory_SettingsCheckboxControlTemplate",
}

--- Same as `CreateSettingsListSectionHeaderInitializer` + registration.
---@param category table
---@param name string
---@return table
local function AddSectionHeader(category, name)
    local initializer = Settings.CreateElementInitializer(ROW_TEMPLATE.sectionHeader, { name = name })
    Settings.RegisterInitializer(category, initializer)

    return initializer
end

--- Same as `Settings.CreateCheckbox`.
---@param category table
---@param setting table
---@param tooltip string|function
---@return table
local function AddCheckbox(category, setting, tooltip)
    assert(setting:GetVariableType() == "boolean")
    local initializer = Settings.CreateControlInitializer(ROW_TEMPLATE.checkbox, setting, nil, tooltip)
    Settings.RegisterInitializer(category, initializer)

    return initializer
end
--#endregion

--- Accound-wide settings.
---@param self LegendaryArmorySettings
---@param category table
function AddonSettings:RegisterAccountSettings(category)
    ---@type LegendaryArmoryAccountData
    local savedVarTbl = LegendaryArmoryAccountData

    --- Section header
    AddSectionHeader(category, Lockit.UI_SETTINGS_SECTION_TITLE_ACCOUNT)
end

--- Character-wide settings.
---@param self LegendaryArmorySettings
---@param category table
function AddonSettings:RegisterCharacterSettings(category)
    ---@type LegendaryArmoryCharacterData
    local savedVarTbl = LegendaryArmoryCharacterData

    --- Section header
    AddSectionHeader(category, Lockit.UI_SETTINGS_SECTION_TITLE_CHARACTER)
end

--- Character-wide settings.
---@param self LegendaryArmorySettings
---@param category table
function AddonSettings:RegisterDebugSettings(category)
    ---@type LegendaryArmoryAccountData
    local savedVarTbl = LegendaryArmoryAccountData

    --- Section header
    AddSectionHeader(category, _G["BINDING_HEADER_DEBUG"])

    do
        local savedVarKey = "logsEnabled"

        local setting = self:RegisterSetting(category, savedVarKey, savedVarTbl,
            Config.DEFAULT_ACCOUNT_DATA.logsEnabled,
            Lockit.UI_SETTING_LOGS_NAME, OnSettingChanged)

        local tooltip = Lockit.UI_SETTING_LOGS_TOOLTIP
        AddCheckbox(category, setting, tooltip)
    end
end

---@param self LegendaryArmorySettings
function AddonSettings:Init()
    -- Logger:Log("[LegendaryArmorySettings] Start init...")

    do
        local settingsFrame = CreateFrame("Frame", "$parent.LegendaryArmorySettings", nil,
            "LegendaryArmory_SettingsFrameTemplate")
        local root, _ = Settings.RegisterCanvasLayoutCategory(settingsFrame, Lockit.UI_ADDON_NAME)
        Settings.RegisterAddOnCategory(root)
        self.rootCategory = root
    end

    do
        local options = Settings.RegisterVerticalLayoutSubcategory(self.rootCategory, _G["OPTIONS"])
        self.optionsCategory = options

        self:RegisterAccountSettings(options)
        self:RegisterCharacterSettings(options)
        self:RegisterDebugSettings(options)

        Settings.RegisterAddOnCategory(options)
    end
end
