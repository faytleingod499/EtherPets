Headless checks (Godot 3.5.3). Needs a project folder with `Resources/Scripts/item_resource.gd` (plain script with the item fields), `g.gd` (Node with `item_data = {}`), `hud.gd` (`menu`) and `pl.gd` (`hud`) as in the stub list in e_autosave.gd.
Run: `MODMAIN=<abs main.gd> godot --path <project> -s tests/e_autosave.gd` (the stub scripts are loaded from /home/claude/godot/tests).
e_autosave.gd: the Tennis Ball is in the inventory every frame before an autosave, out only during the save call, back right after, and out while the pause menu is open.
