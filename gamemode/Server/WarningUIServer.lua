---------------------------------CHECKING FOR AUTISM---------------------------------
if (SERVER) then
	---------------------------------THIS IS A SINGLE PLAYER GAME--------------------------------
	util.AddNetworkString("This is a Single Player game.")
	function CheckSinglePlayer()
		if (game.SinglePlayer()) then
			for i, onlinePlayers in ipairs(player.GetAll()) do
				net.Start("This is a Single Player game.")
				net.WriteBit(1)
				net.Send(onlinePlayers)
			end
		end
	end
	---------------------------------END THIS IS A SINGLE PLAYER GAME--------------------------------
	--=========================================================================================================--
	---------------------------------CHECKING QUANITY ENTITY--------------------------------
	util.AddNetworkString("Not enough entities.")
	function CheckQuanEntity()
		if (!game.SinglePlayer()) then
			if (FilterBingo()) then
				if (#numReadyEnt < 25) then
					timer.Simple(0.1, function()
						for i, onlinePlayers in ipairs(player.GetAll()) do
							net.Start("Not enough entities.")
							net.WriteBit(1)
							net.Send(onlinePlayers)
						end
					end)
				end
			end
		end
	end
	---------------------------------END CHECKING QUANITY ENTITY--------------------------------
end
---------------------------------END CHECKING FOR AUTISM---------------------------------