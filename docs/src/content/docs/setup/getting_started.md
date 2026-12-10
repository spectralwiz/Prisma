---
title: Getting Started
description: Guide to Prisma setup
---

## Installation

___

### Plugin

An optional plugin is available on the [Roblox Creator Store](https://create.roblox.com/store/asset/96570369716209/Prisma). This plugin makes it easier to design instance-based emitters by including shortcuts to insert new emitters as well as the ability to preview emitters in edit mode.

### Roblox Model

The Prisma module can be inserted via the plugin, downloaded from the [Github Releases](https://github.com/spectralwiz/Prisma/releases) page, or inserted from the [Roblox Creator Store](https://create.roblox.com/store/asset/119286992194871/Prisma). Place the module anywhere within ReplicatedStorage.

### Wally

If using wally, add the following dependency to your `wally.toml` file:

```toml
[dependencies]
prisma = "spectralwiz/prisma@1.0.5"
```

## Usage

___

First, require the module from a script on the client:

```luau
const Prisma = require("@game/ReplicatedStorage/Prisma")
```

This is required for Prisma to function, regardless of how you choose to create emitters.

### Emitters via Instances

___

If you are using the Prisma plugin, you can simply click the plugin icon and select "New Emitter" to create an instance-based emitter:

![Using the plugin to create a new emitter](../../../assets/plugin_insert.png)

Alternatively, run the following script in the studio command bar (changing the require path as necessary) to generate a preset instance via [Prisma.newInstance](../../api/prisma#newInstance):

```luau
require("@game/ReplicatedStorage/Prisma").newInstance().Parent = workspace
```

Once created, set the instance's parent to a BasePart, Attachment, or Bone (in workspace or a ViewportFrame) and it will automatically emit particles at runtime:

![PrismaEmitter parented to a Part](../../../assets/prismaemitter.png)

The instance comes pre-configured with attributes which can be modified to customize the emitter. It should be noted that these attributes are prioritized over the properties of your [Template](../../api/emitter#template) instance (setting particle color to white even if your template is red, for example); Simply delete an attribute to use the template's property.

![Deleting unwanted attributes](../../../assets/deleting_attributes.png)

### Template Configuration

___

![Particle types](../../../assets/particle_types.gif)

The [Template](../../api/emitter#template) property functions as a base that your particles will be cloned from. It can be set to one of three instance types:

- [BasePart](https://create.roblox.com/docs/en-us/reference/engine/classes/BasePart): Any class of part, including [MeshParts](https://create.roblox.com/docs/en-us/reference/engine/classes/MeshPart). The most straightforward particle type.
    - If the part has a [Bone](https://create.roblox.com/docs/en-us/reference/engine/classes/Bone) child, the particle will be moved via [Bone.Transform](https://create.roblox.com/docs/en-us/reference/engine/classes/Bone#Transform).
        - This is faster than setting the part's CFrame, but requires the instance to be a MeshPart weighted to the bone. Do note that resizing the particle can trigger expensive FastCluster updates.
- [Model](https://create.roblox.com/docs/en-us/reference/engine/classes/Model): A model containing multiple parts. Visual properties such as [Color](../../api/emitter#color) will affect all BaseParts within the model.
    - The model **must** have a defined PrimaryPart or Prisma will throw an error!
    - Additionally, all parts must be connected (ideally to the PrimaryPart) via weld constraints or Motor6Ds for the particle to move properly.
    - If the PrimaryPart has a [Bone](https://create.roblox.com/docs/en-us/reference/engine/classes/Bone) child, the particle will be moved via [Bone.Transform](https://create.roblox.com/docs/en-us/reference/engine/classes/Bone#Transform).
- [Attachment](https://create.roblox.com/docs/en-us/reference/engine/classes/BasePart): An invisible point which GUIs or effects such as [Trails](https://create.roblox.com/docs/en-us/reference/engine/classes/Trail) can be parented to.
    - Visual properties such as [Color](../../api/emitter#color) have no effect by default and must be manually implemented using [OnVisualUpdate](../../api/emitter#onvisualupdate) with custom logic.

### Emitters via Scripts

___

Some customization options are only available via scripting. To create an emitter from a script, use the [Prisma.newEmitter](../../api/prisma#newEmitter) constructor:

```luau
local emitter = Prisma.newEmitter({
    Adornee = workspace.Part,
    Lifetime = 1,
    Speed = NumberRange.new(10, 20)
})
```

You can also create emitters which are not attached to an instance by specifying [Emitter.EmitterCFrame](../../api/emitter#emittercframe) instead of an adornee:

```luau
local emitter = Prisma.newEmitter({
    EmitterCFrame = CFrame.new(0, 10, 0),
    EmitterSize = Vector3.new(10, 10, 10)
})
```

Emitters created via scripts will persist forever unless cleaned up manually. Make sure to call [Emitter:Destroy](../../api/emitter#destroy) once they are no longer needed:
```luau
emitter:Destroy()
```

### Particles via .Emit

___

If an emitter is unnecessary, particles can instead be directly created via [Prisma.Emit](../../api/prisma#emit), which accepts a variety of formats:

```luau
-- Using Emitter.Adornee:
local emitter = Prisma.Emit({
    Adornee = workspace.Part,
    Color = Color3.fromRGB(100, 255, 100),
    Amount = 10
})

-- Using Emitter.EmitterCFrame:
local emitter = Prisma.Emit({
    EmitterCFrame = CFrame.new(0, 10, 0),
    EmitterSize = Vector3.new(10, 10, 10),
    Color = Color3.fromRGB(100, 255, 100),
    Amount = 10
})

-- Using cframe and size arguments
local emitter = Prisma.Emit({
    Color = Color3.fromRGB(100, 255, 100),
    Amount = 10
}, CFrame.new(0, 10, 0), Vector3.new(10, 10, 10))

```

This serves as an alternative for cases where one would typically create and immediately destroy an emitter, such as one-time visual effects.
