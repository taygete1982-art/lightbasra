extends Node

var timer: Timer
var event_data = [
    {
        "text": "Ты видишь в пустыне умирающего путника. Он просит воды.",
        "choices": [
            {"text": "Дай воды", "blessing": 5, "reward": {"herb": 1, "count": 2}},
            {"text": "Игнорируй", "blessing": -3}
        ]
    },
    {
        "text": "На песке ты находишь древний свиток. Прочитать?",
        "choices": [
            {"text": "Прочитать", "blessing": 2, "reward": {"artifact": "scroll"}},
            {"text": "Сжечь", "blessing": -5}
        ]
    }
]

func _ready():
    timer = Timer.new()
    add_child(timer)
    timer.wait_time = 30
    timer.timeout.connect(_trigger_event)
    timer.start()

func _trigger_event():
    var event = event_data[randi() % event_data.size()]
    # Здесь вызови UI для показа события
    print("Событие: ", event["text"])