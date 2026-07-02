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

local SYLVANAS_ENCOUNTER_ID = 2441

--#endregion

--- Guide step: Complete a quest.
---@class (exact) GuideFrameRaeshalare : GuideFrameBase, GuideFrameRaeshalareXml
LegendaryArmory_GuideFrameRaeshalareMixin = CreateFromMixins(LegendaryArmory_GuideFrameBaseMixin)

---@param self GuideFrameRaeshalare
---@param guidePanel PreviewGuidePanelXml
function LegendaryArmory_GuideFrameRaeshalareMixin:Init(guidePanel)
    -- Logger:Log("[GuideFrameRaeshalare] Init")
    LegendaryArmory_GuideFrameBaseMixin.Init(self, guidePanel)

    do
        local panel = self.BossPoster
        panel.Header:SetText("WANTED")
        panel.Text:SetText(Lockit.UI_GUIDE_RAESHALARE_TITLE)
    end

    do
        local panel = self.BossInfo
        panel.Location:SetText(Lockit.UI_GUIDE_RAESHALARE_LOCATION)
        panel.Instance:SetText(Lockit.UI_GUIDE_RAESHALARE_INSTANCE)
        panel.DropChance:SetText(Lockit.UI_GUIDE_RAESHALARE_DROP_CHANCE)
    end
end

---@param self GuideFrameRaeshalare
function LegendaryArmory_GuideFrameRaeshalareMixin:UpdateKillStatus()
    local kjInfo = Config.BOSS_ENCOUNTER_INFO[SYLVANAS_ENCOUNTER_ID]
    local isKilled = API:IsBossKilled(kjInfo)
    local killText = isKilled
        and Lockit.UI_GUIDE_WEEKLY_STATUS_KILLED
        or Lockit.UI_GUIDE_WEEKLY_STATUS_NOT_KILLED
    self.BossInfo.KillStatus:SetText(killText)

    self.BossPoster.Art:SetDesaturated(isKilled)
end

---@param self GuideFrameRaeshalare
function LegendaryArmory_GuideFrameRaeshalareMixin:OnShow()
    -- Logger:Log("[GuideFrameRaeshalare] OnShow")

    self:UpdateKillStatus()
end

--#region Xml annotations

--- `LegendaryArmory_GuideFrameRaeshalareTemplate`
---@class GuideFrameRaeshalareXml : Frame
---@field Title FontString
---@field DropChance FontString
---@field Location FontString
---@field KillStatus FontString
--#endregion
