AddCSLuaFile()

if SERVER then
	resource.AddFile("materials/vgui/ttt/dynamic/roles/icon_alko.vmt")
end

function ROLE:PreInitialize()
	self.color = Color(195, 115, 25, 255)

	self.abbr = "alko"
	self.score.killsMultiplier = 2
	self.score.teamKillsMultiplier = -8
	self.defaultTeam = TEAM_INNOCENT
	self.defaultEquipment = SPECIAL_EQUIPMENT

	self.conVarData = {
		pct = 0.15,
		maximum = 2,
		minPlayers = 7,

		credits = 1,
		creditsAwardDeadEnable = 1,
		creditsAwardKillEnable = 0,

		togglable = true,
		shopFallback = SHOP_FALLBACK_DETECTIVE
	}
end

function ROLE:Initialize()
	roles.SetBaseRole(self, ROLE_INNOCENT)
end
