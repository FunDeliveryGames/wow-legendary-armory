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

-- Quests data. ID used for the keys: https://www.wowhead.com/quest=24757/frost-infusion - quest=XXXXX part

-- Thunderfury
Lockit.CONFIG_QUEST_7785_TITLE = "Examine the Vessel"
Lockit.CONFIG_QUEST_7786_TITLE = "Thunderaan the Windseeker"
Lockit.CONFIG_QUEST_7787_TITLE = "Rise, Thunderfury!"

-- Val'anyr
Lockit.CONFIG_QUEST_13622_TITLE = "Ancient History"
Lockit.CONFIG_QUEST_13629_TITLE = "Val'anyr, Hammer of Ancient Kings"

-- Shadowmourne
Lockit.CONFIG_QUEST_24545_TITLE = "The Sacred and the Corrupt"
Lockit.CONFIG_QUEST_24743_TITLE = "Shadow's Edge"
Lockit.CONFIG_QUEST_24547_TITLE = "A Feast of Souls"
Lockit.CONFIG_QUEST_24749_TITLE = "Unholy Infusion"
Lockit.CONFIG_QUEST_24756_TITLE = "Blood Infusion"
Lockit.CONFIG_QUEST_24757_TITLE = "Frost Infusion"
Lockit.CONFIG_QUEST_24548_TITLE = "The Splintered Throne"
Lockit.CONFIG_QUEST_24549_TITLE = "Shadowmourne..."
Lockit.CONFIG_QUEST_24748_TITLE = "The Lich King's Last Stand"

-- Dragonwrath
Lockit.CONFIG_QUEST_29453_TITLE = "Your Time Has Come" -- Alliance
Lockit.CONFIG_QUEST_29452_TITLE = "Your Time Has Come" -- Horde
Lockit.CONFIG_QUEST_29132_TITLE = "A Legendary Engagement" -- Alliance
Lockit.CONFIG_QUEST_29129_TITLE = "A Legendary Engagement" -- Horde
Lockit.CONFIG_QUEST_29134_TITLE = "A Wrinkle in Time"
Lockit.CONFIG_QUEST_29135_TITLE = "All-Seeing Eye"
Lockit.CONFIG_QUEST_29193_TITLE = "On a Wing and a Prayer"
Lockit.CONFIG_QUEST_29194_TITLE = "Through a Glass, Darkly"
Lockit.CONFIG_QUEST_29225_TITLE = "Actionable Intelligence"
Lockit.CONFIG_QUEST_29234_TITLE = "Delegation"
Lockit.CONFIG_QUEST_29239_TITLE = "Nordrassil's Bough"
Lockit.CONFIG_QUEST_29240_TITLE = "Emergency Extraction"
Lockit.CONFIG_QUEST_29269_TITLE = "At One"
Lockit.CONFIG_QUEST_29270_TITLE = "Time Grows Short"
Lockit.CONFIG_QUEST_29285_TITLE = "Alignment"
Lockit.CONFIG_QUEST_29307_TITLE = "Heart of Flame" -- Alliance
Lockit.CONFIG_QUEST_29308_TITLE = "Heart of Flame" -- Horde
Lockit.CONFIG_QUEST_29312_TITLE = "The Stuff of Legends" -- Alliance
Lockit.CONFIG_QUEST_29309_TITLE = "The Stuff of Legends" -- Horde

-- Fangs of the Father
Lockit.CONFIG_QUEST_29801_TITLE = "Proving Your Worth"
Lockit.CONFIG_QUEST_29802_TITLE = "A Hidden Message"
Lockit.CONFIG_QUEST_29934_TITLE = "To Ravenholdt"
Lockit.CONFIG_QUEST_29847_TITLE = "To Catch a Thief"
Lockit.CONFIG_QUEST_30092_TITLE = "Our Man in Gilneas"
Lockit.CONFIG_QUEST_30093_TITLE = "Assassinate Creed"
Lockit.CONFIG_QUEST_30106_TITLE = "The Deed is Done"
Lockit.CONFIG_QUEST_30107_TITLE = "Cluster Clutch"
Lockit.CONFIG_QUEST_30108_TITLE = "Our Man in Karazhan"
Lockit.CONFIG_QUEST_30109_TITLE = "Blood of the Betrayer"
Lockit.CONFIG_QUEST_30113_TITLE = "Victory in the Depths"
Lockit.CONFIG_QUEST_30116_TITLE = "Sharpening Your Fangs"
Lockit.CONFIG_QUEST_30118_TITLE = "Patricide"

