extends Area2D

signal crown_100_collect

func _on_body_entered(_body: Node2D) -> void:
	crown_100_collect.emit()
	print("work!!!")
	$AnimationPlayer.play("pick up")
