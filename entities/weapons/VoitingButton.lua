---------------------------------INCLUDE-------------------------------- 
AddCSLuaFile()
---------------------------------LIST ENT.NAME_VARIABLES-------------------------------- 
SWEP.ViewModel		= "models/weapons/c_bugbait.mdl"
SWEP.WorldModel		= "models/weapons/w_bugbait.mdl"

SWEP.Base 			= "weapon_base" 

SWEP.UseHands 		= true
SWEP.DrawCrosshair 	= false
SWEP.DrawAmmo 		= false
SWEP.ViewModelFOV 	= 60

SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic = false

SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = false
---------------------------------END LIST ENT.NAME_VARIABLES-------------------------------- 
--==========================================================================================================--
---------------------------------CHECKING FOR AUTISM---------------------------------
if (SERVER) then
	-----------------------INITIALIZE---------------------------------
	function SWEP:Initialize()
		self:SetHoldType("melee")
		for i, worldEntity in ipairs(ents.GetAll()) do
			if(worldEntity:GetClass() == "prop_physics" || worldEntity:GetClass() == "prop_dynamic" || worldEntity:GetClass() == "prop_physics_multiplayer") then
				EntityFreeze(worldEntity, true)
			end
		end
	end
	-----------------------END INITIALIZE---------------------------------
	--==========================================================================================================--
	-----------------------WEAPON DEPLOY---------------------------------
	function SWEP:Deploy()
		self:GetOwner():ChatPrint("Click \"Attack\" to show that you are ready to play.")
		self.Weapon:SendWeaponAnim(ACT_VM_IDLE)
		self:SetNextPrimaryFire(CurTime() + 0.5)
		return true
	end
	-----------------------END WEAPON DEPLOY---------------------------------
	--==========================================================================================================--
	-----------------------PRIMARY ATTACK---------------------------------
	function SWEP:PrimaryAttack()
		if (self:GetOwner().ReadyForBingo) then
			self:GetOwner().ReadyForBingo = false
			sound.Play("buttons/button10.wav", self:GetOwner():GetPos(), 75, 100, 1)

			net.Start("Print chat message!")
			net.WriteEntity(self:GetOwner())
			net.WriteString("not ready to play bingo!")
			net.Broadcast()
		else
			self:GetOwner().ReadyForBingo = true
			sound.Play("buttons/button6.wav", self:GetOwner():GetPos(), 75, 100, 1)

			net.Start("Print chat message!")
			net.WriteEntity(self:GetOwner())
			net.WriteString("ready for bingo!")
			net.Broadcast()

			VotingVerification()
		end

		self.Weapon:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
		self:SetNextPrimaryFire(CurTime() + 1.75)

		return true
	end
	-----------------------END PRIMARY ATTACK---------------------------------
	--==========================================================================================================--
	-----------------------SECONADARY ATTACK---------------------------------
	function SWEP:SecondaryAttack()
		return false
	end
	-----------------------END SECONADARY ATTACK---------------------------------
end
---------------------------------END CHECKING FOR AUTISM---------------------------------