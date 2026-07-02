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

--- Init Legendaries runtime data.
function LA_API:InitLegendaryData()
    -- self.Logger:Log("[API] Initing Legendaries data...")

    ---@type LegendaryData[]
    local legendariesData = {}

    for _, legendaryConfig in ipairs(self.Config.LEGENDARIES) do
        --- Shared table containing runtime Delve data.
        ---@class (exact) LegendaryData
        ---@field config LegendaryConfig [LegendaryConfig](lua://LegendaryConfig) table associated with the Legendary.
        ---@field name string Localized name of the Legendary or its set.
        ---@field icon number Item icon ID.
        ---@field isOwned boolean Whether this Legendary is owned on the player's account.
        ---@field isUnlockedByCharacter boolean Whether this Legendary is owned by the specific character.
        ---@field completionDate string Formatted date when the Legendary has been obtained.
        local data = {
            config = legendaryConfig,
            name = "UNKNOWN",
            icon = 0,
            isOwned = false,
            isUnlockedByCharacter = false,
            completionDate = "UNKNOWN"
        }

        table.insert(legendariesData, data)
    end

    self.Variables.legendariesData = legendariesData
end

--- Iterate through all Legendaries and update their runtime data.
function LA_API:UpdateLegendaryData()
    -- self.Logger:Log("[API] Start updating Legendaries data...")

    for _, legendaryData in ipairs(self.Variables.legendariesData) do
        local _, _, _, completed, month, day, year,
        _, _, _, _, _, wasEarnedByMe, earnedBy, _ = GetAchievementInfo(legendaryData.config.achievement)

        legendaryData.isOwned = completed
        legendaryData.isUnlockedByCharacter = wasEarnedByMe

        legendaryData.completionDate = string.format("%d/%d/%d", day, month, year)

        local item = Item:CreateFromItemID(legendaryData.config.itemCodeMain)
        item:ContinueOnItemLoad(function()
            legendaryData.name = legendaryData.config.isItemSet and C_Item.GetItemSetInfo(legendaryData.config.itemSetID)
                or item:GetItemName()
            legendaryData.icon = item:GetItemIcon()
        end)
    end

    -- self.Logger:Log("[API] Finished updating Legendaries data")
end

--- Check the lock out info for a boss
---@param bossInfo BossEncounterInfo
---@return boolean isKilled Whether the boss locked out or not
function LA_API:IsBossKilled(bossInfo)
    for i = 1, GetNumSavedInstances(), 1 do
        local name, lockoutId, reset, difficultyId, locked, extended, instanceIDMostSig, isRaid, maxPlayers, difficultyName, numEncounters, encounterProgress, extendDisabled, instanceId =
            GetSavedInstanceInfo(i)

        -- LA_API.Logger:Log("Checking boss `%d` in %s", encounterIndex, name)
        if instanceId == bossInfo.instanceID then
            return locked and select(3, GetSavedInstanceEncounterInfo(i, bossInfo.encounterIndex)) or false
        end
    end

    return false
end
