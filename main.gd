extends Node

var Coins = 0

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("reset"):
		get_tree().reload_current_scene()

func _on_coin_coin_collect() -> void:
	Coins += 1
	print(Coins)
	$"Player/Coin counter".text = str(Coins) + "/4 $"

func _on_star_double_collect() -> void:
	$Player.activate_jump()
	if $mics/Coins/Coin:
		$mics/Coins/Coin.queue_free()
	if $mics/Coins/Coin2:
		$mics/Coins/Coin2.queue_free()


func _on_crown_crown_collect() -> void:
	print("works")
	if Coins == 4:
		print("proceed")
		$mics/Platform/AnimationPlayer.play("move")

func _on_coin_4_coin_collect() -> void:
	Coins += 1
	print(Coins)
	$"Player/Coin counter".text = str(Coins) + "/4 $"
func _on_coin_3_coin_collect() -> void:
	Coins += 1
	print(Coins)
	$"Player/Coin counter".text = str(Coins) + "/4 $"
func _on_coin_2_coin_collect() -> void:
	Coins += 1
	print(Coins)
	$"Player/Coin counter".text = str(Coins) + "/4 $"


func _on_crown_100_crown_100_collect() -> void:
	$mics/Label.text = "Thanks 
For
Playing"
	$Player.timer_ticks_stop()
	$mics/Platform2/AnimationPlayer.play("move")
