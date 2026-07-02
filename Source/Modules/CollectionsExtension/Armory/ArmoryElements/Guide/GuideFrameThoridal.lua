local addonName, AddonTbl = ...

---@type LA_API
local API = AddonTbl.LA_API

---@type Logger
local Logger = API.Logger
---@type Config
local Config = API.Config
---@type Lockit
local Lockit = API.Lockit

--#region Constants

local KILJAEDAN_ENCOUNTER_ID = 1596

--#endregion

--- Guide step: Complete a quest.
---@class (exact) GuideFrameThoridal : GuideFrameBase, GuideFrameThoridalXml
LegendaryArmory_GuideFrameThoridalMixin = CreateFromMixins(LegendaryArmory_GuideFrameBaseMixin)

---@param self GuideFrameThoridal
---@param guidePanel PreviewGuidePanelXml
function LegendaryArmory_GuideFrameThoridalMixin:Init(guidePanel)
    -- Logger:Log("[GuideFrameThoridal] Init")
    LegendaryArmory_GuideFrameBaseMixin.Init(self, guidePanel)

    do
        local panel = self.BossPoster
        panel.Header:SetText("WANTED")
        panel.Text:SetText(Lockit.UI_GUIDE_THORIDAL_TITLE)
    end

    do
        local panel = self.BossInfo
        panel.Location:SetText(Lockit.UI_GUIDE_THORIDAL_LOCATION)
        panel.Instance:SetText(Lockit.UI_GUIDE_THORIDAL_INSTANCE)
        panel.DropChance:SetText(Lockit.UI_GUIDE_THORIDAL_DROP_CHANCE)
    end
end

---@param self GuideFrameThoridal
function LegendaryArmory_GuideFrameThoridalMixin:UpdateKillStatus()
    local kjInfo = Config.BOSS_ENCOUNTER_INFO[KILJAEDAN_ENCOUNTER_ID]
    local isKilled = API:IsBossKilled(kjInfo)
    local killText = isKilled
        and Lockit.UI_GUIDE_WEEKLY_STATUS_KILLED
        or Lockit.UI_GUIDE_WEEKLY_STATUS_NOT_KILLED
    self.BossInfo.KillStatus:SetText(killText)

    self.BossPoster.Art:SetDesaturated(isKilled)
end

---@param self GuideFrameThoridal
function LegendaryArmory_GuideFrameThoridalMixin:OnShow()
    -- Logger:Log("[GuideFrameThoridal] OnShow")

    self:UpdateKillStatus()
end

--#region Xml annotations

--- `LegendaryArmory_GuideFrameThoridalTemplate`
---@class GuideFrameThoridalXml : Frame
---@field Title FontString
---@field DropChance FontString
---@field Location FontString
---@field KillStatus FontString
--#endregion
