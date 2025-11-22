# Air Plant Wall Sconce

|||
|-|-|
|![](images/sconce.jpg)|![](images/sconce_with_plant.jpg)|

## Printing


## Dimensions

## Cloning this Repository

This project uses a submodule for some common SCAD code. If the submodule is not initialized, the `openscad-utilities` directory will be empty, and the project won't render.

To get the submodule code when cloning, add the `--recurse-submodules` option to the clone command. For example:
> `git clone https://github.com/CharlesLenk/air-plan-wall-sconce.git --recurse-submodules`

If you've already cloned the project, run this command in the project root to pull down the submodule:
> `git submodule update --init`

## Exporting

This project can be exported using [OpenSCAD](https://openscad.org/).

To export multiple sconces with different parameters, [SCAD Export](https://github.com/CharlesLenk/scad-export) can be used. For example, the `export.py` in this repository exports multiple sizes of both the polygon and circular sconces.
