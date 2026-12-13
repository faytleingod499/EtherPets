extends Node
var saved_with_ball = null
var saves = 0
func _on_autosave_timer_timeout():
	saves += 1
	saved_with_ball = false
	for i in get_node("/root/PlayerData").inventory:
		if i.get("id") == "etherpets_ball":
			saved_with_ball = true
