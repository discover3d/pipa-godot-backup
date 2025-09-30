extends Node2D

const SPEED := 200.0

func _process(delta):
	var dir := Vector2.ZERO

	if Input.is_key_pressed(KEY_RIGHT):
		dir.x += 1
	if Input.is_key_pressed(KEY_LEFT):
		dir.x -= 1
	if Input.is_key_pressed(KEY_DOWN):
		dir.y += 1
	if Input.is_key_pressed(KEY_UP):
		dir.y -= 1

	if dir != Vector2.ZERO:
		dir = dir.normalized()

	position += dir * SPEED * delta
