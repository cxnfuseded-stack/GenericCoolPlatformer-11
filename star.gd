extends Area2D

signal double_collect

func _on_body_entered(_body: Node2D) -> void:
	double_collect.emit()
	$AnimationPlayer.play("pick up")
