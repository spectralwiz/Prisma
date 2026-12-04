---
title: Force
description: Force API Documentation
---

When added to [Particles](../particle) or [Emitters](../emitter), forces cause particles to accelerate towards or away from a target location.

See [Using Forces](../../guides/using_forces) for a tutorial with examples as to how these can be utilized.

## Functions

___

### ApplyAt

```luau
Force:ApplyAt(position: Vector3, velocity: Vector3, acceleration: Vector3, deltaTime: number): (Vector3, Vector3)
```

Given a starting position and delta time, transforms the initial velocity and acceleration based on the force configuration, returning new values for both.

Particle updates handle force application automatically, so in most cases there is no need to call this method manually.

| Parameter | Type | Description |
|---|---|---|
| position | [Vector3](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Vector3) | The position to apply the force from. |
| velocity | [Vector3](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Vector3) | The initial velocity. |
| acceleration | [Vector3](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Vector3) | The initial acceleration. |
| deltaTime | number | The amount of time to simulate.

| Returns | Description |
|---|---|
| [Vector3](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Vector3)  | The new value for velocity with the force applied. |
| [Vector3](https://create.roblox.com/docs/en-us/reference/engine/datatypes/Vector3)  | The new value for acceleration with the force applied. |

## Properties

___

### EasingDirection

```luau
Force.EasingDirection: Enum.EasingDirection
```

The direction in which [EasingStyle](#easingstyle) is applied. Defaults to [Enum.EasingDirection.Out](https://create.roblox.com/docs/en-us/reference/engine/enums/EasingDirection).

### EasingStyle

```luau
Force.EasingStyle: Enum.EasingStyle | NumberSequence | ((alpha: number) -> number)?
```

Controls how strongly the force is applied based on the force's [Radius](#radius) and the particle's distance from the [Origin](#origin). Can be one of multiple types:
- [Enum.EasingStyle](https://create.roblox.com/docs/en-us/reference/engine/enums/EasingStyle): Uses an EasingStyle as the curve.
- [NumberSequence](https://create.roblox.com/docs/en-us/reference/engine/datatypes/NumberSequence): Constructs a curve based on the sequence's points.
- `function`: Accepts an `alpha` parameter (this being distance from the origin represented as a value 0-1, where 0 is at the origin and 1 is the maximum radius away when [EasingDirection](#easingdirection) is Out) and returns a new multiplier. This can be used to programmatically create easing styles.
- `nil`: Always applies at full strength.

### Origin

```luau
Force.Origin: BasePart | Vector3
```

The target position that the force accelerates towards. If set to a [BasePart](https://create.roblox.com/docs/en-us/reference/engine/classes/BasePart), will track the part as it moves.

### Radius

```luau
Force.Radius: number
```

The maximum range of the force. The behavior of a particle exceeding this distance from the [Origin](#origin) is determined by [RadiusLimitEnabled](#RadiusLimitEnabled). Defaults to [math.huge](https://create.roblox.com/docs/en-us/reference/engine/libraries/math#huge).

### RadiusLimitEnabled

```luau
Force.RadiusLimitEnabled: boolean
```

Determines how the force is applied when a particle is outside of the defined [Radius](#radius):

- If `true`, the force will have no effect when out of range.
- If `false`, the force will apply as if the particle is at the maximum distance from the [Origin](#origin) when out of range.

Defaults to `false`.

### Strength

```luau
Force.Strength: number
```

Multiplies how quickly the force accelerates the particle. Negative values will cause it to accelerate in the opposite direction. Defaults to `1`.

### Type

```luau
Force.Type: "Linear" | "Angular"
```

Determines how the force is applied. If set to `"Linear"`, the particle will accelerate towards the goal position. If set to `"Angular"`, the particle will rotate towards the direction of the goal. Defaults to `"Linear"`.
