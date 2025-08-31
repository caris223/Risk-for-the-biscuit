extends Node2D
@onready var cookie_emitter_2: GPUParticles2D = $CookieEmitter2
@onready var cookie_emitter: GPUParticles2D = $CookieEmitter

func toggle_emit(new_emit):
	cookie_emitter.emitting = new_emit
	cookie_emitter_2.emitting = new_emit
