# Build Timer for Godot 4

Drag a slider from a stone foundation to a finished cottage. Step back from 100% to 99% and the door disappears, while the building stays on the same plot.

A small GDScript example for city builders and real-time strategy games. It runs offline, has no plug-ins, and draws its own house. You can swap in a [free isometric cottage](https://naitoah.itch.io/riverside-village-construction#demo) to test the same timer with sprites.

| Included vector sketch | Optional free cottage |
| --- | --- |
| ![The built-in vector house at 71 percent with the roof on](docs/sketch.png) | ![The optional cottage scene at 100 percent with the gate installed](docs/cottage.png) |

## Run the example

1. Download the repository as a ZIP and extract it, or clone it.
2. Import `project.godot` in Godot 4 and press **F5**. Tested in Godot 4.7.2.
3. Watch the ten-second build, pause it, or drag the progress slider in either direction. The four percentage buttons jump straight to the first frame of each stage.

## How progress drives the scene

In [Main.gd](Main.gd), the slider and the timer use the same update function. Slide back and forth across 67% to see the roof come and go. The building node survives each change.

```gdscript
const STARTS := [0, 34, 67, 100]
# Count the thresholds at or below this integer percentage.
var next := STARTS.bsearch(percent, false)
if next != stage:
    stage = next
    site.set("stage", stage)
```

| Whole percent | Stage | Visible change |
| --- | --- | --- |
| 0–33 | 1 | Groundwork |
| 34–66 | 2 | Walls and frame |
| 67–99 | 3 | Roof |
| 100 | 4 | Finishing details |

The timer rounds down to whole percentages. Only a complete build reaches stage four. During playback, `set_value_no_signal()` moves the slider without firing the input handler that pauses it. The sketch in [Sketch.gd](Sketch.gd) redraws only when its stage changes.

## Try a different building

To use your own scene, set `OPTIONAL` to its resource path in [Main.gd](Main.gd). Give the root a Node2D base and an integer `stage` property from 1 to 4. Adjust scale and position in `_ready()` to fit your art. Keep the same ground anchor across all four frames.

To reproduce the second screenshot, use the **Free Cottage** download under **Download demo** on [our Riverside Village page](https://naitoah.itch.io/riverside-village-construction#demo). No purchase is needed.

1. Close the example and extract the cottage ZIP separately.
2. Copy its `Godot/Riverside` folder beside this example’s `project.godot`. Keep the name and capitalization. The file to check is `res://Riverside/Scenes2D/CourtyardCottage.tscn`.
3. Reopen the example, allow the imports to finish and press **F5**. Look for **COTTAGE SCENE**. Remove that folder to return to **VECTOR SKETCH**.

The free cottage and the optional [five-building pack](https://naitoah.itch.io/riverside-village-construction) are our own assets. The $5.99 pack adds four buildings and editable Blender files. Both asset downloads have their own license. Keep the extracted artwork out of public repositories. This repository includes only the standalone example and preview screenshots.

AI assisted with the code, writing and asset production. Both screenshots were rendered in Godot.
