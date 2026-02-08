local addonName, AddonTbl = ...

---@type LegendaryArmory
local LegendaryArmory = AddonTbl.LegendaryArmory

---@type Logger
local Logger = LegendaryArmory.Logger
---@type Config
local Config = LegendaryArmory.Config

--#region Constants

---@type string
local ARMORY_TAB_PORTRAIT_TEXTURE = "interface/icons/inv_hammer_unique_sulfuras"

---@type integer
local COLLECTIONS_TABS_COUNT = 7
--#endregion

---@class CollectionsExtension
---@field Armory Armory
local CollectionsExtension = {}
LegendaryArmory.CollectionsExtension = CollectionsExtension

---@param self CollectionsExtension
---@param frame Frame CollectionsJournal
function CollectionsExtension:OnUpdateSelectedTab(frame)
    -- Logger:Log("[CollectionsExtension] OnUpdateSelectedTab hook")

    ---@type Frame
    local CollectionsJournal = frame

    if CollectionsJournal_GetTab(CollectionsJournal) ~= self.Armory.TabButton:GetID() then
        self.Armory.Frame:Hide()

        return
    end

    CollectionsJournal:SetPortraitToAsset(ARMORY_TAB_PORTRAIT_TEXTURE)
    CollectionsJournal:SetTitle(_G["LOOT_JOURNAL_LEGENDARIES"])
    self.Armory.Frame:Show()
end

---@param self CollectionsExtension
function CollectionsExtension:OnPostShow()
    Logger:Log("[CollectionsExtension] OnPostShow")

    ---@type Frame
    local CollectionsJournal = CollectionsJournal

    if CollectionsJournal_GetTab(CollectionsJournal) == self.Armory.TabButton:GetID() then
        Logger:Log("[CollectionsExtension] Addon tab opened")
    end
end

---@param self CollectionsExtension
function CollectionsExtension:Init()
    -- Logger:Log("[CollectionsExtension] Init started...")

    ---@type Frame
    local CollectionsJournal = CollectionsJournal

    if not CollectionsJournal then
        Logger:Log("[CollectionsExtension] CollectionsJournal is nil. Cannot init!")
        return
    end

    -- Armory
    do
        self.Armory:Init(CollectionsJournal)

        -- Very awkward but inherited Collections tabs are not deselected by default...
        if CollectionsJournal_GetTab(CollectionsJournal) == self.Armory.TabButton:GetID() then
            PanelTemplates_SelectTab(self.Armory.TabButton)
        else
            PanelTemplates_DeselectTab(self.Armory.TabButton)
        end

        PanelTemplates_SetNumTabs(CollectionsJournal, COLLECTIONS_TABS_COUNT)
    end

    -- Remove if unused.
    -- CollectionsJournal:HookScript("OnShow",
    --     function()
    --         CollectionsExtension:OnPostShow()
    --     end
    -- )

    hooksecurefunc("CollectionsJournal_UpdateSelectedTab",
        function(frame)
            CollectionsExtension:OnUpdateSelectedTab(frame)
        end
    )
end

EventUtil.ContinueOnAddOnLoaded(LegendaryArmory.Definitions.DependencyAddonName.collectionsJournal,
    function()
        CollectionsExtension:Init()
    end
)
