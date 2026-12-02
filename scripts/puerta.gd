extends Area2D

@export var escena_destino: String
@export var spawn_destino: String

func _on_body_entered(body):
	if body.is_in_group("jugador"):
		Global.spawn = spawn_destino
		get_tree().change_scene_to_file(escena_destino)
