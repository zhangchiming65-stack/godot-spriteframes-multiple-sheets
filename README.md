# Three Foxes · Godot 4 SpriteFrames

How do you give three characters the same run cycle without giving them the same texture? This small Godot project pairs each PNG with its own SpriteFrames resource. Press **Right** while Amber runs to switch to Glacier, then Orchid. All three use the same frame order and timing.

![Amber, Glacier and Orchid playing the eight-frame run cycle](docs/preview.gif)

**[Download the Godot project](https://github.com/zhangchiming65-stack/godot-spriteframes-multiple-sheets/releases/latest/download/Three-Foxes-Godot-4.zip)** · [See the frame map](https://packmysprites.com/godot-spriteframes-multiple-sheets?utm_source=github&utm_medium=referral&utm_campaign=cast01&utm_content=readme_guide) · [Try your own PNG in Pack My Sprites](https://packmysprites.com/?utm_source=github&utm_medium=referral&utm_campaign=cast01&utm_content=readme_converter)

## Run the example

1. Extract the ZIP. In Godot Project Manager, import `Sample/project.godot`. If you cloned this repository, import `project.godot` at its root.
2. Press **F5**. The orange fox starts on Run.
3. Use **Left / Right** to switch foxes, **Up / Down** to change the animation, and **Space** to replay Jump or Attack.

Tested with Godot 4.4.1. The sample runs offline with no plugins.

## Find a frame

Each 384 × 192 PNG is an 8 × 4 grid of 48 × 48 cells. Count rows and columns from 1. The short rows end in transparent cells, which the clips skip.

| Clip | Row | Columns | FPS | Loop |
| --- | ---: | --- | ---: | --- |
| Idle | 1 | 1–4 | 6 | Yes |
| Run | 2 | 1–8 | 12 | Yes |
| Jump | 3 | 1–6 | 10 | No |
| Attack | 4 | 1–5 | 12 | No |

![Amber sprite sheet with four animation rows](cast/Amber.png)

Look for `Rect2(96, 48, 48, 48)` in [Amber_frames.tres](cast/Amber_frames.tres). That rectangle is the third Run pose. Compare it with [Glacier_frames.tres](cast/Glacier_frames.tres). The crop stays the same while the PNG reference changes.

## Try a different character

Open [sample.gd](sample.gd) and find `refresh()`. It loads a character’s resource into the same `AnimatedSprite2D` and plays the selected clip by name.

To test your own matching artwork, work in a copy of the demo. Replace `cast/Amber.png` with a sheet that uses the same filename, grid and pose order. Let Godot reimport the texture, then press **F5**. If the poses are arranged differently, [map a new SpriteFrames file in the browser](https://packmysprites.com/?utm_source=github&utm_medium=referral&utm_campaign=cast01&utm_content=readme_remap) and keep it beside the PNG it references.

The converter processes your artwork locally and exports one character free without an account. The sample itself never makes a network request.
