extends Node2D

@onready var tilemap = get_node("TileMap")

#Tile sprites
const ROCK_ID = 0
const SAND_ID = 1
const WATER_ID = 2
const WEIRD_ID = 3
const ACID_ID = 4

var BRUSH_SIZE = 5
var currentType = ROCK_ID
var placementOK : bool = true
var used_cells

func _ready():
	Engine.max_fps = 60

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	used_cells = tilemap.get_used_cells(0)
	
	if Input.is_action_pressed("place") && placementOK:
		place_tile(get_global_mouse_position())
		
	if Input.is_action_pressed("destroy") && placementOK:
		destroy_tile(get_global_mouse_position())
		
	for cell in used_cells:
		var cell_id = tilemap.get_cell_source_id (0, cell)
		
		var bottom = Vector2i(cell.x, cell.y + 1)
		var bottom_right = Vector2i(cell.x + 1, cell.y + 1)
		var bottom_left = Vector2i(cell.x - 1, cell.y + 1)
		var right = Vector2i(cell.x + 1, cell.y)
		var left = Vector2i(cell.x - 1, cell.y)
		var top = Vector2i(cell.x, cell.y - 1)
		var top_right = Vector2i(cell.x + 1, cell.y - 1)
		var top_left = Vector2i(cell.x - 1, cell.y - 1)
				
		
		match cell_id:
			SAND_ID:
				if(isCellType(bottom)):
					moveCell(cell, bottom)
				elif(isCellType(bottom_right)):
					moveCell(cell, bottom_right)
				elif(isCellType(bottom_left)):
					moveCell(cell, bottom_left)
					
			WATER_ID:
				if(isCellType(bottom)):
					moveCell(cell, bottom)
				elif(isCellType(bottom_right)):
					moveCell(cell, bottom_right)
				elif(isCellType(bottom_left)):
					moveCell(cell, bottom_left)
				elif(isCellType(right)):
					moveCell(cell, right)
				elif(isCellType(left)):
					moveCell(cell, left)
					
			WEIRD_ID:

#				if(isCellType(bottom)):
#					moveCell(cell, bottom)
#				elif(isCellType(bottom_right)):
#					moveCell(cell, bottom_right)
#				elif(isCellType(bottom_left)):
#					moveCell(cell, bottom_left)

				if(isCellType(top)):
					moveCell(cell, top)
				elif(isCellType(top_right)):
					moveCell(cell, top_right)
				elif(isCellType(top_left)):
					moveCell(cell, top_left)
				elif(isCellType(right)):
					moveCell(cell, right)
				elif(isCellType(left)):
					moveCell(cell, left)
			
			ACID_ID:
				if(!isCellType(bottom) && !isCellType(bottom, ACID_ID)):
					moveCell(cell, bottom)
				elif(!isCellType(bottom_right) && !isCellType(bottom_right, ACID_ID)):
					moveCell(cell, bottom_right)
				elif(!isCellType(bottom_left) && !isCellType(bottom_left, ACID_ID)):
					moveCell(cell, bottom_left)
				elif(!isCellType(top) && !isCellType(top, ACID_ID)):
					moveCell(cell, top)
				elif(!isCellType(top_right) && !isCellType(top_right, ACID_ID)):
					moveCell(cell, top_right)
				elif(!isCellType(top_left) && !isCellType(top_left, ACID_ID)):
					moveCell(cell, top_left)
				elif(!isCellType(right) && !isCellType(right, ACID_ID)):
					moveCell(cell, right)
				elif(!isCellType(left) && !isCellType(left, ACID_ID)):
					moveCell(cell, left)
func place_tile(local_pos):
	var map_pos = tilemap.local_to_map(local_pos) #Mouse position
	
	for x in BRUSH_SIZE:
		for y in BRUSH_SIZE:
			var topL = Vector2i(map_pos.x - x, map_pos.y - y)
			var topR = Vector2i(map_pos.x + x, map_pos.y - y)
			var botL = Vector2i(map_pos.x - x, map_pos.y + y)
			var botR = Vector2i(map_pos.x + x, map_pos.y + y)
			
			if isCellType(topL): tilemap.set_cell(0, topL, currentType, Vector2i(0,0), 0) 
			if isCellType(topR): tilemap.set_cell(0, topR, currentType, Vector2i(0,0), 0) 
			if isCellType(botL): tilemap.set_cell(0, botL, currentType, Vector2i(0,0), 0) 
			if isCellType(botR): tilemap.set_cell(0, botR, currentType, Vector2i(0,0), 0) 
			
	
func destroy_tile(local_pos):
	var map_pos = tilemap.local_to_map(local_pos) #Mouse position
	for x in BRUSH_SIZE:
		for y in BRUSH_SIZE:
			var topL = Vector2i(map_pos.x - x, map_pos.y - y)
			var topR = Vector2i(map_pos.x + x, map_pos.y - y)
			var botL = Vector2i(map_pos.x - x, map_pos.y + y)
			var botR = Vector2i(map_pos.x + x, map_pos.y + y)
			
			tilemap.set_cell(0, topL, -1, Vector2i(-1, -1), -1) 
			tilemap.set_cell(0, topR, -1, Vector2i(-1, -1), -1) 
			tilemap.set_cell(0, botL, -1, Vector2i(-1, -1), -1) 
			tilemap.set_cell(0, botR, -1, Vector2i(-1, -1), -1) 
	
	
func isCellType(coords : Vector2i, target_id = -1): #by default we check if the tile is empty
	var id = tilemap.get_cell_source_id(0, coords)
	return id == target_id

func moveCell(source : Vector2i, destination : Vector2i):
	var source_id = tilemap.get_cell_source_id(0, source)
	tilemap.set_cell(0, destination, source_id, Vector2i(0,0), 0)
	tilemap.set_cell(0, source, -1, Vector2i(-1, -1), -1)

# ===== CONNECTIONS / SIGNALS ===== #

# Allows for tile type switching
func _on_rock_pressed():
	currentType = ROCK_ID
func _on_sand_pressed():
	currentType = SAND_ID
func _on_water_pressed():
	currentType = WATER_ID
func _on_weird_pressed():
	currentType = WEIRD_ID
func _on_acid_pressed():
	currentType = ACID_ID

# Locks and Unlocks tile placement when hovering buttons
func _on_controls_mouse_entered():
	placementOK = false
func _on_controls_mouse_exited():
	placementOK = true

# Handles the change in brush size
func _on_brushsize_value_changed(value):
	BRUSH_SIZE = value
	$CanvasLayer/Label.text = "Brushsize : " + str(value)

