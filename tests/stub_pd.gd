extends Node
signal _inventory_refresh
var inventory = [{"id": "fish", "ref": 5, "size": 1.0, "quality": 0, "tags": []}]
var hotbar = {0: 1868100427}
var refreshes = 0
func _ready():
	connect("_inventory_refresh", self, "_r")
func _r():
	refreshes += 1
