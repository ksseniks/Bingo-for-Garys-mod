---------------------------------CHECKING FOR AUTISM---------------------------------
if (SERVER) then
	---------------------------------ADD NETWORK STRING---------------------------------
	util.AddNetworkString("Print chat message!")
	util.AddNetworkString("Send Notification!")
	---------------------------------END ADD NETWORK STRING---------------------------------
	--==========================================================================================================--
	---------------------------------ENTITY FREEZE---------------------------------
	function EntityFreeze(entity, entityFreezes)-----True freezes, false unfreezes
		local phys = entity:GetPhysicsObject()

		if IsValid(phys) then
			phys:EnableMotion(!entityFreezes)
		end

		if entityFreezes then
			entity:SetMoveType(MOVETYPE_NONE)
		else
			entity:SetMoveType(MOVETYPE_VPHYSICS)
		end
	end
	---------------------------------END ENTITY FREEZE---------------------------------
end
---------------------------------END CHECKING FOR AUTISM---------------------------------