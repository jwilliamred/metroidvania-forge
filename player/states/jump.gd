class_name PlayerStateJump
extends PlayerState

@export var jump_velocity : float = 1200

# what happens when the state is initialized
func init() -> void:
	pass
	
#what happens when we enter the state
func enter() -> void:
	player.animation_player.play("jump")
	player.velocity.y = -jump_velocity
	player.add_debug_indicator( Color.LIME_GREEN )
	pass
	
#what happens when we exit the state
func exit() -> void:
	player.add_debug_indicator( Color.YELLOW )
	pass
	
func handle_input( event : InputEvent ) -> PlayerState:
	if event.is_action_released("jump"):
		player.velocity.y *= 0.35
		return fall
	return next_state

# what happens each process tick in this state
func process( _delta: float ) -> PlayerState:
	return next_state	

# what happens each physics_process tick in this state
func physics_process( _delta: float ) -> PlayerState:
	if player.is_on_floor():
		return idle
	elif player.velocity.y >= 0:
		return fall
	player.velocity.x = player.direction.x * player.move_speed
	return next_state
