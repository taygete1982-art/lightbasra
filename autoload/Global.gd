extends Node

enum HerbType { STAR_SAFFRON, EUPHRATES_ROOT, DESERT_THYME, TEARS_OF_MYR, MANDRAKE, PHOENIX_POLLEN, MOON_MOSS, DRAGON_BLOOD, ETERNAL_FLOWER, IFRIT_TEARS }

const HERBS = {
    STAR_SAFFRON: {"name":"Р—РІРµР·РґРЅС‹Р№ С€Р°С„СЂР°РЅ","rarity":1},
    EUPHRATES_ROOT: {"name":"РљРѕСЂРµРЅСЊ Р•РІС„СЂР°С‚Р°","rarity":1},
    DESERT_THYME: {"name":"РџСѓСЃС‚С‹РЅРЅС‹Р№ С‚РёРјСЊСЏРЅ","rarity":1},
    TEARS_OF_MYR: {"name":"РЎР»РµР·С‹ РјРёСЂР°","rarity":2},
    MANDRAKE: {"name":"РњР°РЅРґСЂР°РіРѕСЂР° РїСѓСЃС‚С‹РЅРё","rarity":2},
    PHOENIX_POLLEN: {"name":"РџС‹Р»СЊС†Р° С„РµРЅРёРєСЃР°","rarity":3},
    MOON_MOSS: {"name":"Р›СѓРЅРЅС‹Р№ РјРѕС…","rarity":2},
    DRAGON_BLOOD: {"name":"РљСЂРѕРІСЊ РґСЂР°РєРѕРЅР°","rarity":3},
    ETERNAL_FLOWER: {"name":"Р¦РІРµС‚РѕРє РІРµС‡РЅРѕСЃС‚Рё","rarity":4},
    IFRIT_TEARS: {"name":"РЎР»РµР·С‹ РС„СЂРёС‚Р°","rarity":4}
}

enum ElixirType { ELIXIR_LIFE, ELIXIR_PROTECTION, ELIXIR_STRENGTH, ELIXIR_CLARITY, ELIXIR_VISIONS, ELIXIR_PATIENCE, ELIXIR_TRANSFORMATION, ELIXIR_RESURRECTION }

const RECIPES = {
    ELIXIR_LIFE: {"name":"Р­Р»РёРєСЃРёСЂ Р–РёР·РЅРё","ingredients":[EUPHRATES_ROOT,TEARS_OF_MYR]},
    ELIXIR_PROTECTION: {"name":"Р­Р»РёРєСЃРёСЂ Р—Р°С‰РёС‚С‹","ingredients":[DRAGON_BLOOD,DESERT_THYME]},
    ELIXIR_STRENGTH: {"name":"Р­Р»РёРєСЃРёСЂ РЎРёР»С‹","ingredients":[PHOENIX_POLLEN,EUPHRATES_ROOT]},
    ELIXIR_CLARITY: {"name":"Р­Р»РёРєСЃРёСЂ РЇСЃРЅРѕСЃС‚Рё","ingredients":[STAR_SAFFRON,DESERT_THYME]},
    ELIXIR_VISIONS: {"name":"Р­Р»РёРєСЃРёСЂ Р’РёРґРµРЅРёР№","ingredients":[MANDRAKE,MOON_MOSS]},
    ELIXIR_PATIENCE: {"name":"Р­Р»РёРєСЃРёСЂ РўРµСЂРїРµРЅРёСЏ","ingredients":[TEARS_OF_MYR,EUPHRATES_ROOT]},
    ELIXIR_TRANSFORMATION: {"name":"Р­Р»РёРєСЃРёСЂ РџСЂРµРІСЂР°С‰РµРЅРёСЏ","ingredients":[IFRIT_TEARS,DRAGON_BLOOD]},
    ELIXIR_RESURRECTION: {"name":"Р­Р»РёРєСЃРёСЂ Р’РѕСЃРєСЂРµС€РµРЅРёСЏ","ingredients":[ETERNAL_FLOWER,IFRIT_TEARS]}
}

var nur: float = 0.0
var max_nur: float = 100.0
var ascension_stage: int = 0
var stage_names: Array[String] = ["РСЃРєР°С‚РµР»СЊ","РџСѓС‚РЅРёРє","РњСѓРґСЂРµС†","РҐСЂР°РЅРёС‚РµР»СЊ","РџРѕРІРµР»РёС‚РµР»СЊ РџРµСЃРєРѕРІ","Р”Р¶РёРЅРЅ"]
var blessing: int = 0
var herbs: Dictionary = {}
var elixirs: Dictionary = {}
var artifacts: Array[String] = []
var caravan_active: bool = false
var caravan_rewards: Array = []
var caravan_duration: int = 0
var caravan_start_time: int = 0
var caravan_location: String = ""

signal nur_updated(new_nur: float)
signal stage_changed(new_stage: int)
signal blessing_changed(new_blessing: int)
signal inventory_updated()
signal caravan_status_changed()\nsignal vision_triggered(event: Dictionary)