-- Nasz'uro
Lockit.CONFIG_QUEST_74912_TITLE = "Neltharion's Legacy"
Lockit.CONFIG_QUEST_74913_TITLE = "Memories of an Artifact"
Lockit.CONFIG_QUEST_74923_TITLE = "It Takes a Village to Make an Artifact"
Lockit.CONFIG_QUEST_74924_TITLE = "Nasz'uro, the Unbound Legacy"

-- Fyr'alath
Lockit.CONFIG_QUEST_77093_TITLE = "The Shadowflame Axe"
Lockit.CONFIG_QUEST_77191_TITLE = "Handling It"
Lockit.CONFIG_QUEST_77791_TITLE = "Handling It: Symbiotic Glowspore Grip"
Lockit.CONFIG_QUEST_77886_TITLE = "Handling It: Shadowed Dreamleaf"
Lockit.CONFIG_QUEST_78159_TITLE = "Handling It: Glowspore Grip"
Lockit.CONFIG_QUEST_78160_TITLE = "To the Test: Symbiotic Glowspore Grip"
Lockit.CONFIG_QUEST_77833_TITLE = "Handling It: Concentrated Sophic Vellum"
Lockit.CONFIG_QUEST_78155_TITLE = "Handling It: Radiant Fleck of Ash"
Lockit.CONFIG_QUEST_78156_TITLE = "Handling It: Radiant Vellum"
Lockit.CONFIG_QUEST_78002_TITLE = "To The Test: Concentrated Sophic Vellum"
Lockit.CONFIG_QUEST_77835_TITLE = "Handling It: Rune of Shadowbinding"
Lockit.CONFIG_QUEST_78003_TITLE = "Handling It: Taut Tethercoil"
Lockit.CONFIG_QUEST_78153_TITLE = "Handling It: Prototype Rune"
Lockit.CONFIG_QUEST_78154_TITLE = "To the Test: Rune of Shadowbinding"
Lockit.CONFIG_QUEST_77192_TITLE = "An Axe Tempered"
Lockit.CONFIG_QUEST_77193_TITLE = "The Power of Temptation"

-- Guides

Lockit.UI_GUIDE_WEEKLY_STATUS_KILLED = "|cnNORMAL_FONT_COLOR:This week:|r |A:common-icon-checkmark:15:15|a |cnDIM_GREEN_FONT_COLOR:Killed|r"
Lockit.UI_GUIDE_WEEKLY_STATUS_NOT_KILLED = "|cnNORMAL_FONT_COLOR:This week:|r|A:QuestLegendary:15:15|a|cnWARNING_FONT_COLOR:NOT Killed|r"
Lockit.UI_GUIDE_OBTAIN_ITEM = "Obtain %s"
Lockit.UI_GUIDE_LOOT_ITEM = "Loot %s"

-- Sulfuras
Lockit.UI_GUIDE_SULFURAS_TITLE = "Ragnaros"
Lockit.UI_GUIDE_SULFURAS_LOCATION = "|cnNORMAL_FONT_COLOR:Location:|r Burning Steppes / Searing Gorge (Eastern Kingdoms)"
Lockit.UI_GUIDE_SULFURAS_INSTANCE = "|cnNORMAL_FONT_COLOR:Raid:|r Molten Core"
Lockit.UI_GUIDE_SULFURAS_EYE_DROP_CHANCE = "|cnNORMAL_FONT_COLOR:Drop chance:|r approx. 4%"
Lockit.UI_GUIDE_SULFURAS_HAMMER_CRAFT_TITLE = "Craft Summary"
Lockit.UI_GUIDE_SULFURAS_HAMMER_CRAFT_INFO = "To get the recipe, +1 |cnIQ4:%s|r is required (|cnNORMAL_FONT_COLOR:%d in total|r).\n|cnNORMAL_FONT_COLOR:Note:|r The hammer is tradeable so any Blacksmith with the recipe learned can craft it."
Lockit.UI_GUIDE_SULFURAS_HAMMER_CRAFT_NOTE = " * The counters include reagents in |cnNORMAL_FONT_COLOR:Bags|r, |cnNORMAL_FONT_COLOR:Bank|r, and |cnNORMAL_FONT_COLOR:Warband Bank|r."
Lockit.UI_GUIDE_SULFURAS_HAMMER_BUY_OR = "OR"
Lockit.UI_GUIDE_SULFURAS_HAMMER_BUY_TITLE = "Buy the hammer on |cnNORMAL_FONT_COLOR:the Auction House|r"
Lockit.UI_GUIDE_SULFURAS_FINISH_TITLE = "Create the Legendary"
Lockit.UI_GUIDE_SULFURAS_FINISH_EQUIP_ITEM = "Equip the legendary to earn the Feat of Strength!"

