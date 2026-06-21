local _, AddonTbl = ...

---@type LA_API
local API = AddonTbl.LA_API

---@type Logger
local Logger = API.Logger

---@class Lockit
local Lockit = setmetatable(
    {},
    {
        __index = function(_, ...)
            Logger:Log("Key is not found in the Lockit: `%s`!", ...)
        end
    }
)
API.Lockit = Lockit
-- ====================== NO ADDON DATA BELOW, ONLY LOCKIT ===================================================

-- #region Lockit rules
--[[
- The default locale: enUS. It contains all the keys used by the addon.
- Other languages override existing keys with a corresponding translation.
- The main intent: all locales should follow in-game terms, tiltes, names, etc. Conditions when this rule can be broken:
--- To fit the text into UI. However, each case is considered separately to find the best solution.
--- There is another "word" widely used in a community to name something. E.g. `iLvl` is a common substitution for `Item Level` regardless of the language.
- Keys should have a prefixe to indicate a kind of a key:
--- UI
--- DATA
--- CONFIG
--- etc
- Keys may have a description to provide context where they are used if it matters.
]]
-- #endregion

-- #region DEFAULT LOCKIT (enUS)

-- Armory window
Lockit.UI_ARMORY_PREVIEW_OWNED_DATE_SEQUENCE = "Date: %s"
Lockit.UI_ARMORY_PREVIEW_GUIDE_HEADER = "How to Get:"

Lockit.UI_ARMORY_PREVIEW_GUIDE_QUEST_START_TITLE = "Start the quest %s" -- %s: a Quest title
Lockit.UI_ARMORY_PREVIEW_GUIDE_QUEST_COMPLETE_TITLE = "Complete the quest %s" -- %s: a Quest title
Lockit.UI_ARMORY_PREVIEW_GUIDE_LOOT_TITLE = "Loot %s (%d/%d)" -- %s: an item name; %d - counter current/total.
Lockit.UI_ARMORY_PREVIEW_GUIDE_OBTAIN_TITLE = "Obtain %s (%d/%d)" -- %s: an item name; %d - counter current/total.
Lockit.UI_ARMORY_PREVIEW_GUIDE_REPUTATION_TITLE = "Be %s with %s" -- 1st %s: Rank name (Friendly, etc.); 2nd %s: Faction name

-- Compartment (these are shown hovering over the addon in the corresponding dropdown menu)

Lockit.UI_COMPARTMENT_DESCRIPTION_LEFT_CLICK = "|cnGREEN_FONT_COLOR:Left Click|r to show information window."
Lockit.UI_COMPARTMENT_DESCRIPTION_RIGHT_CLICK = "|cnGREEN_FONT_COLOR:Right Click|r to access AddOn Options."

-- Settings

Lockit.UI_SETTINGS_SECTION_TITLE_ACCOUNT = "Account-Wide"

Lockit.UI_SETTINGS_SECTION_TITLE_CHARACTER = "Character-Wide"

Lockit.UI_SETTING_LOGS_NAME = "Enable Debug Logs"
Lockit.UI_SETTING_LOGS_TOOLTIP = "Allows to print debug logs in the chat. Used for development and testing purposes."

Lockit.UI_SETTINGS_TRANSLATION_TITLE = "Special thanks for the translation contribution:"

Lockit.UI_SETTINGS_LINKS_TITLE = "Links"
Lockit.UI_SETTINGS_ADDON_LINK_TOOLTIP_CURSEFORGE = "Click to copy the URL to the addon page on |cnNORMAL_FONT_COLOR:CurseForge|r."
Lockit.UI_SETTINGS_ADDON_LINK_TOOLTIP_WAGO = "Click to copy the URL to the addon page on |cnNORMAL_FONT_COLOR:Wago.io|r."
Lockit.UI_SETTINGS_ADDON_LINK_TOOLTIP_WOWINT = "Click to copy the URL to the addon page on |cnNORMAL_FONT_COLOR:WoW Interface|r."
Lockit.UI_SETTINGS_ADDON_LINK_TOOLTIP_GITHUB = "Click to copy the URL to the addon page on |cnNORMAL_FONT_COLOR:GitHub|r.\n\nShare feedback, request new features, or report a bug. It helps making the addon even better!"
Lockit.UI_SETTINGS_ADDON_LINK_POPUP_TEXT = "|cnGREEN_FONT_COLOR:Ctrl + C|r to copy the |cnNORMAL_FONT_COLOR:%s|r URL." -- `%s`: website name, e.g. CurseForge.
-- #endregion

-- #region Internal keys. These ARE NOT intended to be translated.

-- Shared

Lockit.UI_ADDON_NAME = "Legendary Armory"

-- Debug

Lockit.DEBUG_UNEXPECTED_ENUM_ELEMENT = "Enum `%s` doesn't contain element: %s."
Lockit.DEBUG_SAVED_VARIABLE_CONFLICT = "Save table `%s` doesn't contain a key: %s!"
-- #endregion
