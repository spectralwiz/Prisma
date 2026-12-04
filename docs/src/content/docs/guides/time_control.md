---
title: Time Control
description: Time manipulation guide
---

Prisma includes methods and properties which can be used to manipulate the simulation speed of particles on a global, per-emitter, or per-particle basis. These can be used to speed up, slow down, or even reverse the flow of particles, as well as immediately jump forwards or backwards in time.

:::note
Particles are not guaranteed to retrace their exact path when moving in reverse. Setting TimeScale to or calling :Update with a negative value will result in visual errors when combined with certain features such as collisions and forces.
:::

## Emitters & Particles

### Time Scaling

[Emitters](../../api/emitter) and [Particles](../../api/particle) include the [TimeScale](../../api/emitter#timescale) property, It is the simplest way to adjust the simulation speed of particles, and can be modified by simply setting it to any number:

```luau
local emitter = Prisma.CreateEmitter({
    EmitterCFrame = CFrame.new(0, 10, 0),
    EmitterSize = Vector3.new(8, 8, 8),
    TimeScale = 1
})

-- Halves the speed of the emitter and its particles
emitter.TimeScale = 0.5
```

### Time Stepping

To instantly jump forwards or backwards a specific amount of time, call [Emitter:Update](../../api/emitter#update) or [Particle:Update](../../api/particle#update) with a given time in seconds. Note that stepping an emitter does not affect its existing particles, so you will also need to update those separately:

```luau
-- Update existing particles first
for _, particle in emitter:GetParticles() do
    particle:Update(2)
end

-- Jump forward 2 seconds
emitter:Update(2)

```

## Global control

### Time Scaling

To adjust the global time scale, you will need to write your own function to step the simulation. First, call [Prisma:SetAutoUpdateEnabled(false)](../../api/Prisma#setautoupdateenabled):

```luau
Prisma:SetAutoUpdateEnabled(false)
```

Then, in a loop that runs on PostSimulation, call [Prisma:Update](../../api/Prisma#update):

```luau
const RunService = game:GetService("RunService")

RunService.PostSimulation:Connect(function(deltaTime)
    Prisma:Update(deltaTime)
end)
```

This custom function can then be modified according to your own game logic.

### Time Stepping

To step all emitters and particles globally, just call [Prisma:Update](../../api/Prisma#update):

```luau
-- Jump forward 1 second
Prisma:Update(1)
```

## Try it

The [Demo Place](../../reference/demo) includes an interface (shown below) which can be used to test global time scaling and stepping. Download the file and try it out.

![Demo place UI](../../../assets/demo_ui.png)
