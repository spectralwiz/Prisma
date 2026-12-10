---
title: Types
description: Types API Documentation
---

## EmitterConfig

```luau
type EmitterConfig = {
    Adornee: BasePart | Attachment | Bone?,
    EmitterCFrame: CFrame?,
    EmitterSize: Vector3?,
    EmissionDirection: Enum.NormalId?,
    
    Shape: Enum.ParticleEmitterShape | (
        size: Vector3,
        style: Enum.ParticleEmitterShapeStyle,
        partial: number
    ) -> CFrame,

    ShapeStyle: Enum.ParticleEmitterShapeStyle?,
    ShapeInOut: Enum.ParticleEmitterShapeInOut?,
    ShapePartial: number?,
    
    Enabled: boolean?,
    Rate: number | NumberRange?,
    Amount: number | NumberRange?,
    TimeScale: number?,
    
    EmissionCullingEnabled: boolean?,
    AdaptiveEmissionEnabled: boolean?,
    MaxEmissionDistance: number?,

    Color: Color3 | ColorSequence?,
    Scale: number | NumberSequence?,
    Size: Vector3 | {number | NumberSequence}?,
    Reflectance: number | NumberSequence?,
    Transparency: number | NumberSequence?,

    Directory: Instance?,
    Template: BasePart | Model | Attachment?,
    Lifetime: number?,
    
    Speed: number | NumberRange?,
    Rotation: Vector3 | {NumberRange}?,
    RotSpeed: Vector3?,
    SpreadAngle: Vector2?,
    
    Acceleration: Vector3?,
    FaceVelocity: boolean?,
    LookAt: BasePart | Attachment | Camera | CFrame | Vector3?,
    LookAngle: CFrame?,
    LookStrength: number?,
    
    Drag: number?,
    RotDrag: number?,
    LockedToPart: boolean?,
    IgnoreAdorneeRotation: boolean?,
    VelocityInheritance: number?,
    WindAffectsDrag: boolean?,
    GravityInfluence: number?,
    
    CollisionsEnabled: boolean?,
    CollisionParams: RaycastParams?,
    Elasticity: number?,
    Friction: number?,
    
    OnUpdate: ((
        particle: Particle,
        cframe: CFrame,
        velocity: Vector3,
        size: Vector3 | number?
        ) -> (CFrame?, Vector3?, Vector3 | number?)
    )?,
    
    OnVisualUpdate: ((
        particle: Particle,
        color: Color3?,
        reflectance: number?,
        transparency: number?
        ) -> (Color3?, number?, number?)
    )?,

    ParticleCullingEnabled: boolean?,
    AdaptiveFramerateEnabled: boolean?,
    Framerate: number?,
    CacheEnabled: boolean?,
    OctreeExcluded: boolean?
}
```

Configuration parameters for new [Emitters](./emitter). Either `Adornee` or `EmitterCFrame` must be defined when creating an emitter; All other properties are optional and will use default values (or read from the given `Template` instance) if undefined.

___

## ForceConfig

```luau
type ForceConfig = {
    Type: "Linear" | "Angular"?,
    Origin: BasePart | Vector3,
    Strength: number | NumberSequence?,
    Radius: number?,
    RadiusLimitEnabled: boolean?,
    EasingStyle: Enum.EasingStyle | NumberSequence | ((alpha: number) -> number)?,
    EasingDirection: Enum.EasingDirection?
}
```

Configuration parameters for new [Forces](./force).