extends Node


func _ready() -> void:
	var witch: Node2D = find_child("witch", true, false)
	if witch == null:
		witch == find_child("Witch", true, false)
		
	
	if witch != null and Global.next_spawn != "":
		var spawns := get_node_or_null("Spawns")
		if spawns != null:
			var marker: Node2D = spawns.get_node_or_null(Global.next_spawn)
			if marker != null:
				witch.global_position = marker.global_position
		Global.next_spawn = ""
		
	var ground: TileMapLayer = get_node_or_null("Ground")
	if ground == null:
			ground = get_node_or_null("ground")
	if witch != null and ground != null:
			var cam: Camera2D = witch.get_node_or_null("Camera2D")
			if cam != null:
				var rect: Rect2i = ground.get_used_rect()
				var tile: Vector2i = ground.tile_set.tile_size
				cam.limit_left = rect.position.x * tile.x
				cam.limit_top = rect.position.y * tile.y
				cam.limit_right = rect.end.x * tile.x
				cam.limit_bottom = rect.end.y * tile.y - 48
				cam.reset_smoothing()
