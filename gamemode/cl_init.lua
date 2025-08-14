--INCLUDE
include("Client/ClientUtils.lua")
include("Client/ClientBingo.lua")
include("Client/EndGameUi.lua")
include("Client/MainUi.lua")
include("Client/WarningUi")
include("Base/PlayerBingo.lua")
--INCLUDE END
---------------------------------HIDE WEAPON PICKUP AND AMMO--------------------------------
hook.Add("HUDWeaponPickedUp", "HideWeaponPickup", function()
	return true 
end)

hook.Add("HUDAmmoPickedUp", "HideAmmoPickup", function()
	return true
end)
---------------------------------END HIDE WEAPON PICKUP AND AMMO--------------------------------
--======================================================================================================--	
---------------------------------REMOVE HUD INDICATOR--------------------------------	
local CHud = { "CHudDamageIndicator", "CHudHealth", "CHudBattery", "CHudAmmo" }
hook.Add("HUDShouldDraw", "HideShitHUD", function(name) 
	for id, Hud in ipairs(CHud) do
		if (name == Hud) then 
			return false 
		end
	end
end)
---------------------------------END REMOVE HUD INDICATOR--------------------------------