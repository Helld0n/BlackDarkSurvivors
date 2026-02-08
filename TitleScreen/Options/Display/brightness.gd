extends HSlider

@export var target_color_rect: ColorRect

const BRIGHTNESS_SETTINGS = "display/brightness"
var shader_material: ShaderMaterial
var brightness: float = 1.0

func _ready():
	shader_material = ShaderMaterial.new()
	shader_material.shader = load("res://TitleScreen/Options/Display/brightness_control.gdshader")
	target_color_rect.material = shader_material
	
	value = ProjectSettings.get_setting(BRIGHTNESS_SETTINGS, 1.0)
	value = brightness
	value_changed.connect(_update_brightness)
	_update_brightness(value)
	
func _update_brightness(value: float):
	brightness = value
	ProjectSettings.get_setting("display/brightness", value)
	ProjectSettings.save()
	
	if get_tree().has_group("world"):
		get_tree().call_group("world", "update_brightness", value)
		
	shader_material.set_shader_parameter("brightness", value)
	
	if not has_meta("last_save"):
		_save_settings(value)
	elif Time.get_ticks_msec() - get_meta("last_save") > 500:
		_save_settings(value)
		
func _save_settings(value: float):
	ProjectSettings.get_setting(BRIGHTNESS_SETTINGS, value)
	ProjectSettings.save()
	set_meta("last_save", Time.get_ticks_msec())
		
	
