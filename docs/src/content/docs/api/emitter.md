---
title: Emitter
description: Emitter API Documentation
---

Emitters are customizable objects which automatically create [Particles](../particle) over time.

## Functions

___

### Emit

```luau
Emitter:Emit(particleCount: number?): {Particle}
```

Emits particles a given number of times. The actual quantity of created particles is multiplied by [Amount](#amount).

| Parameter | Type | Description |
|---|---|---|
| particleCount | number? | The number of times to emit particles. Defaults to `1`. |

### Update

```luau
Emitter:Update(deltaTime: number): ()
```

Advances the emitter's simulation by the specified time in seconds, emitting new particles if enough time has elapsed.

Note that this does *not* affect existing particles from the emitter; They will need to be updated separately.

| Parameter | Type | Description |
|---|---|---|
| deltaTime | number | The time to advance the simulation by. |

### Clear

```luau
Emitter:Clear(): ()
```

Destroys all particles that originate from this emitter.

### GetEmissionOffset

```luau
Emitter:GetEmissionOffset(size: Vector3?): CFrame
```

Returns a random [CFrame](https://create.roblox.com/docs/en-us/reference/engine/datatypes/CFrame) offset for particle emission based on the emitter's shape properties.

| Parameter | Type | Description |
|---|---|---|
| size | [Vector3](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Vector3)? | The size of the emission area. Will fall back to [EmitterSize](#emittersize), the [Adornee](#adornee)'s size, or [Vector3.zero](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Vector3#zero) in that order if unspecified. |

| Returns | Description |
|---|---|
| [CFrame](https://create.roblox.com/docs/en-us/reference/engine/datatypes/CFrame) | A random CFrame offset based on the emitter's size and shape properties. |

### GetParticles

```luau
Emitter:GetParticles(): {Particle}
```

Returns an array containing every particle originating from the emitter.

| Returns | Description |
|---|---|
| {[Particle](../particle)} | An array containing every particle originating from the emitter. |

### ForEachParticleInBounds

```luau
Emitter:ForEachParticleInBounds(cframe: CFrame, size: Vector3, callback: (Particle) -> ()): ()
```

Runs a callback function for all particles which originate from this emitter and intersect the given bounding box.

| Parameter | Type | Description |
|---|---|---|
| cframe | [CFrame](https://create.roblox.com/docs/en-us/reference/engine/datatypes/CFrame) | The center CFrame of the bounding box. |
| size | [Vector3](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Vector3) | The size of the bounding box. |
| callback | ([Particle](../particle) -> ()) | A function to be run on every particle intersecting the bounding box.

### ForEachParticleInRadius

```luau
Emitter:ForEachParticleInRadius(position: Vector3, radius: number, callback: (Particle) -> ()): ()
```

Runs a callback function for all particles which originate from this emitter and intersect the given bounding sphere.

| Parameter | Type | Description |
|---|---|---|
| position | [Vector3](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Vector3) | The center position of the bounding sphere. |
| radius | number | The radius of the bounding sphere. |
| callback | ([Particle](../particle) -> ()) | A function to be run on every particle intersecting the bounding sphere.

### SetDirectory

```luau
Emitter:SetDirectory(directory: Instance?): ()
```

Updates the parent of the [Folder](https://create.roblox.com/docs/en-us/reference/engine/classes/Folder) where new particles are parented to. This is useful for rendering particles in [ViewportFrames](https://create.roblox.com/docs/en-us/reference/engine/classes/ViewportFrame).

| Parameter | Type | Description |
|---|---|---|
| directory | Instance? | The location of the folder where new particles are parented to. |

### SetTemplate

```luau
Emitter:SetTemplate(template: BasePart | Model | Attachment?): ()
```

Updates the instance that new particles are cloned from.

| Parameter | Type | Description |
|---|---|---|
| template | [BasePart](https://create.roblox.com/docs/en-us/reference/engine/classes/BasePart) \| [Model](https://create.roblox.com/docs/en-us/reference/engine/classes/Model) \| [Attachment](https://create.roblox.com/docs/en-us/reference/engine/classes/Attachment)? | The template instance to clone from. Defaults to a template particle if `nil`. |

### AddForce

```luau
Emitter:AddForce(config: ForceConfig): Force
```

Adds a new [Force](../force) to the emitter, which accelerates particles based on distance from a target location. Note that Emitter forces apply to both existing and future particles.

| Parameter | Type | Description |
|---|---|---|
| config | [ForceConfig](../types#forceconfig) | Parameters for the new Force object. |

| Returns | Description |
|---|---|
| [Force](../force) | The new Force object. |

### RemoveForce

```luau
Emitter:RemoveForce(force: Force): ()
```

Removes a force from the emitter, causing it to no longer affect particles.

| Parameter | Type | Description |
|---|---|---|
| force | [Force](../force) | The Force object to remove. |

### Destroy

```luau
Emitter:Destroy(): ()
```

Destroys the emitter and all particles originating from it.

## Emitter Properties

___

Properties affecting the emitter itself.

### Adornee

```luau
Emitter.Adornee: BasePart | Attachment | Bone?
```

The instance that the emitter spawns particles from. If set to a [BasePart](https://create.roblox.com/docs/en-us/reference/engine/classes/BasePart), particles emit within the part's bounding box; if set to an [Attachment](https://create.roblox.com/docs/en-us/reference/engine/classes/Attachment) or [Bone](https://create.roblox.com/docs/en-us/reference/engine/classes/Attachment), particles emit at its world position.

### EmitterCFrame

```luau
Emitter.EmitterCFrame: CFrame?
```

An optional CFrame override for the emitter; This is prioritized over the position of [Adornee](#adornee) and can be used to create emitters without the use of instances.

### EmitterSize

```luau
Emitter.EmitterSize: Vector3?
```

An optional size override for the emitter; This is prioritized over the size of [Adornee](#adornee) and can be used to create emitters without the use of instances.

### Enabled

```luau
Emitter.Enabled: boolean
```

Whether the emitter automatically creates particles. Defaults to `true`.

### Id

```luau
Emitter.Id: number
```

A read-only property representing the unique ID of the emitter.

### TimeScale

```luau
Emitter.TimeScale: number
```

A multiplier to the overall running speed of the emitter, as well as all current and future particles. A value of `2` runs twice as fast, a value of `0.5` runs half as fast, and a value of `0` freezes in time. Defaults to `1`.

Unlike ParticleEmitters, Prisma also allows TimeScale to be negative, causing its particles to move in reverse. However, this is not guaranteed to be accurate to the path the particles previously took.

:::note
Setting TimeScale to a negative value may have unintended effects when combined with other features such as collisions and forces.
:::

## Emission Properties

___

Properties which affect how new particles are created.

### Amount

```luau
Emitter.Amount: number | NumberRange
```

Defines the number of particles to create whenever particles are emitted, affecting both automatic emission and [:Emit()](#emit). If set to a NumberRange, will emit a random amount of particles within that range. Defaults to `1`.

This can be useful for creating "burst" effects that emit several particles at once.

### Directory

```luau
Emitter.Directory: Instance?
```

The location of the [Folder](https://create.roblox.com/docs/en-us/reference/engine/classes/Folder) which new particles are parented to. Should only be modified via [SetDirectory()](#setdirectory). Must be defined for automatic particle emission. Defaults to [workspace](https://create.roblox.com/docs/en-us/reference/engine/globals/RobloxGlobals#workspace).

### EmissionDirection

```luau
Emitter.EmissionDirection: Enum.NormalId
```

Defines the face ([Enum.NormalId](https://create.roblox.com/docs/en-us/reference/engine/enums/NormalId)) that particles emit from. Defaults to `Enum.NormalId.Top`.

### Lifetime

```luau
Emitter.Lifetime: number | NumberRange
```

Defines the lifespans of emitted particles, measured in seconds. If set to a NumberRange, each particle will have a random lifetime within that range. Defaults to `NumberRange.new(5, 10)`.

### Rate

```luau
Emitter.Rate: number | NumberRange
```

Defines the number of particles emitted per second while the emitter is [Enabled](#enabled). Can be set to a [NumberRange](https://create.roblox.com/docs/en-us/reference/engine/datatypes/NumberRange) to randomize the the delay between emissions within that range. Defaults to `20`.

### Rotation

```luau
Emitter.Rotation: Vector3 | {number | NumberRange}
```

Determines the initial rotation of particles. Defaults to [Vector3.zero](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Vector3#zero).

If set to a [Vector3](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Vector3), all particles will have the same rotation. Can alternatively be set to an array representing the X, Y, and Z axes, with each value being either a number (for constant values) or a NumberRange (for randomized values within the given range).

```luau
-- All particles are rotated 90 degrees around the Y axis
emitter.Rotation = Vector3.new(0, 90, 0)

-- Randomize rotation within range (-360, 360) for all axes of each individual particle
emitter.Rotation = {
    NumberRange.new(-360, 360),
    NumberRange.new(-360, 360),
    NumberRange.new(-360, 360)
}
```

### RotSpeed

```luau
Emitter.RotSpeed: Vector3 | {number | NumberRange}
```

Determines the rotation speed of particles. Defaults to [Vector3.zero](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Vector3#zero).

If set to a [Vector3](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Vector3), all particles will have the same rotation speed. Can alternatively be set to an array representing the X, Y, and Z axes, with each value being either a number (for constant values) or a NumberRange (for randomized values within the given range). 


### Shape

```luau
Emitter.Shape: Enum.ParticleEmitterShape | (size: Vector3, style: Enum.ParticleEmitterShapeStyle, partial: number) -> CFrame
```

If defined as a [Enum.ParticleEmitterShape](https://create.roblox.com/docs/en-us/reference/engine/enums/ParticleEmitterShape), sets the shape of the emitter to a box, sphere, cylinder, or disc.

This can alternatively be set to a user-defined function to emit in a custom shape. See the [Emission Shapes](../guides/emission_shapes) guide for details.

### ShapeStyle

```luau
Emitter.ShapeStyle: Enum.ParticleEmitterShapeStyle
```

Sets particle emission to either volumetric or surface-only emission depending on the given [Enum.ParticleEmitterShapeStyle](https://create.roblox.com/docs/en-us/reference/engine/enums/ParticleEmitterShapeStyle).

### ShapeInOut

```luau
Emitter.ShapeInOut: Enum.ParticleEmitterShapeInOut
```

Sets whether particles emit outward only, inward only, or in both directions depending on the given [Enum.ParticleEmitterShapeInOut](https://create.roblox.com/docs/en-us/reference/engine/enums/ParticleEmitterShapeInOut).

### ShapePartial

```luau
Emitter.ShapePartial: number
```

Influences particle emission depending on the value of [Shape](#shape). See [ParticleEmitter.ShapePartial](https://create.roblox.com/docs/en-us/reference/engine/classes/ParticleEmitter#ShapePartial) on the Roblox Documentation for details.

Note that unlike 2D ParticleEmitters, ShapePartial also works when [Shape](#shape) is set to `Box`, specifying the inner area proportion. A value of 0 emits within the entire area, while a value of 1 only emits on the outermost faces or edges.

### Speed

```luau
Emitter.Speed: number | NumberRange
```

Defines the initial velocity of emitted particles, measured in studs per second. If set to a NumberRange, each particle will have a random speed within that range. Defaults to `5`.

### SpreadAngle

```luau
Emitter.SpreadAngle: Vector2
```

Determines the angles at which particles may randomly emit, in degrees. Defaults to [Vector2.zero](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Vector2#zero).

### Template

```luau
Emitter.Template: BasePart | Model | Attachment
```

The instance which new particles are cloned from. Should only be modified via [SetTemplate](#settemplate).

It can be set to one of three instance types:

- [BasePart](https://create.roblox.com/docs/en-us/reference/engine/classes/BasePart): Any class of part, including [MeshParts](https://create.roblox.com/docs/en-us/reference/engine/classes/MeshPart). Default particle type.
    - If the part has a [Bone](https://create.roblox.com/docs/en-us/reference/engine/classes/Bone) child, the particle will be moved via [Bone.Transform](https://create.roblox.com/docs/en-us/reference/engine/classes/Bone#Transform).
        - This is faster than setting the part's CFrame, but requires the instance to be a MeshPart weighted to the bone.
- [Model](https://create.roblox.com/docs/en-us/reference/engine/classes/Model): A model containing multiple parts. Visual properties such as [Color](../../api/emitter#color) will affect all BaseParts within the model.
    - The model **must** have a defined PrimaryPart.
    - All parts must be welded together (ideally to the PrimaryPart) via weld constraints or Motor6Ds for the particle to move properly.
    - If the PrimaryPart has a [Bone](https://create.roblox.com/docs/en-us/reference/engine/classes/Bone) child, the particle will be moved via [Bone.Transform](https://create.roblox.com/docs/en-us/reference/engine/classes/Bone#Transform).
- [Attachment](https://create.roblox.com/docs/en-us/reference/engine/classes/BasePart): An invisible point which GUIs or effects such as [Trails](https://create.roblox.com/docs/en-us/reference/engine/classes/Trail) can be parented to.
    - Visual properties such as [Color](../../api/emitter#color) have no effect by default and must be manually implemented by defining [OnVisualUpdate](../../api/emitter#onvisualupdate).

### VelocityInheritance

```luau
Emitter.VelocityInheritance: number
```

If [Adornee](#adornee) is set to a BasePart (or an Attachment with a BasePart parent), this property acts as a multiplier to how much of the adornee's velocity is inherited by emitted particles. Defaults to `0`.

## Particle Properties

___

Properties inherited by the particles created from the emitter.

### Acceleration

```luau
Emitter.Acceleration: Vector3
```

Determines the global-axis acceleration of particles, measured in studs per second squared. Defaults to [Vector3.zero](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Vector3#zero).

### Color

```luau
Emitter.Color: Color3 | ColorSequence?
```

Sets the [Color](https://create.roblox.com/docs/en-us/reference/engine/classes/BasePart#Color) of emitted particles' [BaseParts](https://create.roblox.com/docs/en-us/reference/engine/classes/BasePart).

Can either be set to a [Color3](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Color3) (to maintain a constant value), a [ColorSequence](https://create.roblox.com/docs/en-us/reference/engine/datatypes/ColorSequence) (to linearly interpolate over the sequence throughout the particle's lifespan) Or `nil` (to not modify it at all, retaining the [Template](#template)'s part colors).

### CollisionParams

```luau
Emitter.CollisionParams: RaycastParams?
```

An optional RaycastParams instance for configuring the collision logic of particles when [CollisionsEnabled](#collisionsenabled) is `true`. If undefined, a default set of parameters with `IgnoreWater = true` and `RespectCanCollide = true` is used.

### CollisionsEnabled

```luau
Emitter.CollisionsEnabled: boolean
```

Determines whether particles can collide with world geometry. 

:::note
Prisma's implementation of collisions is currently somewhat unpolished. When using them, note the following:

- Particles with collisions are significantly more expensive to update, so they should be used sparingly.
- Collisions are performed via Shapecasting and may be unreliable.
    - Shapecasts cannot exceed 1024 studs of distance at once and may not support excessively large parts.
- The collision geometry of a particle is a sphere with its radius scaled by [Particle.Size](../particle#size).
- Collisions between particles are currently unsupported.
:::

### Drag

```luau
Emitter.Drag: number
```

Determines the rate at which particles will lose half their speed through exponential decay. Setting this property to a negative value will cause speed to grow exponentially instead. Defaults to `0`.

### Elasticity

```luau
Emitter.Elasticity: number
```

If [CollisionsEnabled](#collisionsenabled) is `true`, this determines the amount of velocity particles retain on collision. A value of `0` will lose all velocity on contact, while a value of `1` is perfectly elastic. Values above `1` will gain velocity on collision. Must be greater than or equal to `0`. Defaults to `1`.

### FaceVelocity

```luau
Emitter.FaceVelocity: boolean
```

Determines whether particles rotate to face the direction of their velocity. Defaults to `false`. Overrides the [LookAt](#lookat) and [RotSpeed](#rotspeed) properties if `true`.

### Friction

```luau
Emitter.Friction: number
```

If [CollisionsEnabled](#collisionsenabled) is `true`, this affects how quickly particles decelerate when moving against a surface, with a value of `0` losing no velocity and values above `0` gradually increasing the rate of deceleration. Must be greater than or equal to `0`. Defaults to `0`.

### GravityInfluence

```luau
Emitter.GravityInfluence: number
```

A multiplier to how much particles are affected by [Workspace.Gravity](https://create.roblox.com/docs/en-us/reference/engine/classes/Workspace#Gravity), where `0` is no gravity, `1` fully respects gravity, and `-1` is anti-gravity. Defaults to `0`.

### IgnoreAdorneeRotation

```luau
Emitter.IgnoreAdorneeRotation: boolean
```

Determines whether emitted particles respect the orientation of their emission CFrame. If set to `true`, [EmissionDirection](#emissiondirection) will use the global axes instead. Defaults to `false`.

If [LockedToPart](#lockedtopart) is `true`, this property also defines whether particles should only follow the [Adornee](#adornee)'s translation, ignoring any changes to rotation.

### LockedToPart

```luau
Emitter.LockedToPart: boolean
```

Determines whether particles are attached to and move with their [Adornee](#adornee). Defaults to `false`.

### LookAngle

```luau
Emitter.LookAngle: CFrame
```

An optional CFrame rotation added to the target rotation of particles when [FaceVelocity](#facevelocity) or [LookAt](#lookat) are defined. This can be used to adjust how particles 'look' towards their target. Defaults to [CFrame.new](https://create.roblox.com/docs/en-us/reference/engine/datatypes/CFrame#new).

### LookAt

```luau
Emitter.LookAt: BasePart | Attachment | Camera | CFrame | Vector3?
```

Defines a target for particles to track, rotating to face towards it. If set to a CFrame or Vector3, will face that position. If set to a valid instance type, will follow the instance as it moves. Overrides [RotSpeed](#rotspeed) if set.

### LookStrength

```luau
Emitter.LookStrength: number
```

A multiplier to how quickly particles turn to face their target when [LookAt](#lookat) is defined. Defaults to `1`.

### OnTransform

```luau
Emitter.OnTransform: ((particle: Particle, cframe: CFrame) -> CFrame?)?
```

An optional callback function to be run when the [CFrame](https://create.roblox.com/docs/en-us/reference/engine/datatypes/CFrame) of [Particle.Instance](../particle#instance) is modified (by automatic updates or [Particle:MoveTo](../particle#moveto)). The function receives the particle and the expected [CFrame](https://create.roblox.com/docs/en-us/reference/engine/datatypes/CFrame) as parameters and can return an "override" CFrame to set instead.

See [Custom Update Logic](../../guides/update_functions) for a tutorial with examples.

:::note
Returning a CFrame that is very far away from [Particle.CFrame](../particle#cframe) may cause the particle to be culled incorrectly and return false positives/negatives from spatial query functions.
:::

### OnUpdate

```luau
Emitter.OnUpdate: ((
    particle: Particle,
    cframe: CFrame,
    velocity: Vector3,
    size: Vector3 | number?
    ) -> (CFrame?, Vector3?, Vector3 | number?)
)?
```

An optional callback function to be run whenever a simulation update occurs for a particle.

When called, the function receives the following parameters:

- `particle`: The [Particle](../particle) object being updated.
- `cframe`: The new CFrame of the particle.
- `velocity`: The new velocity of the particle.
- `size`: The new size of the particle (if [Particle.Size](../particle#size) is defined), represented as a Vector3 for BasePart particles and a `number` otherwise.

The function can optionally return up to three values (pass `nil` to skip overriding a value):

1. `CFrame?`: Overrides the new CFrame of the particle if defined.
2. `Vector3?`: Overrides the new velocity of the particle if defined.
3. `Vector3 | number?`: Overrides the new size of the particle if defined.

This can be utilized to create custom behavior for particles; See [Custom Update Logic](../../guides/update_functions) for a tutorial with examples.

### OnVisualUpdate

```luau
Emitter.OnVisualUpdate: ((
    particle: Particle,
    color: Color3?,
    reflectance: number?,
    transparency: number?
    ) -> (Color3?, number?, number?)
)?,
```

An optional callback function to be run whenever a visual update occurs for a particle.

When called, the function receives the following parameters:

- `particle`: The [Particle](../particle) object being updated.
- `color`: The new color of the particle (if [Particle.Color](../particle#color) is defined).
- `reflectance`: The new reflectance of the particle (if [Particle.Reflectance](../particle#reflectance) is defined).
- `transparency`: The new transparency of the particle (if [Particle.Transparency](../particle#transparency) is defined).

The function can optionally return up to three values (pass `nil` to skip overriding a value):

1. [Color3](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Color3): Overrides the new color of the particle if defined.
2. `number?`: Overrides the new reflectance of the particle if defined.
3. `number?`: Overrides the new transparency of the particle if defined.

This can be utilized to create custom behavior for particles; See [Custom Update Logic](../../guides/update_functions) for a tutorial with examples.

### Reflectance

```luau
Emitter.Reflectance: number | NumberSequence?
```

Sets the [Reflectance](https://create.roblox.com/docs/en-us/reference/engine/classes/BasePart) of emitted particles' [BaseParts](https://create.roblox.com/docs/en-us/reference/engine/classes/BasePart), with `0` being no reflectance and `1` fully reflecting the skybox.

Can either be set to a `number` (to maintain a constant value), a [NumberSequence](https://create.roblox.com/docs/en-us/reference/engine/datatypes/NumberSequence) (to linearly interpolate over the sequence throughout the particle's lifespan) Or `nil` (to not modify it at all, retaining the [Template](#template)'s part reflectances).

### RotDrag

```luau
Emitter.RotDrag: number
```

Functions similarly to [Drag](#drag), determining the rate at which particles will lose their rotation speed. Defaults to `0`.

### Size

```luau
Emitter.Size: Vector3 | number | NumberSequence | {number | NumberSequence}?
```

Determines the size of emitted particles, in studs, over their individual lifetimes. Functions differently based on the type of [Particle.Instance](../particle#instance):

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
local emitter = Prisma.newEmitter({
    EmitterCFrame = CFrame.new(0, 10, 0)
})

-- Applies as Vector3.new(1, 1, 1) for BaseParts, :ScaleTo(1) for Models
emitter.Size = 1

-- Applies as Vector3.new(1, 5, 1) for BaseParts, :ScaleTo(5) for models
emitter.Size = Vector3.new(1, 5, 1)

-- BaseParts interpolate from Vector3.new(1, 1, 1) to Vector3.new(2, 2, 2) over their lifespan while Y remains at 1
-- Models scale from 1 to 2 over their lifespan
emitter.Size = NumberSequence.new(1, 2)

-- BaseParts interpolate the X and Z axes from 1 to 5 over their lifespan
-- Models scale from 1 to 5 over their lifespan
emitter.Size = {NumberSequence.new(1, 5), 1, NumberSequence.new(1, 5)}

-- Makes no modifications from the Template instance's size
emitter.Size = nil
```

### Transparency

```luau
Emitter.Transparency: number | NumberSequence?
```

Sets the [Transparency](https://create.roblox.com/docs/en-us/reference/engine/classes/BasePart) of emitted particles' [BaseParts](https://create.roblox.com/docs/en-us/reference/engine/classes/BasePart), with `0` being fully visible and `1` being completely invisible.

Can either be set to a `number` (to maintain a constant value), a [NumberSequence](https://create.roblox.com/docs/en-us/reference/engine/datatypes/NumberSequence) (to linearly interpolate over the sequence throughout the particle's lifespan) Or `nil` (to not modify it at all, retaining the [Template](#template)'s part transparencies).

### WindAffectsDrag

```luau
Emitter.WindAffectsDrag: boolean
```

Determines whether [Drag](#drag) should follow the [Workspace.GlobalWind](https://create.roblox.com/docs/en-us/reference/engine/classes/Workspace#GlobalWind) vector. Drag must be non-zero for this to have an effect. Defaults to `false`.

## Performance Properties

___

Properties which are mostly relevant for optimization.

### AdaptiveEmissionEnabled

```luau
Emitter.AdaptiveEmissionEnabled: boolean
```

If [MaxEmissionDistance](#maxemissiondistance) is defined, this controls how the emission rate of new particles is affected. If `true`, the rate will gradually decrease as distance from the camera increases, stopping entirely once the max distance is reached. Otherwise, the emitter will immediately stop at the maximum distance. Defaults to `false`,

### AdaptiveFramerateEnabled

```luau
Emitter.AdaptiveFramerateEnabled: boolean
```

Controls how particle updates are affected by distance from the camera. If `true`, a particle's update frequency will decrease as its distance from the camera increases and/or [Particle.Size](../particle#size) decreases, improving performance. Defaults to `true`.

### CacheEnabled

```luau
Emitter.CacheEnabled: boolean
```

Controls whether instance caching (or "object pooling") is enabled for emitted particles. Defaults to `true`.

This significantly improves performance by reusing particle instances when possible instead of creating new ones. Particles with the same [Template](#template) will share a cache, even if they are from different emitters.

:::note
Unconventional property changes, typically from custom logic in [OnUpdate](#onupdate) or [OnVisualUpdate](#onvisualupdate), can 'bleed' over to new particles if this property is enabled. To prevent this, revert these changes when the particle is destroyed.
:::

### EmissionCullingEnabled

```luau
Emitter.EmissionCullingEnabled: boolean
```

Determines whether the emission of new particles should be culled for performance. If `true`, particles will only be created if the emitter is within view of the camera. Defaults to `false`.

### Framerate

```luau
Emitter.Framerate: number
```

Controls the *maximum* update rate of the particle. This can be lowered to improve performance, or to create stylized effects. Defaults to `240`.

Particles will never be updated more than once per frame, even if this value exceeds the device's framerate.

### MaxEmissionDistance

```luau
Emitter.MaxEmissionDistance: number?
```

Defines the distance from the camera, in studs, at which the emitter stops creating particles. If `nil`, particles will always emit. Defaults to `2048`.

### ParticleCullingEnabled

```luau
Emitter.ParticleCullingEnabled: boolean
```

Determines whether particle updates should be culled for performance. If `true`, particle instances will only be updated if they are roughly within view of the camera. Defaults to `true`.

Although this propertly significantly improves performance, it can cause visual artifacts when used with particles that contain Trails or other effects and may need to be disabled in such cases.

## Events

___

### ParticleAdded

```luau
Emitter.ParticleAdded: Signal<Particle>
```

Fired after a new particle is created by the emitter.

| Parameter | Type | Description |
|---|---|---|
| particle | [Particle](../particle) | The created particle. |

```luau title="Example"
local emitter = Prisma.newEmitter({EmitterCFrame = CFrame.new(0, 10, 0)})

emitter.ParticleAdded:Connect(function(particle)
    print(`Particle added: {particle}`)
)
```

### ParticleRemoved

```luau
Emitter.ParticleRemoved: Signal<Particle>
```

Fired after a particle originating from this emitter is destroyed.

| Parameter | Type | Description |
|---|---|---|
| particle | [Particle](../particle) | The destroyed particle. |

```luau title="Example"
local emitter = Prisma.newEmitter({EmitterCFrame = CFrame.new(0, 10, 0)})

emitter.ParticleRemoved:Connect(function(particle)
    print(`Particle removed: {particle}`)
)
```
