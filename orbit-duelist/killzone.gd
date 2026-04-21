extends Area2D
@onready var timer: Timer = $Timer

	
func get_spawn_position():
	var rect = get_viewport().get_visible_rect()
	var margin = 50  # spawn just outside the screen
	var side = randi() % 4
	
	match side:
		0:  # top
			return Vector2(randf_range(0, rect.size.x), -margin)
		1:  # bottom
			return Vector2(randf_range(0, rect.size.x), rect.size.y + margin)
		2:  # left
			return Vector2(-margin, randf_range(0, rect.size.y))
		3:  # right
			return Vector2(rect.size.x + margin, randf_range(0, rect.size.y))

var velocity = Vector2.ZERO
var speed = 150

func set_direction():
	var center = get_viewport().get_visible_rect().size / 2
	velocity = (center - global_position).normalized() * speed

var rotation_speed = 2.0  # radians per second

func _process(delta):
	rotation += rotation_speed * delta
	position += velocity * delta

	var screen_rect = get_viewport().get_visible_rect().grow(100)
	
	if not screen_rect.has_point(global_position):
		queue_free()

func _on_body_entered(body):
	if body.name == "Player":
		body.die()

const KILLZONE = preload("res://killzone.tscn")

func spawn_asteroid():
	var asteroid = KILLZONE.instantiate()
	add_child(asteroid)
	asteroid.global_position = get_spawn_position()
	asteroid.set_direction()

func _on_timer_timeout():
	spawn_asteroid()
