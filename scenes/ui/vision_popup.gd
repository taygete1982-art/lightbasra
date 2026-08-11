extends Control

@onready var text_label = $Panel/VBoxContainer/TextLabel
@onready var choice1 = $Panel/VBoxContainer/ChoiceButtons/Choice1
@onready var choice2 = $Panel/VBoxContainer/ChoiceButtons/Choice2

var current_event: Dictionary

func _ready():
    visible = false
    choice1.pressed.connect(_on_choice1)
    choice2.pressed.connect(_on_choice2)

func show_event(event: Dictionary):
    current_event = event
    text_label.text = event["text"]
    var choices = event["choices"]
    if choices.size() >= 1:
        choice1.text = choices[0]["text"]
        choice1.visible = true
    if choices.size() >= 2:
        choice2.text = choices[1]["text"]
        choice2.visible = true
    visible = true

func _on_choice1():
    _apply_choice(0)

func _on_choice2():
    _apply_choice(1)

func _apply_choice(index: int):
    var choice = current_event["choices"][index]
    if choice.has("blessing"):
        Global.change_blessing(choice["blessing"])
    if choice.has("herb"):
        Global.add_herb(choice["herb"]["type"], choice["herb"]["count"])
    if choice.has("artifact"):
        Global.add_artifact(choice["artifact"])
    visible = false