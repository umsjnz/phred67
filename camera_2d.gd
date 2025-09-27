extends Camera2D
 
 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
 
 
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var pos1 = $"../Player1".global_position
	var pos2 = $"../Player2".global_position
	var midpoint = (pos1+pos2)/2
	#set_custom_viewport(midpoint)
	global_position = midpoint
	var distance = pos1.distance_to(pos2)
	zoom = Vector2.ONE *(1/distance*200+1)	
