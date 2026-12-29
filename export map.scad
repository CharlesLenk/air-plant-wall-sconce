include <openscad-utilities/common.scad>
use <wall sconces.scad>

name = "";
width = default_width();

if (name == "pyramid_sconce")
    pyramid_sconce(width);
else if (name == "circle_sconce")
    circle_sconce(width);