func _ready():
    print("РЎРІРµС‚ Р‘Р°СЃСЂС‹ Р·Р°Р¶Р¶С‘РЅ...")
    add_herb(STAR_SAFFRON, 3)
    add_herb(EUPHRATES_ROOT, 3)
    add_herb(DESERT_THYME, 2)
    add_herb(TEARS_OF_MYR, 1)
    add_herb(MANDRAKE, 1)
    add_herb(MOON_MOSS, 1)
    add_artifact("РљРёРЅР¶Р°Р» РёР· РјРµС‚РµРѕСЂРёС‚Р°")
    _process_offline_progress()
    inventory_updated.emit()

func _process_offline_progress():
    var data = SaveManager.load_data()
    if data.is_empty():
        return
    var last = data.get("last_save_timestamp", 0)
    var now = Time.get_unix_time_from_system()
    var delta = now - last
    if delta <= 0:
        return
    var rate = 0.2
    var gained = rate * delta
    add_nur(gained)
    if caravan_active:
        var elapsed = now - caravan_start_time
        if elapsed >= caravan_duration:
            complete_caravan()

func add_herb(type: int, count: int = 1):
    if herbs.has(type): herbs[type] += count
    else: herbs[type] = count
    inventory_updated.emit()

func remove_herb(type: int, count: int = 1) -> bool:
    if not herbs.has(type) or herbs[type] < count: return false
    herbs[type] -= count
    if herbs[type] <= 0: herbs.erase(type)
    inventory_updated.emit()
    return true

func get_herb_count(type: int) -> int:
    return herbs.get(type, 0)

func get_all_herbs():
    return herbs.duplicate()

func get_herb_name(type: int) -> String:
    return HERBS.get(type, {}).get("name", "РќРµРёР·РІРµСЃС‚РЅР°СЏ С‚СЂР°РІР°")

func craft_elixir(type: int) -> bool:
    if not RECIPES.has(type): return false
    var ingredients = RECIPES[type]["ingredients"]
    for herb in ingredients:
        if get_herb_count(herb) < 1: return false
    for herb in ingredients:
        remove_herb(herb, 1)
    if elixirs.has(type): elixirs[type] += 1
    else: elixirs[type] = 1
    print("РЎРІР°СЂРµРЅ СЌР»РёРєСЃРёСЂ: ", RECIPES[type]["name"])
    inventory_updated.emit()
    return true

func add_nur(amount: float):
    nur += amount
    if nur > max_nur: nur = max_nur
    nur_updated.emit(nur)

func attempt_ascension() -> bool:
    if nur < max_nur: return false
    var chance: float = 0.6 + (blessing / 100.0)
    var success = randf() < chance
    if success:
        if ascension_stage < stage_names.size() - 1:
            ascension_stage += 1
            nur = 0.0
            stage_changed.emit(ascension_stage)
            print("Р’РѕСЃС…РѕР¶РґРµРЅРёРµ СѓСЃРїРµС€РЅРѕ! РЎС‚Р°РґРёСЏ: ", stage_names[ascension_stage])
    else:
        nur *= 0.7
        nur_updated.emit(nur)
        print("Р’РѕСЃС…РѕР¶РґРµРЅРёРµ РїСЂРѕРІР°Р»РµРЅРѕ.")
    return success

func change_blessing(delta: int):
    blessing += delta
    blessing = clamp(blessing, -100, 100)
    blessing_changed.emit(blessing)

func add_artifact(id: String):
    if not artifacts.has(id):
        artifacts.append(id)
        inventory_updated.emit()

func get_all_artifacts() -> Array:
    return artifacts.duplicate()

func start_caravan(location: String) -> bool:
    if caravan_active: return false
    caravan_active = true
    caravan_duration = 10
    caravan_start_time = Time.get_unix_time_from_system()
    caravan_location = location
    caravan_rewards = [{"herb": STAR_SAFFRON, "count": 2}]
    caravan_status_changed.emit()
    return true

func complete_caravan():
    if not caravan_active: return
    for reward in caravan_rewards:
        add_herb(reward["herb"], reward["count"])
    caravan_active = false
    caravan_status_changed.emit()
    inventory_updated.emit()

func get_caravan_progress() -> float:
    if not caravan_active: return 0.0
    var elapsed = Time.get_unix_time_from_system() - caravan_start_time
    return clamp(elapsed / float(caravan_duration), 0.0, 1.0)

func get_caravan_time_left() -> int:
    if not caravan_active: return 0
    var elapsed = Time.get_unix_time_from_system() - caravan_start_time
    return max(0, caravan_duration - elapsed)

func _notification(what):
    if what == NOTIFICATION_WM_CLOSE_REQUEST:
        save_game()
        get_tree().quit()

func save_game():
    var data = {
        "nur": nur,
        "ascension_stage": ascension_stage,
        "blessing": blessing,
        "herbs": herbs,
        "elixirs": elixirs,
        "artifacts": artifacts,
        "last_save_timestamp": Time.get_unix_time_from_system(),
        "caravan_active": caravan_active,
        "caravan_location": caravan_location,
        "caravan_start_time": caravan_start_time,
        "caravan_duration": caravan_duration,
        "caravan_rewards": caravan_rewards
    }
    SaveManager.save_data(data)
func show_vision(event: Dictionary):
    vision_triggered.emit(event)