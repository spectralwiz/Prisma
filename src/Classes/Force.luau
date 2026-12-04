--!strict

const TweenService = game:GetService("TweenService")

const Types = require("../Types")
const Utils = require("../Utility/Utils")

const GetPosition = Utils.GetPosition
const PointOnNumberSequence = Utils.PointOnNumberSequence

const Force = {}
Force.__index = Force

--[=[ 
	Returns a new Force.
]=]
function Force.new(config: Types.ForceConfig): Types.Force
	assert(config.Origin, "[Prisma]: Forces must have a defined Origin!")
	
	return setmetatable({
		Type = config.Type or "Linear",
		Origin = config.Origin,
		Strength = config.Strength or 0,
		Radius = config.Radius or math.huge,
		RadiusLimitEnabled = config.RadiusLimitEnabled ~= false,
		EasingStyle = config.EasingStyle,
		EasingDirection = config.EasingDirection or Enum.EasingDirection.Out,
	}, Force) :: Types.Force
end

--[=[
	Given a starting position and delta time, transforms the initial velocity and acceleration based on the force configuration, returning new values for both.
]=]
function Force.ApplyAt(self: Types.Force, position: Vector3, velocity: Vector3, acceleration: Vector3, deltaTime: number): (Vector3, Vector3)
	local origin = GetPosition(self.Origin)
	
	if not origin then return velocity, acceleration end
	
	local radius = self.Radius
	local diff = origin - position
	local unit = diff.Unit
	local distance = diff.Magnitude
	local distAlpha
	
	if distance > radius then
		if self.RadiusLimitEnabled then
			return velocity, acceleration
		else
			distAlpha = 1
		end
	else
		distAlpha = distance / radius
	end
	
	local easing = self.EasingStyle
	local direction = self.EasingDirection or Enum.EasingDirection.Out
	local strAlpha: number
	
	if typeof(easing) == "EnumItem" then
		strAlpha = TweenService:GetValue(distAlpha, easing :: Enum.EasingStyle, direction)
	elseif easing then
		local isInverse = direction == Enum.EasingDirection.Out or (distAlpha > 0.5 and direction == Enum.EasingDirection.InOut)
		
		if isInverse then
			distAlpha = 1 - distAlpha
		end
		
		if typeof(easing) == "NumberSequence" then
			strAlpha = PointOnNumberSequence(easing, distAlpha)
		elseif typeof(easing) == "function" then
			strAlpha = easing(distAlpha)
		end
		
		if isInverse then
			strAlpha = 1 - strAlpha
		end
		
		if direction == Enum.EasingDirection.InOut then
			strAlpha /= 2
		end
	else
		strAlpha = 1
	end
	
	if self.Type == "Linear" then
		acceleration += (unit * self.Strength * strAlpha)
	elseif self.Type == "Angular" then
		local alpha = math.clamp(deltaTime * self.Strength * strAlpha, 0, 1)
		local newDir = velocity.Unit:Lerp(unit, alpha)
		velocity = newDir.Unit * velocity.Magnitude
	end
	
	return velocity, acceleration
end

return Force
