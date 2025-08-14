AddCSLuaFile()
DEFINE_BASECLASS("player_default")

---------------------------------PLAYER LOADOUT---------------------------------
local PLAYER = {}
function PLAYER:SetupDataTables()
	BaseClass.SetupDataTables( self )
end

function PLAYER:Loadout()
	self.Player:SetCollisionGroup(COLLISION_GROUP_PASSABLE_DOOR) 
end
---------------------------------PLAYER LOADOUT END---------------------------------
--==========================================================================================================--
---------------------------------REGISTER CLASS---------------------------------
player_manager.RegisterClass("PlayerBingo", PLAYER, "player_default")
---------------------------------REGISTER CLASS END---------------------------------