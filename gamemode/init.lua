--PIZDEC
AddCSLuaFile("Client/ClientUtils.lua")
AddCSLuaFile("Client/ClientBingo.lua")
AddCSLuaFile("Client/EndGameUi.lua")
AddCSLuaFile("Client/MainUi.lua")
AddCSLuaFile("Client/WarningUi")
AddCSLuaFile("cl_init.lua")
--PIZDEC END
--=============================--
--INCLUDE
include("Server/WarningUIServer.lua")
include("Server/ServerUtils.lua")
include("Server/ServerBingo.lua")
include("Base/PlayerBingo.lua")
--INCLUDE END
--=============================--
--DEFINE
DEFINE_BASECLASS("gamemode_base")
--DEFINE END
--=============================--
---------------------------------PLAYER JOIN---------------------------------
function GM:PlayerInitialSpawn(player, transiton)
	BaseClass.PlayerInitialSpawn(self, player, transiton)
end
---------------------------------PLAYER JOIN END---------------------------------
--==========================================================================================================--
---------------------------------PLAYER SPAWN---------------------------------
function GM:PlayerSpawn(player, transiton)
	player_manager.SetPlayerClass(player, "PlayerBingo")
	BaseClass.PlayerSpawn(self, player, transiton)
	BingoPlayerSpawn(player)
end
---------------------------------PLAYER SPAWN END---------------------------------
--==========================================================================================================--
---------------------------------CAN PLAYER SUICIDE---------------------------------
function GM:CanPlayerSuicide() 
	return false
end
---------------------------------END CAN PLAYER SUICIDE---------------------------------
--==========================================================================================================--
---------------------------------INITIALIZE POST ENTITY---------------------------------
function GM:InitPostEntity()
	timer.Simple(2, function()
		CheckSinglePlayer()
		CheckQuanEntity()
	end)
	RunConsoleCommand("mp_falldamage", "1")
	RunConsoleCommand("sbox_playershurtplayers", "0")
	RunConsoleCommand("sv_vmanip_kick_damage", "0.01")
end
---------------------------------END INITIALIZE POST ENTITY---------------------------------
---------------------------------DISABLE PLAYER THE TAKE DAMAGE---------------------------------
function GM:PlayerShouldTakeDamage(player, attacker)
	return false
end
---------------------------------END DISABLE PLAYER THE TAKE DAMAGE---------------------------------