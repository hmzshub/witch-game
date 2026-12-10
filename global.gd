extends Node
var next_spawn: String = ""

var is_transitioning: bool = false

var fade_rect: ColorRect

func _ready() -> void:
	var layer := CanvasLayer.new()
	layer.layer = 100
	add_child(layer)

	fade_rect = ColorRect.new()
	fade_rect.color = Color(0, 0, 0, 0)
	fade_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.add_child(fade_rect)
	fade_rect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	
	
func change_map(target_scene: String, spawn_name: String) -> void:
	if is_transitioning:
		return
	is_transitioning = true
	next_spawn = spawn_name
	
	var tween_out := create_tween()
	tween_out.tween_property(fade_rect, "color:a", 1.0, 0.25)
	await tween_out.finished
	
	get_tree().change_scene_to_file(target_scene)
	
	await get_tree().process_frame
	await get_tree().process_frame
	
	var tween_in := create_tween()
	tween_in.tween_property(fade_rect, "color:a", 0.0,0.25)
	await tween_in.finished
	
	is_transitioning = false
