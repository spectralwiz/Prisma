---
title: Viewport Frames
description: ViewportFrame usage guide
---

![ViewportFrame Demonstration](../../../assets/viewportframe.gif)

___

Prisma allows for [Particles](../../api/particle) to be rendered in [ViewportFrames](https://create.roblox.com/docs/en-us/reference/engine/classes/ViewportFrame). For [Emitters](../../api/emitter) created via tagged instances, this can be achieved by simply parenting the instance's adornee to the ViewportFrame:

![ViewportFrame Hierarchy](../../../assets/viewportframe_hierarchy.png)

For scripted emitters, define [Emitter.Directory](../../api/emitter#directory) on creation or use [Emitter:SetDirectory](../../api/emitter#setdirectory) to configure particles to be parented within the ViewportFrame:

```luau
local billboardGui = script.Parent
local viewportFrame = billboardGui.ViewportFrame

-- Set on creation
local emitter = Prisma.CreateEmitter({
    EmitterCFrame = CFrame.new(),
    Directory = viewportFrame
})

-- Set later
emitter:SetDirectory(viewportFrame)
```

A script can then be used to adjust the camera of the ViewportFrame as desired: 

```luau
local billboardGui = script.Parent
local viewportFrame = billboardGui.ViewportFrame

local cam = Instance.new("Camera")
cam.CFrame = CFrame.lookAt(emitterPart.Position + Vector3.new(12, 12, 12), emitterPart.Position)

viewport.CurrentCamera = cam

```

For further examples, The [Demo Place](../../reference/demo) also includes a full demonstration of a ViewportFrame containing a particle emitter.
