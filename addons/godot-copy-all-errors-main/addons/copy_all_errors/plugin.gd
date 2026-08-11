@tool
extends EditorPlugin

## ењЁи°ѓиЇ•е™Ёзљ„гЂЊй”™иЇЇгЂЌйќўжќїдё­жіЁе…ҐдёЂдёЄгЂЊе¤Ќе€¶е…ЁйѓЁгЂЌжЊ‰й’®пјЊ
## з‚№е‡»еђЋе°†ж‰Ђжњ‰й”™иЇЇ/и­¦е‘ЉдїЎжЃЇж јејЏеЊ–е№¶е¤Ќе€¶е€°зі»з»џе‰ЄиґґжќїгЂ‚

var _copy_button: Button = null
var _error_tree: Tree = null
var _hbox: HBoxContainer = null
var _setup_timer: Timer = null
var _retry_count := 0
const _MAX_RETRIES := 20


func _enter_tree() -> void:
	# зј–иѕ‘е™Ё UI еЏЇиѓЅиїжІЎе®Ње…Ёе°±з»ЄпјЊз”Ё Timer е»¶иїџжџҐж‰ѕ
	_setup_timer = Timer.new()
	_setup_timer.wait_time = 0.5
	_setup_timer.one_shot = true
	_setup_timer.timeout.connect(_try_setup)
	add_child(_setup_timer)
	_setup_timer.start()


func _exit_tree() -> void:
	if is_instance_valid(_copy_button):
		_copy_button.queue_free()
	_copy_button = null
	_error_tree = null
	_hbox = null
	_cleanup_timer()


# в”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђ е€ќе§‹еЊ– в”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђ


func _try_setup() -> void:
	var base := EditorInterface.get_base_control()
	if not base:
		_schedule_retry()
		return

	var result := _find_error_panel(base)
	if result.is_empty():
		_schedule_retry()
		return

	_error_tree = result["tree"]
	_hbox = result["hbox"]
	_inject_copy_button()
	_cleanup_timer()


func _schedule_retry() -> void:
	_retry_count += 1
	if _retry_count < _MAX_RETRIES and is_instance_valid(_setup_timer):
		_setup_timer.start()
	else:
		push_warning("[CopyAllErrors] жњЄж‰ѕе€°и°ѓиЇ•е™Ёй”™иЇЇйќўжќїпјЊжЏ’д»¶е€ќе§‹еЊ–е¤±иґҐгЂ‚")
		_cleanup_timer()


func _cleanup_timer() -> void:
	if is_instance_valid(_setup_timer):
		_setup_timer.queue_free()
		_setup_timer = null


# в”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђ жџҐж‰ѕй”™иЇЇйќўжќї в”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђ


func _find_error_panel(node: Node) -> Dictionary:
	# з›®ж ‡з»“жћ„пј€Godot жєђз Ѓ script_editor_debugger.cppпј‰пјљ
	# VBoxContainer ("Errors" / "й”™иЇЇ")
	#   в”њв”Ђ HBoxContainer
	#   в”‚    в”њв”Ђ Button ("Expand All" / "е…ЁйѓЁе±•ејЂ")
	#   в”‚    в”њв”Ђ Button ("Collapse All" / "е…ЁйѓЁжЉеЏ ")
	#   в”‚    в”њв”Ђ Control (spacer)
	#   в”‚    в””в”Ђ Button ("Clear" / "жё…й™¤")
	#   в””в”Ђ Tree (error_tree, columns=2)
	if node is VBoxContainer:
		var tree: Tree = null
		var hbox: HBoxContainer = null
		var has_expand_btn := false

		for child in node.get_children():
			if child is HBoxContainer and not has_expand_btn:
				for btn in child.get_children():
					if btn is Button and btn.text in ["Expand All", "е…ЁйѓЁе±•ејЂ"]:
						has_expand_btn = true
						hbox = child
						break
			elif child is Tree and tree == null:
				tree = child

		if has_expand_btn and tree != null and hbox != null:
			return {"tree": tree, "hbox": hbox}

	for child in node.get_children():
		var result := _find_error_panel(child)
		if not result.is_empty():
			return result
	return {}


# в”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђ жіЁе…ҐжЊ‰й’® в”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђ


func _inject_copy_button() -> void:
	_copy_button = Button.new()
	_copy_button.text = "е¤Ќе€¶е…ЁйѓЁ"
	_copy_button.tooltip_text = "е¤Ќе€¶ж‰Ђжњ‰й”™иЇЇ/и­¦е‘ЉдїЎжЃЇе€°е‰Єиґґжќї"
	_copy_button.pressed.connect(_on_copy_all_pressed)

	# е°ќиЇ•еЉ дёЉе¤Ќе€¶е›ѕж ‡пјЊеҐЅзњ‹дёЂз‚№
	var theme := EditorInterface.get_editor_theme()
	if theme:
		for icon_name in ["ActionCopy", "CopyNodePath", "Duplicate"]:
			if theme.has_icon(icon_name, "EditorIcons"):
				_copy_button.icon = theme.get_icon(icon_name, "EditorIcons")
				break

	# жЏ’е…Ґе€°гЂЊе…ЁйѓЁжЉеЏ гЂЌжЊ‰й’®еђЋйќў
	var insert_idx := _hbox.get_child_count()
	for i in _hbox.get_child_count():
		var child := _hbox.get_child(i)
		if child is Button and child.text in ["Collapse All", "е…ЁйѓЁжЉеЏ "]:
			insert_idx = i + 1
			break

	_hbox.add_child(_copy_button)
	if insert_idx < _hbox.get_child_count():
		_hbox.move_child(_copy_button, insert_idx)

	print("[CopyAllErrors] жЏ’д»¶е·Іе°±з»ЄпјЊгЂЊе¤Ќе€¶е…ЁйѓЁгЂЌжЊ‰й’®е·ІжіЁе…Ґй”™иЇЇйќўжќїгЂ‚")


# в”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђ е¤Ќе€¶йЂ»иѕ‘ в”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђ


func _on_copy_all_pressed() -> void:
	if not is_instance_valid(_error_tree):
		push_warning("[CopyAllErrors] й”™иЇЇе€—иЎЁжЋ§д»¶ж— ж•€гЂ‚")
		return

	var root := _error_tree.get_root()
	if not root or not root.get_first_child():
		_flash_button("жІЎжњ‰е†…е®№")
		return

	var entries: PackedStringArray = []
	var count := 0
	var item := root.get_first_child()

	while item:
		entries.append(_format_error_item(item))
		count += 1
		item = item.get_next()

	var output := "\n\n".join(entries).strip_edges()
	DisplayServer.clipboard_set(output)
	print("[CopyAllErrors] е·Іе¤Ќе€¶ %d жќЎж¶€жЃЇе€°е‰ЄиґґжќїгЂ‚" % count)
	_flash_button("е·Іе¤Ќе€¶ %d жќЎ!" % count)


func _flash_button(msg: String) -> void:
	if not is_instance_valid(_copy_button):
		return
	var original_text := _copy_button.text
	_copy_button.text = msg
	get_tree().create_timer(1.5).timeout.connect(func():
		if is_instance_valid(_copy_button):
			_copy_button.text = original_text
	)


# в”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђ ж јејЏеЊ– в”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђв”Ђ


func _format_error_item(item: TreeItem) -> String:
	var parts: PackedStringArray = []

	# е€¤ж–­ж¶€жЃЇз±»ећ‹ (W = и­¦е‘Љ, E = й”™иЇЇ)
	var type_char := _get_type_char(item)

	# дё»иЎЊ: "W 0:00:01:633   GDScript::reload: ..."
	var time_str: String = item.get_text(0).strip_edges()
	var msg_str: String = item.get_text(1).strip_edges()
	parts.append("%s %s   %s" % [type_char, time_str, msg_str])

	# е­ђиЎЊ: "  <GDScript й”™иЇЇ> UNUSED_VARIABLE" з­‰
	var child := item.get_first_child()
	while child:
		var c0: String = child.get_text(0).strip_edges()
		var c1: String = child.get_text(1).strip_edges()
		if c0 or c1:
			var line := "  "
			if c0 and c1:
				line += c0 + " " + c1
			elif c0:
				line += c0
			else:
				line += c1
			parts.append(line)
		child = child.get_next()

	return "\n".join(parts)


func _get_type_char(item: TreeItem) -> String:
	# дје…€д»Ћ TreeItem зљ„ metadata е€¤ж–­пј€Godot е†…йѓЁе­е‚Ёдє† "warning" / "error" / "cycled_error"пј‰
	var meta = item.get_metadata(0)
	if meta is String:
		if meta == "warning":
			return "W"
		if meta in ["error", "cycled_error"]:
			return "E"

	# metadata дёЌеЏЇз”Ёж—¶пјЊд»Ће­ђйЎ№ж–‡жњ¬жЋЁж–­
	var child := item.get_first_child()
	while child:
		var combined := (child.get_text(0) + " " + child.get_text(1)).to_upper()
		if "WARNING" in combined or "WARN" in combined:
			return "W"
		child = child.get_next()

	# дїќе®€й»и®¤ в†’ и­¦е‘Љ
	return "W"
