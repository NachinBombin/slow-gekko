AddCSLuaFile()

ENT.Base                  = "npc_vj_creature_base"
ENT.Type                  = "ai"
ENT.PrintName             = "Gekko"
ENT.Author                = "BombinBase"
ENT.Category              = "VJ Base"
ENT.Spawnable             = true
ENT.AdminSpawnable        = true
ENT.AutomaticFrameAdvance = true
ENT.IsVJBaseSNPC          = true

ENT.Model = {"models/metal_gear_solid_4/enemies/gekko.mdl"}

ENT.VJ_NPC_Class = {"CLASS_COMBINE"}
ENT.HullType     = HULL_LARGE
ENT.StartHealth  = 3000

ENT.MovementType             = VJ_MOVETYPE_GROUND
ENT.UsePoseParameterMovement = true
ENT.DisableWandering         = false
ENT.IdleAlwaysWander         = true

-- Effective real-world speeds (motor delivers ~65% of requested value):
-- WalkSpeed 140 → ~90 u/s actual   (close range patrol/approach)
-- RunSpeed  430 → ~280 u/s actual  (long range chase)
ENT.WalkSpeed = 140
ENT.RunSpeed  = 800

-- VJ Base chase speed switching
ENT.VJ_RunToEnemy             = true
ENT.VJ_RunToEnemyDistance     = 900   -- beyond this distance → run

ENT.TurningSpeed = 1000

ENT.SightDistance = 18000
ENT.EnemyTimeout  = 60

ENT.ConstantlyFaceEnemy             = true
ENT.ConstantlyFaceEnemy_IfVisible   = false
ENT.ConstantlyFaceEnemy_IfAttacking = false
ENT.ConstantlyFaceEnemy_Postures    = "Both"
ENT.ConstantlyFaceEnemy_MinDistance = 0

-- Animation tables
-- Walk/Run are handled by TranslateActivity in init.lua.
-- Defining AnimTbl_Walk/Run here causes "temptable is nil" spam.
ENT.AnimTbl_Idle        = {"idle"}
ENT.AnimTbl_RangeAttack = {"idle"}
ENT.AnimTbl_Flinch      = false
ENT.AnimTbl_Death       = false

-- Melee: disabled
ENT.HasMeleeAttack = false

-- Range attack
ENT.HasRangeAttack                        = true
ENT.RangeAttackProjectiles                = false
ENT.RangeAttackMinDistance                = 900
ENT.RangeAttackMaxDistance                = 6000
ENT.TimeUntilRangeAttackProjectileRelease = 0.1
ENT.NextRangeAttackTime                   = 4
ENT.NextAnyAttackTime_Range               = 1.5

ENT.DisablePhysicsOnDamage = true

-- Sounds
ENT.HasSounds     = true
ENT.NoIdleChatter = true
ENT.SoundTbl_Death = {
    "mechassault_2/mechs/mech_explode1.ogg",
    "mechassault_2/mechs/mech_explode2.ogg",
}
ENT.SoundTbl_Alert = {"mgs4/gekko/se_stage_mg_shadowmoses_gek_alert.wav"}

-- Blood
ENT.Bleeds     = true
ENT.BloodColor = BLOOD_COLOR_RED