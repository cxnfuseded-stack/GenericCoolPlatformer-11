extends Area2D

signal Coin_collect

func _on_body_entered(_body: Node2D) -> void:
	Coin_collect.emit()
	print("work!!")
	$AnimationPlayer.play("pick up")
