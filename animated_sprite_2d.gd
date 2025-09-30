extends AnimatedSprite2D

@export var speed := 80.0

func _physics_process(delta):
	var dir := Vector2.ZERO
	dir.x = int(Input.is_action_pressed("ui_right")) - int(Input.is_action_pressed("ui_left"))
	dir.y = int(Input.is_action_pressed("ui_down")) - int(Input.is_action_pressed("ui_up"))
	if dir != Vector2.ZERO:
		dir = dir.normalized()
		position += dir * speed * delta
		# 方向到动画名的简单映射
		var anim := ""
		if abs(dir.x) > abs(dir.y):
			anim = "walk_right" if dir.x > 0.0 else "walk_left"
		else:
			anim = "walk_down" if dir.y > 0.0 else "walk_up"

		if animation != anim:
			animation = anim
		if !is_playing():
			play()
	else:
		# 静止 → 切到对应 idle
		var idle_map = {
			"walk_right": "idle_right",
			"walk_left": "idle_left",
			"walk_up": "idle_up",
	"		walk_down": "idle_down"
		}

		var idle = idle_map.get(animation, "idle_down")
		if animation != idle:
			animation = idle
		stop()
