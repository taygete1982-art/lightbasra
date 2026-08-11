extends Node

var save_path = "user://save.json"

func save_data(data: Dictionary):
    var file = FileAccess.open(save_path, FileAccess.WRITE)
    if file:
        var json = JSON.stringify(data)
        file.store_string(json)
        file.close()

func load_data() -> Dictionary:
    if not FileAccess.file_exists(save_path):
        return {}
    var file = FileAccess.open(save_path, FileAccess.READ)
    if file:
        var json = file.get_as_text()
        file.close()
        var result = JSON.parse_string(json)
        if result is Dictionary:
            return result
    return {}