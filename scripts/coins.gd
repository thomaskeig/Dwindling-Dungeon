@tool

extends Node2D

@onready var sfx_coin_sound: AudioStreamPlayer = $"sfx_coin-sound"
@export var value: int = 1
@onready var sprite: AnimatedSprite2D = $sprite_animated
@onready var sparkle: AnimatedSprite2D = $sparkle_animation

enum coin_types{
	bronze,
	silver,
	gold
}

@export var coin_type: coin_types = coin_types.bronze:
	set(input_value):
		coin_type = input_value
		if is_node_ready():
			_apply_texture_state()
		
func _ready() -> void:
	_apply_texture_state()
	sprite.play()
	sparkle.play("default")
	

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("player") and self.visible:
		sfx_coin_sound.play()
		self.hide()
		print("coin collision")
		
		var coin_multiplier = UpgradeManager.get_stat_value("coin_multiplier")
		
		CoinManager.add_coins(1 * coin_multiplier)
		

func _on_sfx_coinsound_finished() -> void:	
	self.queue_free()
	
func _apply_texture_state():
	match coin_type:
			coin_types.bronze:
				print("texture change to bronze")
				sprite.animation = "bronze"
				value = 1
			coin_types.silver:
				print("texture change to silver")
				sprite.animation = "silver"
				value = 2
			coin_types.gold:
				print("texture change to gold")
				sprite.animation = "gold"
				value = 3
