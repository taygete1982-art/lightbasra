extends Resource
class_name ArtifactData

enum ArtifactCategory {
    WEAPON,
    SPIRITUAL,
    ANCIENT
}

const ARTIFACTS := {
    "meteor_dagger": {
        "name": "Кинжал из метеорита",
        "category": ArtifactCategory.WEAPON,
        "rarity": 3,
        "description": "Клинок, выкованный из небесного камня, хранит силу звезд."
    },
    "moon_amulet": {
        "name": "Амулет Луны",
        "category": ArtifactCategory.SPIRITUAL,
        "rarity": 2,
        "description": "Старый талисман, дающий своему владельцу ясность мысли."
    },
    "prophet_scroll": {
        "name": "Свиток пророка",
        "category": ArtifactCategory.ANCIENT,
        "rarity": 4,
        "description": "Фрагмент древнего манускрипта, содержащий секреты мироздания."
    },
    "chalice_of_peace": {
        "name": "Чаша мира",
        "category": ArtifactCategory.ANCIENT,
        "rarity": 3,
        "description": "Ритуальная чаша, в которой алхимики древности смешивали эликсиры."
    }
}

static func get_artifact_names() -> Array:
    return ARTIFACTS.keys()