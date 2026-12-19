extends Node2D

func _ready() -> void:
    var docs := OS.get_system_dir(OS.SYSTEM_DIR_DOCUMENTS)
    var mod_dir := docs.path_join("BBD/mods/PINK") # ajusta o nome da pasta
    var pck_path := mod_dir.path_join("pink.pck")

    if DirAccess.dir_exists_absolute(mod_dir) and FileAccess.file_exists(pck_path):
        if ProjectSettings.load_resource_pack(pck_path):
            var scene_path := "res://mods/PINK/pink.tscn"
            if ResourceLoader.exists(scene_path):
                var packed := load(scene_path) as PackedScene
                if packed:
                    add_child(packed.instantiate())

func pinkStopMusic() -> void:
    var music := get_node_or_null("Map3Music")
    if music and music.has_method("stop"):
        music.stop()
