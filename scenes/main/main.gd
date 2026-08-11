extends Control

@onready var stage_label = $VBoxContainer/StageLabel
@onready var nur_label = $VBoxContainer/NurLabel
@onready var blessing_label = $VBoxContainer/BlessingLabel
@onready var meditate_button = $VBoxContainer/HBoxContainer/MeditateButton
@onready var ascend_button = $VBoxContainer/HBoxContainer/AscendButton
@onready var content_container = $VBoxContainer/ContentContainer
@onready var nav_main = $VBoxContainer/NavBar/MainButton
@onready var nav_alembic = $VBoxContainer/NavBar/AlembicButton
@onready var nav_museum = $VBoxContainer/NavBar/MuseumButton
@onready var nav_caravans = $VBoxContainer/NavBar/CaravansButton

var current_scene = null

func _ready():
    if Global == null:
        print("Ошибка: Global не загружен!")
        return
    Global.nur_updated.connect(_on_nur_updated)
    Global.stage_changed.connect(_on_stage_changed)
    Global.blessing_changed.connect(_on_blessing_changed)
    Global.inventory_updated.connect(_on_inventory_updated)
    Global.caravan_status_changed.connect(_on_caravan_status_changed)
    
    _on_nur_updated(Global.nur)
    _on_stage_changed(Global.ascension_stage)
    _on_blessing_changed(Global.blessing)
    _show_main()

func _show_main():
    _switch_scene(null)
    meditate_button.visible = true
    ascend_button.visible = true

func _show_alembic():
    _switch_scene("res://scenes/ui/alembic/alembic.tscn")
    meditate_button.visible = false
    ascend_button.visible = false

func _show_museum():
    _switch_scene("res://scenes/ui/museum/museum.tscn")
    meditate_button.visible = false
    ascend_button.visible = false

func _show_caravans():
    _switch_scene("res://scenes/ui/caravans/caravans.tscn")
    meditate_button.visible = false
    ascend_button.visible = false

func _switch_scene(path):
    if current_scene:
        current_scene.queue_free()
        current_scene = null
    if path == null:
        return
    var new_scene = load(path).instantiate()
    content_container.add_child(new_scene)
    current_scene = new_scene

func _on_meditate_pressed():
    Global.add_nur(5.0)

func _on_ascend_pressed():
    Global.attempt_ascension()

func _on_nur_updated(new_nur):
    nur_label.text = "Свет: %.1f / %.1f" % [new_nur, Global.max_nur]
    ascend_button.disabled = (new_nur < Global.max_nur)

func _on_stage_changed(new_stage):
    stage_label.text = "Стадия: " + Global.stage_names[new_stage]

func _on_blessing_changed(new_blessing):
    blessing_label.text = "Благословение: %d" % new_blessing

func _on_inventory_updated():
    pass

func _on_caravan_status_changed():
    pass