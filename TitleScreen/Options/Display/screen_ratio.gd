extends OptionButton

@onready var aspect_ratio_option = get_node("%ScreenRatio")

func _ready():
	aspect_ratio_option.add_item("16:9 (Стандарт)")
	aspect_ratio_option.add_item("16:10")
	aspect_ratio_option.add_item("4:3")
	aspect_ratio_option.add_item("21:9 (Ультраширокий)")
	
	aspect_ratio_option.item_selected.connect(_on_aspect_ratio_selected)
	
func _on_aspect_ratio_selected(index: int):
	var ratios = {
		0: Vector2(16, 9),
		1: Vector2(16, 10),
		2: Vector2(4, 3),
		3: Vector2(21, 9)
	}
	
	var selected_ratio = ratios.get(index, Vector2(16, 9))
	_apply_aspect_ratio(selected_ratio)
	
func _apply_aspect_ratio(ratio: Vector2):
	var window = get_window()
	var new_height = window.size.x * (ratio.y / ratio.x)
	window.size.y = int(new_height)
	print("Установлено соотношение: ", ratio)
