extends DirectionalLight3D

@export var day_length := 1200.0

var time_of_day := 0.0 # 0..1

# raw starting x degrees of sun should be 197.9

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time_of_day = fmod((time_of_day + 10*delta / day_length), 1.0)
	self.rotation_degrees.x = -180 + (time_of_day * 360)
	
	var elevation := self.basis.z.y
	self.visible = elevation > 0.0
	self.light_energy = smoothstep(0.0, 0.15, elevation)
	
	print(time_of_day)
	print(self.rotation_degrees.x)
	
	
	
	pass
