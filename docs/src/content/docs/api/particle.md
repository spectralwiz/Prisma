---
title: Particle
description: Particle API Documentation
---

Particles are customizable objects which affect their [Instance](#instance) based on properties such as [Size](#size) and [Color](#color), which may change over their [Lifetime](#lifetime).

## Functions

___

### MoveTo

```luau
Particle:MoveTo(cframe: CFrame): ()
```

Updates the particle's [CFrame](#cframe) and moves its [Instance](#instance) to said location. The instance update is deferred and batched for performance, but will occur even if the particle is culled.

| Parameter | Type | Description |
|---|---|---|
| cframe | [CFrame](https://create.roblox.com/docs/en-us/reference/engine/datatypes/CFrame) | The new CFrame of the particle. |

### Update

```luau
Particle:Update(deltaTime: number): ()
```

Advances the particle's simulation by the specified time, in seconds.

| Parameter | Type | Description |
|---|---|---|
| deltaTime | number | The time to advance the simulation by. |

### VisualUpdate

```luau
Particle:VisualUpdate(): ()
```

Immediately visual properties such as [Size](#size) and [Color](#color) to the particle's [Instance](#instance), even if it is currently culled.

### AddForce

```luau
Particle:AddForce(config: ForceConfig): Force
```

Adds a new [Force](../force) to the particle, accelerating it based on distance from a target location.

| Parameter | Type | Description |
|---|---|---|
| config | [ForceConfig](../types#forceconfig) | Parameters for the new Force object. |

| Returns | Description |
|---|---|
| [Force](../force) | The new Force object. |

### RemoveForce

```luau
Particle:RemoveForce(force: Force): ()
```

Removes a force from the particle.

| Parameter | Type | Description |
|---|---|---|
| force | [Force](../force) | The Force object to remove. |

### Destroy

```luau
Particle:Destroy(): ()
```

Destroys the particle.


## Particle Properties

___

Properties relating to the particle object itself.

### CreationTime

```luau
Particle.CreationTime: number
```

A read-only property representing the time (via [os.clock()](https://create.roblox.com/docs/en-us/reference/engine/libraries/os#clock)) when the particle was created.

### ElapsedTime

```luau
Particle.ElapsedTime: number
```

A read-only property representing the amount of time, in seconds, that the particle has existed for. This property is affected by [TimeScale](#timescale), so a negative value can cause it to decrease.

### Emitter

```luau
Particle.Emitter: Emitter?
```

A read-only property referencing the [Emitter](../emitter) that the particle originated from, if it was created by one.

### Id

```luau
Particle.Id: number
```

A read-only property representing the unique ID of the particle.

### Instance

```luau
Particle.Instance: BasePart | Model | Attachment
```

Read-only property referencing the instance that the particle object is associated with and its properties are applied to.

### Lifetime

```luau
Particle.Lifetime: number
```

The lifespan of the particle, in seconds. The particle will automatically be destroyed once [ElapsedTime](#elapsedtime) exceeds this value.

### TimeScale

```luau
Particle.TimeScale: number
```

A multiplier to the overall running speed of the particle. A value of `2` runs twice as fast, a value of `0.5` runs half as fast, and a value of `0` freezes in time. Defaults to `1`.

Unlike ParticleEmitters, Prisma also allows TimeScale to be negative, causing the particle to move in reverse. However, this is not guaranteed to be accurate to the path the particle previously took.

:::note
Setting TimeScale to a negative value may have unintended effects when combined with some properties, such as collisions and forces.
:::

## Transform Properties

___

Properties relating to the particle's size, position, orientation, or motion.

### Acceleration

```luau
Particle.Acceleration: Vector3
```

The global-axis acceleration of the particle, measured in studs per second squared. Defaults to [Vector3.zero](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Vector3#zero).

### Adornee

```luau
Particle.Adornee: BasePart | Attachment | Bone?
```

The instance that the particle is attached to. Used by [LockedToPart](#lockedtopart) and [Emitter.VelocityInheritance](../emitter#velocityinheritance).

### CFrame

```luau
Particle.CFrame: CFrame
```

The current, up-to-date CFrame of the particle.

Note that this may not be equivalent to the [Instance](#instance)'s CFrame if the particle is currently culled.

### Drag

```luau
Particle.Drag: number
```

Determines the rate at which the particle will lose half of its speed through exponential decay. Setting this property to a negative value will cause speed to grow exponentially instead. Defaults to `0`.

### FaceVelocity

```luau
Particle.FaceVelocity: boolean
```

Determines whether the particle rotates to face the direction of its velocity. Defaults to `false`. Overrides the [LookAt](#lookat) and [RotSpeed](#rotspeed) properties if `true`.

### GravityInfluence

```luau
Particle.GravityInfluence: number
```

A multiplier to how much the particle is affected by [Workspace.Gravity](https://create.roblox.com/docs/en-us/reference/engine/classes/Workspace#Gravity), where `0` is no gravity, `1` fully respects gravity, and `-1` is anti-gravity. Defaults to `0`.

### IgnoreAdorneeRotation

```luau
Particle.IgnoreAdorneeRotation: boolean
```

If [LockedToPart](#lockedtopart) is `true`, this property defines whether the particle should only follow its [Adornee](#adornee)'s translation, ignoring any changes to rotation.

### LookAngle

```luau
Particle.LookAngle: CFrame
```

A rotational offset added to the target rotation of the particle when [FaceVelocity](#facevelocity) or [LookAt](#lookat) are defined. This can be used to adjust how the particle 'looks' towards its target. Defaults to [CFrame.new](https://create.roblox.com/docs/en-us/reference/engine/datatypes/CFrame#new).

### LockedToPart

```luau
Particle.LockedToPart: boolean
```

Determines whether the particle is attached to and moves with its [Adornee](#adornee). Defaults to `false`.

### LookAt

```luau
Particle.LookAt: BasePart | Attachment | Camera | CFrame | Vector3?
```

Defines a target for the particle to track, rotating to face towards it. If set to a CFrame or Vector3, will face that position. If set to a valid instance type, will follow the instance as it moves. Overrides [RotSpeed](#rotspeed) if set.

### LookStrength

```luau
Particle.LookStrength: number
```

A multiplier to how quickly the particle turns to face its target when [LookAt](#lookat) is defined. Defaults to `1`.

### OnTransform

```luau
Particle.OnTransform: ((self: Particle, cframe: CFrame) -> CFrame?)?
```

An optional callback function to be run when the [CFrame](https://create.roblox.com/docs/en-us/reference/engine/datatypes/CFrame) of the particle's [Instance](#instance) is modified (by automatic updates or [MoveTo](#moveto)). The function receives the particle and the expected [CFrame](https://create.roblox.com/docs/en-us/reference/engine/datatypes/CFrame) as parameters and can return an "override" CFrame to set instead.

See [Custom Update Logic](../../guides/update_functions) for a tutorial with examples.

:::note
Returning a CFrame that is very far away from [Particle.CFrame](#cframe) may cause the particle to be culled incorrectly and return false positives/negatives from spatial query functions.
:::

### OnUpdate

```luau
Particle.OnUpdate: ((
        self: Particle,
        cframe: CFrame,
        velocity: Vector3,
        size: Vector3 | number?
    ) -> (CFrame?, Vector3?, Vector3 | number?)
)?
```

An optional callback function to be run whenever a simulation update occurs for this particle.

When called, the function receives the following parameters:

- `self`: The particle being updated.
- `cframe`: The new CFrame of the particle.
- `velocity`: The new velocity of the particle.
- `size`: The new size of the particle (if [Size](#size) is defined), represented as a Vector3 for BasePart particles and a `number` otherwise.

The function can optionally return up to three values (pass `nil` to skip overriding a value):

1. `CFrame?`: Overrides the new CFrame of the particle if defined.
2. `Vector3?`: Overrides the new velocity of the particle if defined.
3. `Vector3 | number?`: Overrides the new size of the particle if defined.

This can be utilized to create custom behavior for particles; See [Custom Update Logic](../../guides/update_functions) for a tutorial with examples.

### Position

```luau
Particle.Position: Vector3
```

The current, up-to-date position of the particle. Equivalent to `Particle.CFrame.Position`.

Note that this may not be equivalent to the [Instance](#instance)'s Position if the particle is currently culled.

### RotDrag

```luau
Particle.RotDrag: number
```

Functions similarly to [Drag](#drag), determining the rate at which particles will lose their rotation speed. Defaults to `0`.

### RotSpeed

```luau
Particle.RotSpeed: Vector3
```

The current angular velocity of the particle, in radians per second.

### Size

```luau
Particle.Size: Vector3 | number | NumberSequence | {number | NumberSequence}?
```

Determines the size of the particle, in studs, over its lifetime. Functions differently based on the type of [Instance](#instance):

- [BasePart](https://create.roblox.com/docs/en-us/reference/engine/classes/BasePart): Sets the size of the part. Can be resized on individual axes.
- [Model](https://create.roblox.com/docs/en-us/reference/engine/classes/Model): Calls [:ScaleTo()](https://create.roblox.com/docs/en-us/reference/engine/classes/Model#ScaleTo) on the model.
- [Attachment](https://create.roblox.com/docs/en-us/reference/engine/classes/Attachment): No effect, but can still be read by [OnVisualUpdate](#OnVisualUpdate) for custom logic.

Since [BasePart.Size](https://create.roblox.com/docs/en-us/reference/engine/classes/BasePart#Size) is a [Vector3](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Vector3) and [Model.Scale](https://create.roblox.com/docs/en-us/reference/engine/classes/Model#Scale) is a `number`, Prisma will automatically convert the value of this property to whichever is appropriate when applying the transform. When converting a [Vector3](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Vector3) to a number, the highest value across the three axes is used.

This property likewise accepts several formats:

- [Vector3](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Vector3) or `number`: The instance's size will be set to that value and remain constant over its lifespan.
- [NumberSequence](https://create.roblox.com/docs/en-us/reference/engine/datatypes/NumberSequence): The instance's size will linearly interpolate through the sequence over its total lifetime.
- `table`: An array representing the X, Y, and Z axes, with each value remaining constant if it is a `number` or linearly interpolating if it is a [NumberSequence](https://create.roblox.com/docs/en-us/reference/engine/datatypes/NumberSequence).
- `nil`: Will not modify size.

```luau title="Examples"
local particle = Prisma.Emit({
    EmitterCFrame = CFrame.new(0, 10, 0)
})[1]

-- Applies as Vector3.new(1, 1, 1) for BaseParts, :ScaleTo(1) for Models
particle.Size = 1

-- Applies as Vector3.new(1, 5, 1) for BaseParts, :ScaleTo(5) for models
particle.Size = Vector3.new(1, 5, 1)

-- BaseParts interpolate from Vector3.new(1, 1, 1) to Vector3.new(2, 2, 2) over their lifespan while Y remains at 1
-- Models scale from 1 to 2 over their lifespan
particle.Size = NumberSequence.new(1, 2)

-- BaseParts interpolate the X and Z axes from 1 to 5 over their lifespan
-- Models scale from 1 to 5 over their lifespan
particle.Size = {NumberSequence.new(1, 5), 1, NumberSequence.new(1, 5)}

-- Does not modify size
particle.Size = nil
```

### Velocity

```luau
Particle.Velocity: Vector3
```

The current linear velocity of the particle, in studs per second.

### WindAffectsDrag

```luau
Particle.WindAffectsDrag: boolean
```

Determines whether [Drag](#drag) should follow the [Workspace.GlobalWind](https://create.roblox.com/docs/en-us/reference/engine/classes/Workspace#GlobalWind) vector. Drag must be non-zero for this to have an effect. Defaults to `false`.

## Visual Properties

___

Properties affecting the particle's visual appearance.

### Color

```luau
Particle.Color: Color3 | ColorSequence?
```

Sets the [Color](https://create.roblox.com/docs/en-us/reference/engine/classes/BasePart#Color) of the particle's [BaseParts](https://create.roblox.com/docs/en-us/reference/engine/classes/BasePart).

Can either be set to a `Color3` (to maintain a constant value), a [ColorSequence](https://create.roblox.com/docs/en-us/reference/engine/datatypes/ColorSequence) (to linearly interpolate over the sequence throughout the particle's lifespan) Or `nil` (to not modify it at all).

### OnVisualUpdate

```luau
Particle.OnVisualUpdate: ((
    particle: Particle,
    color: Color3?,
    reflectance: number?,
    transparency: number?
    ) -> (Color3?, number?, number?)
)?,
```

An optional callback function to be run whenever a visual update occurs for this particle.

When called, the function receives the following parameters:

- `self`: The particle being updated.
- `color`: The new color of the particle (if [Color](#color) is defined).
- `reflectance`: The new reflectance of the particle (if [Reflectance](#reflectance) is defined).
- `transparency`: The new transparency of the particle (if [Transparency](#transparency) is defined).

The function can optionally return up to three values (pass `nil` to skip overriding a value):

1. `Color3?`: Overrides the new color of the particle if defined.
2. `number?`: Overrides the new reflectance of the particle if defined.
3. `number?`: Overrides the new transparency of the particle if defined.

This can be utilized to create custom behavior for particles; See [Custom Update Logic](../../guides/update_functions) for a tutorial with examples.

### Reflectance

```luau
Particle.Reflectance: number | NumberSequence?
```

Sets the [Reflectance](https://create.roblox.com/docs/en-us/reference/engine/classes/BasePart) of the particle's [BaseParts](https://create.roblox.com/docs/en-us/reference/engine/classes/BasePart), with `0` being no reflectance and `1` fully reflecting the skybox.

Can either be set to a `number` (to maintain a constant value), a [NumberSequence](https://create.roblox.com/docs/en-us/reference/engine/datatypes/NumberSequence) (to linearly interpolate over the sequence throughout the particle's lifespan) Or `nil` (to not modify it at all).

### Transparency

```luau
Particle.Transparency: number | NumberSequence?
```

Sets the [Transparency](https://create.roblox.com/docs/en-us/reference/engine/classes/BasePart) of the particle's [BaseParts](https://create.roblox.com/docs/en-us/reference/engine/classes/BasePart), with `0` being fully visible and `1` being completely invisible.

Can either be set to a `number` (to maintain a constant value), a [NumberSequence](https://create.roblox.com/docs/en-us/reference/engine/datatypes/NumberSequence) (to linearly interpolate over the sequence throughout the particle's lifespan) Or `nil` (to not modify it at all).

## Collision Properties

___

Configuration properties for particle collisions.

### CollisionParams

```luau
Particle.CollisionParams: RaycastParams?
```

An optional RaycastParams instance for configuring collision logic when [CollisionsEnabled](#collisionsenabled) is `true`. If undefined, a default set of parameters with `IgnoreWater = true` and `RespectCanCollide = true` is used.

### CollisionsEnabled

```luau
Particle.CollisionsEnabled: boolean
```

Determines whether the particle can collide with world geometry. 

:::note
Prisma's implementation of collisions is currently somewhat unpolished. When using them, note the following:

- Particles with collisions are significantly more expensive to update, so they should be used sparingly.
- Collisions are performed via Shapecasting and may be unreliable.
    - Shapecasts cannot exceed 1024 studs of distance at once and may not support excessively large parts.
- The collision geometry of a particle is a sphere with its radius scaled by [Size](#size).
- Collisions between particles are currently unsupported.
:::

### Elasticity

```luau
Particle.Elasticity: number
```

If [CollisionsEnabled](#collisionsenabled) is `true`, this determines the amount of velocity the particle retains on collision. A value of `0` will lose all velocity on contact, while a value of `1` is perfectly elastic. Values above `1` will gain velocity on collision. Must be greater than or equal to `0`. Defaults to `1`.

### Friction

```luau
Particle.Friction: number
```

If [CollisionsEnabled](#collisionsenabled) is `true`, this affects how quickly the particle decelerates when moving against a surface, with a value of `0` losing no velocity and values above `0` gradually increasing the rate of deceleration. Must be greater than or equal to `0`. Defaults to `0`.

## Performance Properties

___

Properties mainly relevant for optimization.

### AdaptiveFramerateEnabled

```luau
Particle.AdaptiveFramerateEnabled: boolean
```

Controls how this particle's updates are affected by distance from the camera. If `true`, the update frequency will decrease as distance from the camera increases and/or [Size](#size) decreases, improving performance. Defaults to `true`.

### Framerate

```luau
Particle.Framerate: number
```

Controls the *maximum* update rate of the particle. This can be lowered to improve performance and/or to create stylized effects. Defaults to `240`.

Particles will never be updated more than once per frame, even if this value exceeds the device's framerate. 

### ParticleCullingEnabled

```luau
Particle.ParticleCullingEnabled: boolean
```

Determines whether this particle's updates should be culled for performance. If `true`, the particle's [Instance](#instance) will only be updated if it is roughly within view of the camera. Defaults to `true`.

Although this propertly significantly improves performance, it can cause visual artifacts when used with particles that contain Trails or other effects and may need to be disabled in such cases.

## Events

___

### Collided

```luau
Particle.Collided: Signal<RaycastResult>
```

Fired when the particle collides with a surface (if [CollisionsEnabled](#collisionsenabled) is `true`).

| Parameter | Type | Description |
|---|---|---|
| result | [RaycastResult](https://create.roblox.com/docs/en-us/reference/engine/datatypes/RaycastResult) | Contains the results of the casting operation that resulted in a collision. |

### Destroyed

```luau
Particle.Destroyed: Signal<>
```

Fires when the particle is destroyed.