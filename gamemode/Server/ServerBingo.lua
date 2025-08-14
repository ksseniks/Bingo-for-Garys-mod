---------------------------------CHECKING FOR AUTISM---------------------------------
if (SERVER) then
	---------------------------------CREATE CONVAR---------------------------------
	CreateConVar("ks_numberRoundsInMap", 5)
	CreateConVar("ks_counterRoundsInMap", 0, 2048 + 8192)
	---------------------------------END CREATE CONVAR---------------------------------
	--==========================================================================================================--
	---------------------------------PLAYER SPAWN---------------------------------
	local startBingo = false
	function BingoPlayerSpawn(player) 
		player:Freeze(true)

		timer.Simple(0.1, function() 
			if (!startBingo) then
				SetWaitingMan(player)
			else
				SetBingoMan(player)
			end
		end)
	end
	---------------------------------PLAYER SPAWN END---------------------------------
	--==========================================================================================================--
	---------------------------------TYPES OF PEOPLE---------------------------------
	function SetWaitingMan(player)
		player:SetRunSpeed(450)
		player:SetWalkSpeed(400)
		player:Give("VoitingButton")
		player:Freeze(false)
	end
		
	function SetBingoMan(player)
		player:Give("ObjectCatcher")
		timer.Simple(6.2, function()
			player:Freeze(false)
			player:SetRunSpeed(350)
			player:SetWalkSpeed(300)
		end)
	end
	---------------------------------END TYPES OF PEOPLE---------------------------------
	--==========================================================================================================--
	---------------------------------FILTER ENTITY FOR BINGO--------------------------------	
	local exceptions = { "models/gibs/wood_gib01a.mdl",  "models/gibs/wood_gib01b.mdl",  "models/gibs/wood_gib01c.mdl",  "models/gibs/wood_gib01d.mdl",  "models/gibs/wood_gib01e.mdl",  "models/props_c17/playground_swingset_seat01a.mdl",  "models/props_canal/canalmap001.mdl",  "models/props_junk/garbage128_composite001a.mdl",  "models/props_junk/garbage128_composite001b.mdl",  "models/props_junk/garbage128_composite001c.mdl",  "models/props_junk/garbage128_composite001d.mdl",  "models/props_junk/garbage256_composite001a.mdl",  "models/props_junk/garbage256_composite001b.mdl",  "models/props_junk/garbage256_composite002a.mdl",  "models/props_junk/garbage256_composite002b.mdl",  "models/props_junk/garbage_carboard002a.mdl",  "models/props_junk/garbage_bag001a.mdl",  "models/props_junk/garbage_glassbottle001a.mdl",  "models/props_junk/garbage_coffeemug001a.mdl",  "models/props_junk/garbage_glassbottle003a.mdl",  "models/props_junk/glassBottle01a.mdl",  "models/props_junk/glassjug01.mdl",  "models/props_lab/box01a.mdl",  "models/props_lab/box01b.mdl",  "models/props_lab/chess.mdl",  "models/props_lab/corkboard001.mdl",  "models/props_lab/corkboard002.mdl",  "models/props_lab/headcrabprep.mdl",  "models/props_lab/securitybank.mdl",  "models/props_lab/servers.mdl",  "models/props_lab/tpplugholder_single.mdl",  "models/props_lab/tpplugholder.mdl",  "models/props_lab/workspace001.mdl",  "models/props_lab/workspace002.mdl",  "models/props_lab/workspace003.mdl",  "models/props_lab/workspace004.mdl",  "models/props_c17/Frame002a.mdl",  "models/props_junk/cardboard_box004a_gib01.mdl",  "models/props_junk/cardboard_box004a.mdl",  "models/props_junk/cardboard_box003b_gib01.mdl",  "models/props_junk/cardboard_box003b.mdl",  "models/props_junk/cardboard_box003b.mdl",  "models/props_junk/cardboard_box003a_gib01.mdl",  "models/props_junk/cardboard_box003a.mdl",  "models/props_junk/cardboard_box002b.mdl",  "models/props_junk/cardboard_box002a_gib01.mdl",  "models/props_junk/cardboard_box002a.mdl",  "models/props_junk/cardboard_box001b.mdl",  "models/props_junk/cardboard_box001a_gib01.mdl",  "models/props_junk/cardboard_box001a.mdl",  "models/props_junk/TrashDumpster02b.mdl",  "models/props_wasteland/cranemagnet01a.mdl",  "models/props_wasteland/dockplank01b.mdl",  "models/props_canal/canal_bridge04.mdl",  "models/props_canal/canal_cap001.mdl",  "models/props_citizen_tech/windmill_blade002a.mdl",  "models/props_citizen_tech/windmill_blade004a.mdl",  "models/props_canal/canal_bridge03b.mdl",  "models/props_canal/canal_bridge03a.mdl",  "models/props_canal/canal_bridge02.mdl",  "models/props_canal/canal_bridge01.mdl",  "models/props_c17/utilitypole01a.mdl",  "models/props_c17/utilitypole01d.mdl",  "models/props_c17/utilitypole01b.mdl",  "models/props_c17/utilitypole02b.mdl",  "models/props_c17/utilitypole03a.mdl",  "models/props_canal/bridge_pillar02.mdl",  "models/props_canal/canal_bridge01.mdl",  "models/props_canal/canal_bridge02.mdl",  "models/props_c17/metalladder002b.mdl",  "models/props_c17/metalladder002.mdl",  "models/props_c17/metalladder001.mdl",  "models/props_combine/weaponstripper.mdl",  "models/props_combine/headcrabcannister01a.mdl",  "models/props_combine/combine_window001.mdl",  "models/props_combine/combine_fence01b.mdl",  "models/props_combine/combine_fence01a.mdl",  "models/props_combine/combine_bridge_b.mdl",  "models/Cranes/crane_frame.mdl",  "models/props_c17/column02a.mdl",  "models/nova/w_headcrab.mdl",  "models/nova/w_headgear.mdl",  "models/player/items/humans/graduation_cap.mdl",  "models/player/items/humans/top_hat.mdl",  "models/balloons/hot_airballoon.mdl",  "models/balloons/hot_airballoon_basket.mdl",  "models/maxofs2d/construct_sign.mdl",  "models/items/item_item_crate_chunk01.mdl",  "models/items/item_item_crate_chunk02.mdl",  "models/items/item_item_crate_chunk05.mdl",  "models/items/item_item_crate_chunk06.mdl",  "models/items/item_item_crate_chunk07.mdl",  "models/items/item_item_crate_chunk08.mdl",  "models/items/item_item_crate_chunk09.mdl",  "models/items/Flare.mdl",  "models/items/BoxFlares.mdl"}
	local numLines = 96

	local numReadyEnt = {}
	local NumCopForBingo = 4
	local arrayForBoolExc = {}
	local propPhysicsEntity = {}
	local filteredPropPhysEnt = {}

	function FilterBingo()
		-------------------------------CLEARING FILTER--------------------------------
		table.Empty(propPhysicsEntity)
		table.Empty(arrayForBoolExc)
		table.Empty(filteredPropPhysEnt)
		table.Empty(numReadyEnt)
		-------------------------------ADD ENTITY LIST--------------------------------
		for i, worldEntity in ipairs(ents.GetAll()) do
			if(worldEntity:GetClass() == "prop_physics" || worldEntity:GetClass() == "prop_dynamic" || worldEntity:GetClass() == "prop_physics_multiplayer") then
				table.insert(propPhysicsEntity, worldEntity:GetModel())
			end
		end

		local exception = false
		for _,PropPhysEnt in ipairs(propPhysicsEntity) do
			for _,exce in ipairs(exceptions) do
				if (PropPhysEnt == exce) then
					exception = true
					break
				end
			end
			if (!exception) then
			    if (!arrayForBoolExc[PropPhysEnt]) then
		       		filteredPropPhysEnt[#filteredPropPhysEnt + 1] = PropPhysEnt
			       	arrayForBoolExc[PropPhysEnt] = true
		       	end
		    end
		    exception = false
		end

		local count = 0
		for _,filPropPhysEnt in ipairs(filteredPropPhysEnt) do
			for _,PropPhysEnt in ipairs(propPhysicsEntity) do
				if (PropPhysEnt == filPropPhysEnt) then
					count = count + 1
				end
			end
			if (count >= NumCopForBingo) then
				numReadyEnt[#numReadyEnt + 1] = filPropPhysEnt
			end
			count = 0
		end

		return true
	end
	---------------------------------END FILTER ENTITY FOE BINGO--------------------------------
	--==========================================================================================================--
	---------------------------------START BINGO---------------------------------
	function StartBingo()
		for i, onlinePlayers in ipairs(player.GetAll()) do
			net.Start("Send Notification!")
			net.WriteString("The game begins!")
			net.WriteInt(2, 32)
			net.Send(onlinePlayers)
		end

		timer.Simple(2, function()
			startBingo = true

			timer.Simple(0.1, function()
				SendBingoList()
			end)

			GenerationBingo()
			RunConsoleCommand("gmod_admin_cleanup")
			for i, onlinePlayers in ipairs(player.GetAll()) do
				onlinePlayers:Spawn()
			end
		end)
	end
	---------------------------------END START BINGO---------------------------------
	--==========================================================================================================--
	---------------------------------GENERATION BINGO--------------------------------
	local tableRand = {}
	local bingoTable = {}
	local tableRandBool = true
	function GenerationBingo()
		table.Empty(bingoTable)

		if (!numReadyEnt[1]) then --If the list of untitles from the card is not generated, then we generate it.
			if (FilterBingo()) then end
		end

		for i = 0, 24 do --We get random objects from the list of all objects
			while true do
				tableRand = table.Random(numReadyEnt)
				for id, bingoTab in pairs (bingoTable) do
					if (bingoTab == tableRand) then
						tableRandBool = false
						break
					end
				end
				if (tableRandBool) then
					bingoTable[#bingoTable + 1] = tableRand
					break
				end
				tableRandBool = true
			end
		end
	end
	---------------------------------END GENERATION BINGO--------------------------------
	--=========================================================================================================--
	---------------------------------SEND BINGO LIST FOR CLIENT--------------------------------
	util.AddNetworkString("The bingo list is ready.")
	function SendBingoList()
		for i, onlinePlayers in ipairs(player.GetAll()) do
			net.Start("The bingo list is ready.")
			net.WriteTable(bingoTable)
	    	net.Send(onlinePlayers)
	    end
	end
	---------------------------------END SEND BINGO LIST FOR CLIENT--------------------------------
	--==========================================================================================================--
	---------------------------------VOITING VERIFICATION---------------------------------
	function VotingVerification()
	    for i, onlinePlayers in ipairs(player.GetAll()) do
	    	if (!onlinePlayers.ReadyForBingo) then
				return false
			end
		end

		StartBingo()

		return true
	end
	---------------------------------END VOITING VERIFICATION---------------------------------
	--=========================================================================================================--
	---------------------------------GET BINGO SERVER----------------------------------
	function GetBingoServer() 
		return bingoTable
	end
	---------------------------------END GET BINGO SERVER----------------------------------
	--==========================================================================================================--
	---------------------------------REMOVE ENTITY----------------------------------
	function RemoveEntity(entity) 
		entity:SetKeyValue("targetname", "disTarg")
		local dis = ents.Create("env_entity_dissolver")
		dis:SetKeyValue("magnitude", "5")
		dis:SetKeyValue("dissolvetype", "3")
		dis:SetKeyValue("target", "disTarg")
		dis:Spawn()
		dis:Fire("Dissolve", "disTarg", 0)
		dis:Fire("kill", "", 0)

		timer.Simple(1, function()
			print(entity)
			if (entity:IsValid()) then
				RemoveEntity(entity) 
			end
		end)
	end
	---------------------------------END REMOVE ENTITY----------------------------------
	--=========================================================================================================--
	---------------------------------PLAYER WON THE ROUND----------------------------------
	util.AddNetworkString("The player won the round!")
	local wonRoundPlayer = {}
	function ThePlayerWonRound(winner, bestTime)
		wonRoundPlayer[winner:Nick()] = bestTime
		GetConVar("ks_counterRoundsInMap"):SetInt(GetConVar("ks_counterRoundsInMap"):GetInt() + 1)
		
		for i, onlinePlayers in ipairs(player.GetAll()) do
			net.Start("Send Notification!")
			net.WriteString(winner:Nick() .. " won the bingo " .. bestTime[1] .. "m " .. bestTime[2] .. "s !")
			net.WriteInt(6, 32)
			net.Send(onlinePlayers)

			onlinePlayers:StripWeapons()
			onlinePlayers:Freeze(true)
		end

		timer.Simple(4, function()
			for i, onlinePlayers in ipairs(player.GetAll()) do
				onlinePlayers:Freeze(false)
			end
			ResetBingo()
		end)
	end

	net.Receive("The player won the round!", function()
		local winner = net.ReadEntity()
		local bestTime = net.ReadTable()
		ThePlayerWonRound(winner, bestTime)
	end)
	---------------------------------END PLAYER WON THE ROUND----------------------------------
	--=========================================================================================================--
	---------------------------------LAUNCH THE WINNER UI----------------------------------
	util.AddNetworkString("Launch the winner UI for Server!")
	util.AddNetworkString("Launch the winner UI for Client!")

	net.Receive("Launch the winner UI for Server!", function()
		local winner = NULL
		local bestTime = 9999999999999
		for id, time in pairs(wonRoundPlayer) do
			if (time[1] * 60 + time[2] < bestTime) then 
				bestTime = time[1] * 60 + time[2]
				for i, onlinePlayers in ipairs(player.GetAll()) do
					if (onlinePlayers:Nick() == id) then
						winner = onlinePlayers
					end
				end
			end
		end

		for i, onlinePlayers in ipairs(player.GetAll()) do
			net.Start("Launch the winner UI for Client!")
			net.WriteEntity(winner)
			net.WriteInt(bestTime, 32)
			net.Send(onlinePlayers)
			onlinePlayers:StripWeapons()
			onlinePlayers:Freeze(true)
		end
		timer.Simple(30, function()
			RunConsoleCommand("changelevel", game.GetMap())
		end)
	end)
	---------------------------------END LAUNCH THE WINNER UI----------------------------------
	--=========================================================================================================--
	---------------------------------RESET BINGO----------------------------------
	util.AddNetworkString("Reset bingo list.")
	function ResetBingo()
		if (startBingo) then
			startBingo = false
			RunConsoleCommand("gmod_admin_cleanup")
			for i, onlinePlayers in ipairs(player.GetAll()) do
				net.Start("Reset bingo list.")
				net.WriteBit(1)
				net.Send(onlinePlayers)

				onlinePlayers.ReadyForBingo = false
				onlinePlayers:StripWeapons()
				onlinePlayers:Spawn()
			end
		end
	end
	concommand.Add("ks_resetBingo", ResetBingo)
	---------------------------------END RESET BINGO---------------------------------
end
---------------------------------END CHECKING FOR AUTISM---------------------------------