extends Resource
class_name ElixirData

enum ElixirType {
    ELIXIR_CLARITY,
    ELIXIR_PATIENCE,
    ELIXIR_PROTECTION
}

const RECIPES := {
    ElixirType.ELIXIR_CLARITY: {
        "name": "Эликсир Ясности",
        "description": "Проясняет ум, повышая шанс восхождения на 10% на 1 час.",
        "ingredients": [
            HerbData.HerbType.STAR_SAFFRON,
            HerbData.HerbType.EUPHRATES_ROOT
        ],
        "craft_time": 10,
        "effect": {"type": "ascension_bonus", "value": 0.1, "duration": 3600}
    },
    ElixirType.ELIXIR_PATIENCE: {
        "name": "Эликсир Терпения",
        "description": "Ускоряет сбор Света в 2 раза на 30 минут.",
        "ingredients": [
            HerbData.HerbType.EUPHRATES_ROOT,
            HerbData.HerbType.TEARS_OF_MYR
        ],
        "craft_time": 15,
        "effect": {"type": "nur_speed", "value": 2.0, "duration": 1800}
    },
    ElixirType.ELIXIR_PROTECTION: {
        "name": "Эликсир Защиты",
        "description": "При неудачном восхождении сохраняет накопленный Свет.",
        "ingredients": [
            HerbData.HerbType.PHOENIX_POLLEN,
            HerbData.HerbType.MOON_MOSS,
            HerbData.HerbType.TEARS_OF_MYR
        ],
        "craft_time": 30,
        "effect": {"type": "protection", "value": true, "duration": 0}
    }
}

static func get_elixir_name(type: int) -> String:
    return RECIPES.get(type, {}).get("name", "Неизвестный эликсир")