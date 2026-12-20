extends Node

const MAIN_SCENE = "res://Scenes/main.tscn"
const LOAD_GAME_SCENE = "res://Scenes/UI/load_game_menu.tscn"
var player_global_pos : Vector2
var is_outside = false

enum ITEMS {
	ALGAE,
	COTTON,
	GEM,
	SAP,
	VINE,
	WOOD
}

enum TOYS {
	WATER_TOY,
	SOFT_TOY,
	LIGHT_TOY
}
