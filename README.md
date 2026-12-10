<div align="center">

# Prisma

**A general-purpose 3D particle emitter library**

**[Creator Store](https://create.roblox.com/store/asset/119286992194871/Prisma) | [Plugin](https://create.roblox.com/store/asset/96570369716209/Prisma) | [Devforum](https://devforum.roblox.com/t/prisma-3d-particle-emitters/5022516) | [Documentation](https://spectralwiz.github.io/Prisma/)**

</div>

## Features

- **Particle Types**: Particles can be BaseParts (including meshes), Models, or Attachments (for UI-based particles).

- **Instance-based Emitters**: Create particle emitters without scripting via CollectionService tags and instance attributes.

- **ParticleEmitter Parity**: Prisma reimplements all of the relevant properties of 2D ParticleEmitters in a way that is both familiar and includes extra functionality.

- **New Properties**: Additional customization options such as look direction, gravity influence, and rotational drag. Particles can also be configured to render in ViewportFrames.

- **Collisions**: Particles can collide with world geometry, with customizable physics properties and collision groups.

- **Time Control**: Speed up, slow down, and reverse particles by setting TimeScale or writing a custom global update function.

- **Forces**: Accelerate particles towards or away from a target location with configurable parameters.

- **Spatial Queries**: Retrieve particles within a specified region to displace them or apply other effects.

- **Custom Logic**: Define callbacks for OnUpdate or OnVisualUpdate to extend particles with your own custom behavior, or for Emitter.Shape to create custom emission shapes.

## Performance

Prisma is optimized to support up to thousands of particles running @ 60 FPS using various methods:

- **Bulk Movement**: Particle CFrame updates are batched via :BulkMoveTo() to minimize overhead.

- **Frustum Culling**: Skips updating particles (and optionally emitters) while they are off-screen.

- **Object Pooling**: Instances are reused instead of being destroyed when possible.

- **Adaptive Framerate**: Reduces the update rate of particles and emitters that occupy less screen space, in a manner that is usually invisible to the viewer.

- **Spatial Partitioning**: Particles are stored in an octree for efficient spatial querying and visiblity checks.

These features can also be configured on a per-emitter or per-particle basis as needed.

## Installation

The Prisma module can be downloaded from the [Releases](https://github.com/spectralwiz/Prisma/releases) page or the [Roblox Creator Store](https://create.roblox.com/store/asset/119286992194871/Prisma). Insert the downloaded model anywhere within ReplicatedStorage.

An optional plugin is available on the [Roblox Creator Store](https://create.roblox.com/store/asset/96570369716209/Prisma). This plugin makes it easier to design attribute-based emitters by including shortcuts to insert new emitters as well as the ability to preview emitters in edit mode.

### Wally

Add the following dependency to your `wally.toml` file:

```toml
[dependencies]
prisma = "spectralwiz/prisma@1.0.7"
```

## Usage

See the [documentation](https://spectralwiz.github.io/Prisma/setup/getting_started/) for an in-depth tutorial on how to use the module.
