GP_FX_MouthFog_01 = {
	pos = (0.0, 0.0, -0.0)
	angles = (0.0, 0.0, 0.0)
	Class = ParticleObject
	ParticleType = FlexParticle
	type = flat
	active
	CreatedAtStart
	attach
	ApplyPositionOffset
	bone = Bone_Tongue
	EmitRangeDims = (0.0, 0.0, 0.0)
	emit_Target = (0.0, 0.0, 1.0)
	EmitAngle = (0.0, 0.0, 0.0)
	force = (0.0, 0.05, 0.0)
	WindCoeff = 0.0
	LocalWindCoeff = 0.0
	EmitterVelocityWeight = 0.0
	AngleSpread = 1.0
	LifeRange = (0.8, 1.2)
	emit_rate = 3.0
	EmitterIndependent = 1
	max = 2
	TimeSeed = 0.0
	lifeTime = 0.0
	emitNum = 0
	FollowEmitter = 0.0
	EmitFunction = onoff
	SizeRange = [
		(0.06, 0.06)
		(0.2, 0.2)
	]
	SpeedRange = (0.1, 0.3)
	RotVel = (1.0, -1.0)
	RotVelTimeScale = 0.5
	EmitDelayStart = 0.0
	PathFollowTime = 0.0
	History = 2
	HistoryListCoordinateSpace = world
	color = -1143800040
	LOD_Default
	QuickMaterial = {
		DiffuseTextureEnabled
		DiffuseTexture = PH_Smoke_SinglePuff_Blend_02
		SpecularPower = 0
		alphacutoff = 1
		blendMode = blend
		SoftEdge
		SoftedgeScale = 1.0
		Burn
		BurnValue = 0.8
		QuadAnimationFPS = 0
	}
	ParticleColor = [
		-256
		-256
		-1
		-1
		-1
		-1
		-256
		-256
	]
	VertexWeight = [
		0.054329004
		0.27441105
		1.0
	]
}
