extends Area2D

@export_file("*.tscn") var target_scene: String = ""
@export var spawn_name: String = ""

var can_trigger: bool = false

func _ready() -> void:
	await get_tree().create_timer(0.25).timeout
	can_trigger = true

func _on_body_entered(body: Node2D) -> void:
	if not can_trigger:
		return
	if body.name.to_lower() == "witch" or body.is_in_group("player"):
		if target_scene == "":
			push_warning("AreaExit has no target_scene set")
			return
		Global.change_map.call_deferred(target_scene,spawn_name)
