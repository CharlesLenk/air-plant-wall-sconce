include <openscad-utilities/common.scad>
use <hanging holder hooks.scad>
use <hanging holders.scad>
use <tripod stand.scad>
use <wall sconces.scad>

name = "";
height = 0;
width = 0;

if (name == "polygon_sconce")
    polygon_sconce(width);
else if (name == "circle_sconce")
    circle_sconce(width);
