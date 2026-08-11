extends Node

var event_timer: Timer
var event_data = [
    {
        "text": "Ты встречаешь в пустыне умирающего путника. Он просит воды.",
        "choices": [
            {"text": "Дай воды", "blessing": 5, "herb": {"type": 1, "count": 2}},
            {"text": "Игнорируй", "blessing": -3}
        ]
    },
    {
        "text": "На песке ты находишь древний свиток. Прочитать?",
        "choices": [
            {"text": "Прочитать", "blessing": 2, "artifact": "Свиток пророка"},
            {"text": "Сжечь", "blessing": -5}
        ]
    },
    {
        "text": "Ты видишь караван, разграбленный бандитами. Остались ящики с травами.",
        "choices": [
            {"text": "Забрать травы", "herb": {"type": 2, "count": 3}},
            {"text": "Похоронить погибших", "blessing": 4}
        ]
    }
]

func _ready():
    event_timer = Timer.new()
    add_child(event_timer)
    event_timer.wait_time = 30.0
    event_timer.timeout.connect(_trigger_event)
    event_timer.start()

func _trigger_event():
    var event = event_data[randi() % event_data.size()]
    # Показываем через сигнал глобальный UI
    Global.show_vision(event)