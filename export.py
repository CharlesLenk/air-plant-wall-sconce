from scad_export import Folder, Model, export

files=Folder(
    name='scad_export/air_plant_wall_sconces',
    contents=[
        Model(name='pyramid_sconce', width=130),
        Model(name='circle_sconce', width=130)
    ]
)

export(files)
