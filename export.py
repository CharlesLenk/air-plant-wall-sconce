from scad_export.export import export
from scad_export.exportable import Folder, Model

files=Folder(
    name='scad_export/air_plant_wall_sconces',
    contents=[
        Model(name='polygon_sconce', width=130),
        Model(name='circle_sconce', width=130)
    ]
)

export(files)
