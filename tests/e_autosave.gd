extends SceneTree
var pd; var world; var timer; var mod; var hud; var frames = 0
var absent_frames = 0; var had_ball_frames = 0; var failed = 0
func _chk(ok, msg):
	print(("ok   " if ok else "FAIL ") + msg)
	if not ok: failed += 1
func has_ball():
	for i in pd.inventory:
		if i.get("id") == "etherpets_ball": return true
	return false
func _init():
	var r = root
	pd = load("/home/claude/godot/tests/stub_pd.gd").new()
	pd.name = "PlayerData"; r.add_child(pd)
	var g = Node.new(); g.name = "Globals"; g.set_script(load("res://g.gd")); r.add_child(g)
	world = load("/home/claude/godot/tests/stub_world.gd").new(); world.name = "world"; world.add_to_group("world"); r.add_child(world)
	timer = Timer.new(); timer.name = "autosave_timer"; timer.wait_time = 3.0; timer.autostart = true
	world.add_child(timer); timer.connect("timeout", world, "_on_autosave_timer_timeout")
	hud = Node.new(); hud.set_script(load("res://hud.gd"))
	var player = Node.new(); player.set_script(load("res://pl.gd")); player.hud = hud; player.add_to_group("controlled_player"); player.add_child(hud); r.add_child(player)
	mod = load(OS.get_environment("MODMAIN")).new(); mod.name = "EtherPets"; r.add_child(mod)
	mod.set_process(false)

var state = 0
var t0 = 0
func _idle(delta):
	frames += 1
	if frames == 3:
		mod._keep_ball_item()
		_chk(has_ball(), "ball in inventory while playing")
		t0 = OS.get_ticks_msec()
	if frames > 3:
		mod._keep_ball_item()  # same cadence as every 0.1 s tick, here every frame (stricter)
		if world.saves == 0:
			if not has_ball(): absent_frames += 1
		if world.saves == 1 and state == 0:
			state = 1
			_chk(world.saved_with_ball == false, "ball was NOT in the inventory during the save")
			_chk(has_ball(), "ball is back right after the save")
		if state == 1 and frames > 3 and OS.get_ticks_msec() - t0 > 3400:
			_chk(absent_frames == 0, "ball never missing at any frame before the autosave (absent frames: %d)" % absent_frames)
			hud.menu = 3
			mod._keep_ball_item()
			_chk(not has_ball(), "ball taken out while the pause menu is open")
			hud.menu = 0
			mod._keep_ball_item()
			_chk(has_ball(), "ball back after closing the pause menu")
			print("FAILED: %d" % failed)
			quit()
	return false
