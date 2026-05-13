extends Camera2D

var dragStartMousePos = Vector2.ZERO
var dragStartCamPos = Vector2.ZERO
var dragging : bool = false

@onready var defaultZoom = zoom


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	Zoom()
	ClickAndDrag()

func Zoom():
	if Input.is_action_just_pressed("cam_zoom_in"):
		zoom = zoom * 1.1
	
	if Input.is_action_just_pressed("cam_zoom_out"):
		var new_zoom =  zoom * 0.9
		if new_zoom >= defaultZoom :
			zoom = new_zoom

func ClickAndDrag():
	if !dragging and Input.is_action_just_pressed("cam_pan"):
		dragStartMousePos = get_viewport().get_mouse_position()
		dragStartCamPos = position
		dragging = true
		
	if dragging and Input.is_action_just_released("cam_pan"):
		dragging = false
	
	if dragging:
		var moveVector = get_viewport().get_mouse_position() - dragStartMousePos
		position = dragStartCamPos - moveVector * (1/zoom.x)
