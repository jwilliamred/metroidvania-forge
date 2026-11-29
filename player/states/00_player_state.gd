@icon("res://player/states/state.svg")
class_name PlayerState
extends Node

var player : Player
var next_state : PlayerState

#region /// state references
@onready var idle: PlayerStateIdle = %Idle
@onready var run: PlayerStateRun = %Run
@onready var jump: PlayerStateJump = %Jump
@onready var fall: PlayerStateFall = %Fall
@onready var crouch: PlayerStateCrouch = %Crouch
@onready var one_way_platform_raycast: RayCast2D = $OneWayPlatformRaycast
#endregion

# what happens when the state is initialized
func init() -> void:
	pass
	
#what happens when we enter the state
func enter() -> void:
	pass
	
#what happens when we exit the state
func exit() -> void:
	pass
	
func handle_input( _event : InputEvent ) -> PlayerState:
	return next_state

# what happens each process tick in this state
func process( _delta: float ) -> PlayerState:
	return next_state

# what happens each physics_process tick in this state
func physics_process( _delta: float ) -> PlayerState:
	return next_state
