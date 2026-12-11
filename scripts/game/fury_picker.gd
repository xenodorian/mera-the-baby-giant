extends CanvasLayer
## v0.26.14 Fury picker. L2 + R2 opens it when the player owns more than one Fury-chord move (the base Fury plus any
## extra bought in the shop, Carry.FURY_MOVES). The game pauses; Up / Down (or Left / Right, or the d-pad / left stick)
## choose, A / Z / Enter use the highlighted move, B / X / Esc cancel, and a tap or click on a row uses it (CANCEL
## button at the bottom). Using a move unpauses and starts it at once (it costs 100 rage); cancelling unpauses and
## spends nothing.

## id -> [name, cost line, what it does]
const INFO := {
	"fury_mode": ["FURY", "100 rage", "12 s of flight and flames. She cannot be hit while it lasts"],
	"lightning": ["LIGHTNING", "100 rage", "One bolt from the sky on every enemy on screen, in a quick row"],
}
const ROW_X := 460.0
const ROW_W := 1000.0
const ROW_Y := 360.0
const ROW_H := 112.0
const ROW_GAP := 18.0

var game: Node
var choices: Array = []
var sel := 0
var open := false
var ui: Control
var opened_at := 0
var last_result := ""          # "", "used:<id>" or "cancel" (tests)


func _ready() -> void:
	layer = 31
	process_mode = Node.PROCESS_MODE_ALWAYS
	ui = Control.new()
	ui.set_anchors_preset(Control.PRESET_FULL_RECT)
	ui.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	ui.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui.draw.connect(_draw_ui)
	add_child(ui)
	ui.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	visible = false


func show_choices(list: Array) -> void:
	choices = list.duplicate()
	sel = 0
	open = true
	visible = true
	last_result = ""
	opened_at = Engine.get_process_frames()
	get_tree().paused = true
	Sfx.play("swipe", 1.3, -8.0)
	ui.queue_redraw()


func move(d: int) -> void:
	if choices.is_empty():
		return
	sel = posmod(sel + d, choices.size())
	Sfx.play("swipe", 1.3, -8.0)
	ui.queue_redraw()


## use choice i (default: the highlighted one): unpause, then start that move
func confirm(i: int = -1) -> void:
	if not open:
		return
	if i >= 0 and i < choices.size():
		sel = i
	var id: String = String(choices[sel])
	_close()
	last_result = "used:" + id
	if game != null and game.mera != null:
		game.mera.run_fury_move(id)


## leave without using anything: nothing is spent
func cancel() -> void:
	if not open:
		return
	_close()
	last_result = "cancel"
	Sfx.play("swipe", 0.9, -8.0)


func _close() -> void:
	open = false
	visible = false
	get_tree().paused = false
	if game != null and game.mera != null and game.mera.has_method("resync_input"):
		game.mera.resync_input()


func _origin() -> Vector2:
	return Vector2((ui.size.x - 1920.0) * 0.5, (ui.size.y - 1080.0) * 0.5)


func row_rect(i: int) -> Rect2:
	var o := _origin()
	return Rect2(o.x + ROW_X, o.y + ROW_Y + float(i) * (ROW_H + ROW_GAP), ROW_W, ROW_H)


func cancel_rect() -> Rect2:
	var o := _origin()
	var y := ROW_Y + float(choices.size()) * (ROW_H + ROW_GAP) + 20.0
	return Rect2(o.x + 760.0, o.y + y, 400.0, 70.0)


func _unhandled_input(event: InputEvent) -> void:
	if not open or event.is_echo():
		return
	if Engine.get_process_frames() - opened_at < 2:
		get_viewport().set_input_as_handled()
		return
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			var hit := false
			for i in choices.size():
				if row_rect(i).has_point(event.position):
					confirm(i)
					hit = true
					break
			if not hit and cancel_rect().has_point(event.position):
				cancel()
		get_viewport().set_input_as_handled()
		return
	if not event.is_pressed():
		return
	if event.is_action("up") or event.is_action("left"):
		move(-1)
	elif event.is_action("down") or event.is_action("right"):
		move(1)
	elif event.is_action("btn_a") or event.is_action("ui_accept"):
		confirm()
	elif event.is_action("btn_b") or (event is InputEventKey and event.physical_keycode == KEY_ESCAPE):
		cancel()
	get_viewport().set_input_as_handled()


func _draw_ui() -> void:
	if not open:
		return
	var f := ThemeDB.fallback_font
	var sz := ui.size
	var o := _origin()
	ui.draw_rect(Rect2(Vector2.ZERO, sz), Color(0.03, 0.01, 0.04, 0.78))
	ui.draw_string(f, Vector2(o.x, o.y + 250), "CHOOSE A FURY MOVE", HORIZONTAL_ALIGNMENT_CENTER, 1920, 64, Color(1.0, 0.62, 0.3))
	ui.draw_string(f, Vector2(o.x, o.y + 300), "The game is paused. Nothing is spent until you pick one", HORIZONTAL_ALIGNMENT_CENTER, 1920, 26, Color(0.85, 0.8, 0.85))
	var rage := 0.0
	if game != null and game.mera != null:
		rage = float(game.mera.rage)
	for i in choices.size():
		var info: Array = INFO.get(String(choices[i]), [String(choices[i]).to_upper(), "100 rage", ""])
		var r := row_rect(i)
		var on := i == sel
		if on:
			ui.draw_rect(r.grow(10), Color(1.0, 0.55, 0.2, 0.55))
		ui.draw_rect(r, Color(0.09, 0.05, 0.1))
		_border(r, Color(1.0, 0.7, 0.35) if on else Color(0.5, 0.3, 0.3), 6.0)
		ui.draw_string(f, Vector2(r.position.x + 36, r.position.y + 54), String(info[0]), HORIZONTAL_ALIGNMENT_LEFT, 600, 44, Color(1, 0.9, 0.6) if on else Color(0.9, 0.8, 0.7))
		ui.draw_string(f, Vector2(r.position.x + 36, r.position.y + 92), String(info[2]), HORIZONTAL_ALIGNMENT_LEFT, 780, 24, Color(0.85, 0.85, 0.92))
		ui.draw_string(f, Vector2(r.end.x - 260, r.position.y + 54), String(info[1]), HORIZONTAL_ALIGNMENT_RIGHT, 224, 30, Color(0.6, 1.0, 0.6) if rage >= 100.0 else Color(1.0, 0.45, 0.4))
	var c := cancel_rect()
	ui.draw_rect(c, Color(0.09, 0.05, 0.1))
	_border(c, Color(0.6, 0.6, 0.7), 4.0)
	ui.draw_string(f, Vector2(c.position.x, c.position.y + 46), "CANCEL", HORIZONTAL_ALIGNMENT_CENTER, c.size.x, 32, Color(0.9, 0.9, 0.95))
	ui.draw_string(f, Vector2(o.x, c.end.y + 60.0), Controls.faces("Up / Down: choose     A: use     B: cancel     or tap a move"), HORIZONTAL_ALIGNMENT_CENTER, 1920, 28, Color(0.9, 0.85, 0.8))


func _border(r: Rect2, c: Color, t: float) -> void:
	ui.draw_rect(Rect2(r.position.x, r.position.y, r.size.x, t), c)
	ui.draw_rect(Rect2(r.position.x, r.end.y - t, r.size.x, t), c)
	ui.draw_rect(Rect2(r.position.x, r.position.y, t, r.size.y), c)
	ui.draw_rect(Rect2(r.end.x - t, r.position.y, t, r.size.y), c)
