---
title: Prisma
description: Prisma API Documentation
---

The Prisma module is the main controller of the particle system. It manages [Emitters](../emitter) and [Particles](../particle) whilst providing global configuration options.

## Constructors

___

### CreateEmitter

```luau
Prisma.CreateEmitter(config: EmitterConfig?): Emitter
```

Returns a new [Emitter](../emitter), which automatically emits particles over time.

| Parameter | Type | Description |
|---|---|---|
| config | [EmitterConfig](../types#EmitterConfig)? | The configuration parameters for the emitter. |

| Returns | Description |
|---|---|
| [Emitter](./emitter) | The new Emitter object. |

### CreateInstance

```luau
Prisma.CreateInstance(fullAttributes: boolean?): Folder
```

Creates a new instance with attributes and the [CollectionService](https://create.roblox.com/docs/en-us/reference/engine/classes/CollectionService) tag `"PrismaEmitter"`. Similarly to a 2D ParticleEmitter, this instance will automatically emit particles while parented to a [BasePart](https://create.roblox.com/docs/en-us/reference/engine/classes/BasePart) or [Attachment](https://create.roblox.com/docs/en-us/reference/engine/classes/Attachment) which is a descendant of [workspace](https://create.roblox.com/docs/en-us/reference/engine/globals/RobloxGlobals#workspace) or a [ViewportFrame](https://create.roblox.com/docs/en-us/reference/engine/classes/ViewportFrame).

By default, some optional performance-related attributes are omitted for simplicity; Pass `true` to include them.

:::note
The default values of attributes such as Size or Color can override the [Template](../emitter#template)'s properties in potentially undesired ways; Remove an unwanted attribute to use the template's respective property instead.
:::

| Returns | Description |
|---|---|
| [Folder](https://create.roblox.com/docs/en-us/reference/engine/classes/Folder) | The created emitter instance. |

### Emit

```luau
Prisma.Emit(config: EmitterConfig, cframe: CFrame?, size: Vector3?): {Particle}
```

Emits particles at the specified area without creating a new emitter.

This is useful in cases where one would otherwise create and immediately destroy an emitter, such as one-off visual effects.

| Parameter | Type | Description |
|---|---|---|
| config | [EmitterConfig](../types#EmitterConfig)? | The configuration parameters for emission. |
| cframe | [CFrame](https://create.roblox.com/docs/en-us/reference/engine/datatypes/CFrame)? | The location of emission. Optional if `Adornee` or `EmitterCFrame` are defined in `config`. |
| size | [Vector3](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Vector3)? | The size of the emission area. Optional, can be substituted by `EmitterSize` in `config`. |

| Returns | Description |
|---|---|
| {[Particle](../particle)} | An array containing every particle that was emitted. |

## Functions

___

### GetEmitters

```luau
Prisma:GetEmitters(): {Emitter}
```

Returns an array containing every emitter.

| Returns | Description |
|---|---|
| {[Emitter](../emitter)} | An array containing every emitter. |

### GetEmitterFromInstance

```luau
Prisma:GetEmitterFromInstance(instance: Instance): Emitter?
```

Returns the [Emitter](./emitter) associated with the given instance, if it exists. (Valid instances have the tag `"PrismaEmitter"`)

| Returns | Description |
|---|---|
| [Emitter](../emitter)? | The associated emitter. |

### IterEmitters

```luau
Prisma:IterEmitters(): () -> Emitter?
```

Returns an iterator function for all emitters. Safe to `break` out of early. Faster alternative to [GetEmitters](#getemitters) when a table isn't needed.

| Returns | Description |
|---|---|
| () -> [Emitter](../emitter)? | An iterator function for all emitters. |

### GetParticles

```luau
Prisma:GetParticles(): {Particle}
```

Returns an array containing every particle.

| Returns | Description |
|---|---|
| {[Particle](../particle)} | An array containing every particle. |

### IterParticles

```luau
Prisma:IterParticles(): () -> Particle?
```

Returns an iterator function for all particles. Safe to `break` out of early. Faster alternative to [GetParticles](#getparticles) when a table isn't needed.

| Returns | Description |
|---|---|
| () -> [Particle](../particle)? | An iterator function for all particles. |

### ForEachParticleInBounds

```luau
Prisma:ForEachParticleInBounds(cframe: CFrame, size: Vector3, callback: (Particle) -> ()): ()
```

Runs a callback function for all particles which intersect the given bounding box.

| Parameter | Type | Description |
|---|---|---|
| cframe | [CFrame](https://create.roblox.com/docs/en-us/reference/engine/datatypes/CFrame) | The center CFrame of the bounding box. |
| size | [Vector3](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Vector3) | The size of the bounding box. |
| callback | ([Particle](../particle) -> ()) | A function to be run on every particle intersecting the bounding box.

### ForEachParticleInRadius

```luau
Prisma:ForEachParticleInRadius(position: Vector3, radius: number, callback: (Particle) -> ()): ()
```

Runs a callback function for all particles which intersect the given bounding sphere.

| Parameter | Type | Description |
|---|---|---|
| position | [Vector3](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Vector3) | The center position of the bounding sphere. |
| radius | number | The radius of the bounding sphere. |
| callback | ([Particle](../particle) -> ()) | A function to be run on every particle intersecting the bounding sphere.

### SetAutoUpdateEnabled

```luau
Prisma:SetAutoUpdateEnabled(enabled: boolean): ()
```

Enables or disables the automatic simulation of emitters and particles. If disabled, [Update()](#update) will need to be called manually to advance the simulation.

| Parameter | Type | Description |
|---|---|---|
| enabled | boolean | Whether automatic updates should be enabled or disabled. |

### SetMaxParticles

```luau
Prisma:SetMaxParticles(maxParticles: number): ()
```

Sets the maximum number of particles that can exist at one time.

If this limit is reached, emitters will no longer automatically emit particles. Particles created by [Prisma.Emit()](#emit) or [Emitter:Emit()](../emitter#emit) will replace existing particles in undefined order.

| Parameter | Type | Description |
|---|---|---|
| maxParticles | number | The maximum number of particles that can exist at once. |

### Update

```luau
Prisma:Update(deltaTime: number): ()
```

Advances the simulation of all emitters and particles by the specified time, in seconds. Prisma automatically runs this method each frame unless disabled via [SetAutoUpdateEnabled(false)](#setautoupdateenabled).

| Parameter | Type | Description |
|---|---|---|
| deltaTime | number | The time to advance the simulation by, in seconds. |
