extends Control

@onready var location_list = $VBoxContainer/LocationList
@onready var status_label = $VBoxContainer/StatusLabel
@onready var send_button = $VBoxContainer/SendButton
@onready var progress_bar = $VBoxContainer/ProgressBar

var selected_location: String = ""

func _ready():
    Global.caravan_status_changed.connect(_refresh_ui)
    _refresh_ui()
    send_button.pressed.connect(_on_send_pressed)
    _update_location_list()

func _update_location_list():
    location_list.clear()
    for key in Global.LOCATIONS.keys():
        var loc = Global.LOCATIONS[key]
        location_list.add_item(loc["name"])
        location_list.set_item_metadata(location_list.item_count - 1, key)

func _refresh_ui():
    if Global.caravan_active:
        status_label.text = "Караван в пути..."
        send_button.disabled = true
        update_progress()
    else:
        status_label.text = "Караван готов к отправке"
        send_button.disabled = false
        progress_bar.value = 0

func update_progress():
    if Global.caravan_active:
        var progress = Global.get_caravan_progress()
        progress_bar.value = progress * 100
        var time_left = Global.get_caravan_time_left()
        var minutes = time_left / 60.0
        var seconds = time_left % 60
        status_label.text = "Осталось: %02d:%02d" % [minutes, seconds]
        if time_left <= 0:
            Global.complete_caravan()
    else:
        progress_bar.value = 0
        status_label.text = "Караван готов к отправке"

func _on_send_pressed():
    if selected_location == "":
        print("Выбери локацию!")
        return
    var success = Global.start_caravan(selected_location)
    if success:
        _refresh_ui()
    else:
        print("Не удалось отправить караван")

func _on_LocationList_item_selected(index):
    selected_location = location_list.get_item_metadata(index)

func _process(_delta):
    if Global.caravan_active:
        update_progress()