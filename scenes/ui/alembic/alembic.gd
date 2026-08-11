extends Control

@onready var herbs_list = $VBoxContainer/HerbsList
@onready var recipe_list = $VBoxContainer/RecipeList
@onready var craft_button = $VBoxContainer/CraftButton

var selected_recipe: int = -1

func _ready():
    print("Аламбик готов")
    Global.inventory_updated.connect(_refresh_ui)
    _refresh_ui()
    craft_button.pressed.connect(_on_craft_pressed)

func _refresh_ui():
    _update_herbs_list()
    _update_recipes_list()

func _update_herbs_list():
    herbs_list.clear()
    var all_herbs = Global.get_all_herbs()
    if all_herbs.is_empty():
        herbs_list.add_item("Нет трав в инвентаре")
        return
    for herb_type in all_herbs.keys():
        var count = all_herbs[herb_type]
        var herb_display = Global.get_herb_name(herb_type)
        herbs_list.add_item("%s x%d" % [herb_display, count])

func _update_recipes_list():
    recipe_list.clear()
    print("Обновление списка рецептов...")
    # Проверяем, что Global.RECIPES существует и не пуст
    if not Global.has_method("craft_elixir"):
        recipe_list.add_item("Ошибка: данные рецептов не загружены")
        print("Ошибка: метод craft_elixir не найден")
        return
    var recipe_types = Global.RECIPES.keys()
    print("Найдено рецептов: ", recipe_types.size())
    if recipe_types.is_empty():
        recipe_list.add_item("Нет доступных рецептов")
        return
    for elixir_type in recipe_types:
        var recipe = Global.RECIPES[elixir_type]
        var elixir_display = recipe["name"]
        var ingredients = recipe["ingredients"]
        var available = true
        for herb_type in ingredients:
            if Global.get_herb_count(herb_type) < 1:
                available = false
                break
        var text = elixir_display
        if not available:
            text += " (недоступно)"
        recipe_list.add_item(text)
        recipe_list.set_item_metadata(recipe_list.item_count - 1, elixir_type)
    print("Список рецептов обновлён, добавлено: ", recipe_list.item_count)

func _on_craft_pressed():
    if selected_recipe < 0 or selected_recipe >= recipe_list.item_count:
        print("Выбери рецепт")
        return
    var elixir_type = recipe_list.get_item_metadata(selected_recipe)
    var success = Global.craft_elixir(elixir_type)
    if success:
        print("Эликсир успешно сварен!")
        _refresh_ui()
    else:
        print("Не хватает ингредиентов!")

func _on_RecipeList_item_selected(index):
    selected_recipe = index
    print("Выбран рецепт: ", recipe_list.get_item_text(index))