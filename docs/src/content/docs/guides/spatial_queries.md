---
title: Spatial Queries
description: Spatial querying guide
---

![Spatial Query Demonstration](../../../assets/spatialqueries.gif)

___

Prisma includes a handful of methods which can be used to query for particles within a specified bounds:

- [Prisma:ForEachParticleInBounds()](../../api/prisma#foreachparticleinbounds)
- [Prisma:ForEachParticleInRadius()](../../api/prisma#foreachparticleinbounds)
- [Emitter:ForEachParticleInBounds()](../../api/emitter#foreachparticleinbounds)
- [Emitter:ForEachParticleInRadius()](../../api/emitter#foreachparticleinbounds)

Each of these functions accepts parameters for the bounds to query, as well as a callback function to run on every particle within that area. The [Prisma](../../api/prisma) variants of these functions will return *every* particle, while the [Emitter](../../api/emitter) variants will only return particles originating from that emitter.

## Examples

These spatial query methods can be used in a variety of ways, such as destroying, freezing, or displacing any particles within a region as part of a visual effect. The following example demonstrates a shockwave effect, which pushes every particle in a radius away from its center:

```luau title="SpatialQueryEmitter"
const Prisma = require("@game/ReplicatedStorage/Prisma")

-- Fetch the emitter object from a tagged instance (See demo file for instance details)
local instance = model.EmitterPart.PrismaEmitter
local fogEmitter = Prisma:GetEmitterFromInstance(instance)

fogEmitter:ForEachParticleInRadius(instance.Position, 16, function(particle)
    local diff = particle.Position * XZ - instance.Position * XZ
    local magnitude = diff.Magnitude
    
    if magnitude > 16 then return end
    
    particle.Velocity += diff.Unit * (16 - magnitude) * 2.5
end)

```

See the [Demo Place](../../reference/demo) for an example of spatial queries in action, along with other effects.
