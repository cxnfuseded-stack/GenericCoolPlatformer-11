extends Area2D

signal crown_collect

func _on_body_entered(_body: Node2D) -> void:
	crown_collect.emit()
	print("work!!!")
	$AnimationPlayer.play("pick up")
