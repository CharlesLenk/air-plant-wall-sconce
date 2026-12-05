# Air Plant Wall Sconce

Wall sconces for holding air plants. The sconces attach to a wall with two small nails. The design is parametric,
allowing scaling for where you want to put it and with what plant.

|||
|-|-|
|![](images/polygon_empty.webp)|![](images/polygon_with_plant.webp)|
|![](images/circle_empty.webp)|![](images/circle_with_plant.webp)|

# Printing

This model is designed to be printed on a standard consumer grade FDM printer using any standard filament such as PLA.

Both sconce models can print without support, but use snug supports on overhangs will help stabilize the bars when
printing and will result in much better print quality.

# Models in this Project

|Image|Name|File|Description|
|-|-|-|-|
|![](images/pyramid_model.png)|`pyramid_sconce`|`wall sconces.scad`|A circular wall sconce.|
|![](images/circle_model.png)|`circle_sconce`|`wall sconces.scad`|A pyramidal wall sconce.|

# Assembly

Nail the holder to the wall with a small nail (I used a 7/8" 18 gauge nail). It helps to angle the nails slightly
downward as you nail them in so they don't pull out; The guide holes in the sconce should assist with this.

# Dimensions

By default, both holders are 130mm wide (a bit over 5"). Size can be configured in the export.py script, or by setting
`width` in `wall sconces.scad`.

# Project Setup for Local Editing

Everything below this point is only relevant if you want to download this project and make edits.

## Cloning this Repository

This project uses a submodule for common SCAD code. If the submodule is not initialized, the `openscad-utilities`
directory will be empty, and the project won't render.

To get the submodule code when cloning, add the `--recurse-submodules` option to the clone command. For example:
> `git clone [Project URL] --recurse-submodules`

If you've already cloned the project, run this command in the project root to pull down the submodule:
> `git submodule update --init`

## Exporting Model Files

There are two options for exporting the models:

1. Through the provided [SCAD Export](https://github.com/CharlesLenk/scad_export) script.
2. Manually through the [OpenSCAD](https://openscad.org/) UI.

As of 2024, the OpenSCAD development preview uses a new rendering engine called Manifold. Using the development preview
with Manifold will render the models many times faster, regardless of how you export this project.

### 1. Exporting with the Script

The `export.py` script depends on SCAD Export. To set up SCAD Export and run the script, follow the
[SCAD Export quick start guide](https://github.com/CharlesLenk/scad-export/wiki/1.-Usage#quick-start).

### 2. Exporting Manually

The `export map.scad` file contains an `if/else` condition where the call to generate each model can be seen. You can
either write OpenSCAD code using these calls to build up a print plate, or the model "name" can be manually edited to
select each model, which can then be rendered and exported through the OpenSCAD UI like any other project.
