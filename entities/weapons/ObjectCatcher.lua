---------------------------------INCLUDE-------------------------------- 
AddCSLuaFile()
---------------------------------LIST ENT.NAME_VARIABLES-------------------------------- 
SWEP.ViewModel		= "models/weapons/c_stunstick.mdl"
SWEP.WorldModel		= "models/weapons/w_stunbaton.mdl"

SWEP.Base 			= "weapon_base" 

SWEP.UseHands 		= true
SWEP.DrawCrosshair 	= true
SWEP.DrawAmmo 		= false
SWEP.ViewModelFOV 	= 60
SWEP.Primary 		= 10

SWEP.BingoEntExc  = {}
---------------------------------END LIST ENT.NAME_VARIABLES-------------------------------- 
--==========================================================================================================--
---------------------------------CHECKING FOR AUTISM---------------------------------
if (SERVER) then
	-----------------------INITIALIZE---------------------------------
	function SWEP:Initialize()
		self:SetHoldType("melee")
		for i, worldEntity in ipairs(ents.GetAll()) do
			if(worldEntity:GetClass() == "prop_physics" || worldEntity:GetClass() == "prop_dynamic" || worldEntity:GetClass() == "prop_physics_multiplayer") then
				EntityFreeze(worldEntity, false)
			end
		end
	end
	-----------------------END INITIALIZE---------------------------------
	--==========================================================================================================--
	-----------------------CHECKING ENTITY SERVER---------------------------------
	function SWEP:CheckingEntityServer(entity)
		local exception = false
		for i = 1, #self.BingoEntExc  do
			if (entity:GetModel() == self.BingoEntExc [i]) then
				exception = true
				break
			end
		end

		if (!exception) then
			for id, bingoTab in pairs(GetBingoServer()) do
				if (entity:GetModel() == bingoTab) then
					self.BingoEntExc [#self.BingoEntExc  + 1] = bingoTab
					print("Add entity")
					RemoveEntity(entity)
					return true
				end
			end
		end
		return false
	end
	-----------------------END CHECKING ENTITY SERVER---------------------------------
end
---------------------------------CHECKING FOR AUTISM---------------------------------
--==========================================================================================================--
-----------------------PRIMARY ATTACK---------------------------------
local hitSounds = {
	Sound("weapons/stunstick/stunstick_impact1.wav"),
	Sound("weapons/stunstick/stunstick_impact2.wav")
}

function SWEP:PrimaryAttack()
	if (self:GetOwner():IsValid() && self:GetOwner():GetEyeTrace().Entity:IsValid()) then 
		if(self:GetOwner():GetPos():DistToSqr(self:GetOwner():GetEyeTrace().HitPos) < 5000) then

			local effectData = EffectData()
			effectData:SetOrigin(self:GetOwner():GetShootPos() + (self:GetOwner():EyeAngles():Forward() * 45))
			effectData:SetNormal(self:GetOwner():EyeAngles():Forward())
			util.Effect("StunstickImpact", effectData)

			self.Weapon:SendWeaponAnim(ACT_VM_HITCENTER)
			self:EmitSound(hitSounds[math.random(1, #hitSounds)])

			if (!self:CheckingEntity()) then --Checks if there is a limit in the bingo list
				self:EmitSound("buttons/button11.wav")
				self:GetOwner():Freeze(true)
				timer.Simple(0.2, function()
					if (self:GetOwner() != nil) then
						self:GetOwner():Freeze(false)
					end
				end)
			else
				self:EmitSound("buttons/button19.wav")
			end
		end

		self:SetNextPrimaryFire(CurTime()  + 0.35)
	end
end
-----------------------END PRIMARY ATTACK---------------------------------
--==========================================================================================================--
-----------------------SECONADARY ATTACK---------------------------------
function SWEP:SecondaryAttack()
	return false
end
-----------------------END SECONADARY ATTACK---------------------------------
--==========================================================================================================--
-----------------------CHECKING ENTITY---------------------------------
local expectionClassTable = {
	"prop_physics",
	"prop_dynamic",
	"prop_physics_multiplayer",
}
function SWEP:CheckingEntity()
	local entity = self:GetOwner():GetEyeTrace().Entity
	if entity:IsValid() then
		for id, entityClass in pairs(expectionClassTable) do
			if (entity:GetClass() == entityClass) then
				---------------------------------CHECKING FOR AUTISM---------------------------------
				if (SERVER) then
					return self:CheckingEntityServer(entity)
				else
					return DeleteEntityFromBingoList(entity)
				end
				---------------------------------END CHECKING FOR AUTISM---------------------------------
			end
		end
	end
end
-----------------------END CHECKING ENTITY---------------------------------