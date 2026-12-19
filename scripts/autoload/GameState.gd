extends Node

var regions: Array = []
var treasury: int = 1000
var turn: int = 1

func _ready() -> void:
	load_regions()

func load_regions() -> void:
	var path := "res://data/regions.json"
	if not FileAccess.file_exists(path):
		return
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return
	var parsed = JSON.parse_string(file.get_as_text())
	if typeof(parsed) == TYPE_DICTIONARY and parsed.has("regions"):
		regions = parsed["regions"]
