extends Control

@onready var grid = $VBoxContainer/ArtifactsGrid

func _ready():
    Global.inventory_updated.connect(_refresh)
    _refresh()

func _refresh():
    for child in grid.get_children():
        child.queue_free()
    var list = Global.get_all_artifacts()
    if list.is_empty():
        var label = Label.new()
        label.text = "Коллекция пуста..."
        grid.add_child(label)
    else:
        for artifact_id in list:
            var btn = Button.new()
            btn.text = artifact_id
            grid.add_child(btn)