-- Azzinoth
Lockit.UI_GUIDE_AZZINOTH_TITLE = "Illidan\nStormrage"
Lockit.UI_GUIDE_AZZINOTH_LOCATION = "|cnNORMAL_FONT_COLOR:Location:|r Shadowmoon Valley (Outland)"
Lockit.UI_GUIDE_AZZINOTH_INSTANCE = "|cnNORMAL_FONT_COLOR:Raid:|r Black Temple"
Lockit.UI_GUIDE_AZZINOTH_DROP_CHANCE = "|cnNORMAL_FONT_COLOR:Drop chance:|r approx. 5% (each drops separately)"

-- Thoridal
Lockit.UI_GUIDE_THORIDAL_TITLE = "Kil'jaeden\nThe Deceiver"
Lockit.UI_GUIDE_THORIDAL_LOCATION = "|cnNORMAL_FONT_COLOR:Location:|r Isle of Quel'Danas (old, teleport from Shattrath)"
Lockit.UI_GUIDE_THORIDAL_INSTANCE = "|cnNORMAL_FONT_COLOR:Raid:|r Sunwell Plateau"
Lockit.UI_GUIDE_THORIDAL_DROP_CHANCE = "|cnNORMAL_FONT_COLOR:Drop chance:|r approx. 7%"

-- Rae'shalare
Lockit.UI_GUIDE_RAESHALARE_TITLE = "Sylvanas\nWindrunner"
Lockit.UI_GUIDE_RAESHALARE_LOCATION = "|cnNORMAL_FONT_COLOR:Location:|r The Maw (Shadowlands)"
Lockit.UI_GUIDE_RAESHALARE_INSTANCE = "|cnNORMAL_FONT_COLOR:Raid:|r Sanctum of Domination"
Lockit.UI_GUIDE_RAESHALARE_DROP_CHANCE = "|cnNORMAL_FONT_COLOR:Drop chance:|r approx. 3%-5%"

-- Armory window
Lockit.UI_ARMORY_PREVIEW_OWNED_DATE_SEQUENCE = "Date: %s"
Lockit.UI_ARMORY_PREVIEW_GUIDE_HEADER = "Guide"
Lockit.UI_ARMORY_PREVIEW_GUIDE_STAGE_COUNTER = "Stage %d/%d"

Lockit.UI_ARMORY_PREVIEW_GUIDE_QUEST_START_TITLE = "Start the quest %s"       -- %s: a Quest title
Lockit.UI_ARMORY_PREVIEW_GUIDE_QUEST_COMPLETE_TITLE = "Complete the quest %s" -- %s: a Quest title
Lockit.UI_ARMORY_PREVIEW_GUIDE_LOOT_TITLE = "Loot %s (%d/%d)"                 -- %s: an item name; %d - counter current/total.
Lockit.UI_ARMORY_PREVIEW_GUIDE_OBTAIN_TITLE = "Obtain %s (%d/%d)"             -- %s: an item name; %d - counter current/total.
Lockit.UI_ARMORY_PREVIEW_GUIDE_REPUTATION_TITLE = "Earn %s status with %s"    -- 1st %s: Rank name (Friendly, etc.); 2nd %s: Faction name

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
Lockit.CHECKMARK_ICON = "|A:common-icon-checkmark:%d:%d|a"
Lockit.CROSS_ICON = "|A:common-icon-redx:%d:%d|a"

-- Debug

Lockit.DEBUG_UNEXPECTED_ENUM_ELEMENT = "Enum `%s` doesn't contain element: %s."
Lockit.DEBUG_SAVED_VARIABLE_CONFLICT = "Save table `%s` doesn't contain a key: %s!"
-- #endregion
