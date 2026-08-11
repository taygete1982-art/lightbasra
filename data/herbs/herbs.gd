extends Resource
class_name HerbData

enum HerbType {
    STAR_SAFFRON,
    EUPHRATES_ROOT,
    TEARS_OF_MYR,
    PHOENIX_POLLEN,
    MOON_MOSS
}

const HERBS := {
    HerbType.STAR_SAFFRON: {
        "name": "Звездный шафран",
        "rarity": 1,
        "description": "Цветок, растущий только в ночи, собирает свет звезд."
    },
    HerbType.EUPHRATES_ROOT: {
        "name": "Корень Евфрата",
        "rarity": 1,
        "description": "Корень древней ивы, пропитанный влагой великой реки."
    },
    HerbType.TEARS_OF_MYR: {
        "name": "Слезы мира",
        "rarity": 2,
        "description": "Смола, выступающая на коре редкого дерева в пустыне."
    },
    HerbType.PHOENIX_POLLEN: {
        "name": "Пыльца феникса",
        "rarity": 3,
        "description": "Золотая пыльца с крыльев огненной птицы, крайне редка."
    },
    HerbType.MOON_MOSS: {
        "name": "Лунный мох",
        "rarity": 2,
        "description": "Мох, растущий только в лунном свете на руинах."
    }
}

static func get_herb_name(type: int) -> String:
    return HERBS.get(type, {}).get("name", "Неизвестная трава")