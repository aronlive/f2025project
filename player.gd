
extends CharacterBody3D

const SPEED = 5.0
const JUMP_VELOCITY = 4.5
var gravity = 9.8

var mobile_direction = Vector2.ZERO

func set_mobile_direction(direction: Vector2):
    mobile_direction = direction.limit_length(1.0)

func _physics_process(delta):
    if not is_on_floor():
        velocity.y -= gravity * delta

    var input_dir = mobile_direction

    if Input.is_key_pressed(KEY_W):
        input_dir.y = -1
    if Input.is_key_pressed(KEY_S):
        input_dir.y = 1
    if Input.is_key_pressed(KEY_A):
        input_dir.x = -1
    if Input.is_key_pressed(KEY_D):
        input_dir.x = 1

    var direction = Vector3(input_dir.x, 0, input_dir.y).normalized()

    velocity.x = direction.x * SPEED
    velocity.z = direction.z * SPEED

    if Input.is_key_pressed(KEY_SPACE) and is_on_floor():
        velocity.y = JUMP_VELOCITY

    move_and_slide()
