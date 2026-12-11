extends Node2D
## Playable level (v0.5): one of four large native maps (scripts/game/levels.gd, tools/build_levels.py), Mera with
## every pack + canon animation, enemies, potions, rage spheres, Fury mode, earthquake, HUD, Game Over / Level Clear.
## Rules: docs/GAME_RULES.md. Controls: docs/CONTROLS.md.
##
## Command-line options (after "--"):
##   --size=N  --rage=N  --potions=N  --fury  --no-knight  --debug  --gallery=KEY  --overlay
##   --demo           play the scripted demo input (used for the gameplay capture)
##   --shot=PATH      save a PNG after --wait frames (default 60), then quit
##   --shots=PREFIX   with --demo: save PREFIX_<frame>.png at the frames listed by --at=f1,f2,...
##   --quit=N         quit after N frames
##   --level=N        play level N (1-4) directly
##   --enemy=ID  --cards=a,b  --summon=ID   (v0.6/v0.7 captures: spawn an enemy, hold cards, summon an ally)

const GROUND_Y := 1060.0
const ART := 5
# v0.3.1: the camera is hard-locked horizontally on Mera's feet pivot, with no look-ahead and no smoothing, so turning
# around never shifts the view and fast moves never drift. Vertical stays fixed (the level is one screen tall).
const KNIGHT_GAP := 480.0     # new knights appear this far past the screen edge, ahead of Mera
const POTION_EVERY := 2600.0  # a potion appears on the ground ahead for every 2600 px of new ground
const AmbidexDuel := preload("res://scripts/game/ambidex.gd")
const SoulMazeScene := preload("res://scenes/soul_maze.tscn")

var mera: Mera
var cam: Camera2D
var cam_x := 960.0
var knight: Node2D = null       # one of the Fire Knights (the last spawned, or any living one)
var knights: Array = []         # v0.12.2: up to three Fire Knights at once, on fixed points (see _knight_points)
var blues: Array = []           # v0.4 Blue Knights he calls in
var blues_spawned := 0
var drop_rng := RandomNumberGenerator.new()
var puzzle: Node = null                     # the open chest puzzle (scripts/puzzles), or null. The tree is paused while it is up
var knight_timer := 1.2
var knights_spawned := 0
var shake_amt := 0.0
var shake_t := 0.0
var hud: Node
var crt_fx: CanvasLayer
var world: Node2D
var debug_draw: Node2D
var over := false
var over_t := 0.0
var ambidex_on := false
var ambidex_layer: CanvasLayer = null
var death_x := 0.0
var death_gy := 0.0
var explored_max := 0.0
var explored_min := 0.0
var potion_next_r := POTION_EVERY
var potion_next_l := -POTION_EVERY
var test_mode := false
var frame_n := 0
var shot_path := ""
var open_picker_shot := false
var pause_shot := false
var shots_prefix := ""
var shot_at: Array = []
var wait_frames := 60
var quit_at := -1
var picker_cycle := false
var cli_cards := {}
var demo: Array = []
var _trace := OS.has_environment("MERA_TRACE")   # debug: print Mera's animation changes (demo tuning)
var _trace_k := ""
var defeated := 0
var last_strike: Node2D = null
var knight_calm_until := 0   # demo: frame before which the knight does not swing
var layers: Array = []             # [Sprite2D, scroll, period] parallax layers of the level map
var tile_surfaces: Array = []      # one-way tops: [x0, x1, y]
var pits: Array = []               # the Craftpix maps' real pits [x0, x1]: the floor is gone (levels.json "pits")
var spikes: Array = []             # ... and their spike beds [x0, x1] (levels.json "spikes")
var pit_falls := 0                 # (tests)
var tall := false                  # a tall level (the tunnel map): the camera follows Mera up and down too
var cam_y := 0.0                   # how far the camera is above its usual height (negative = up)
var solid: Dictionary = {}         # the tunnel map's rock: {x0, y0, cell, w, h, rows of "0" open / "1" rock}
var lv_spawns: Array = []          # [[x, y, id], ...] enemies placed in a tall level, created when Mera comes near
var built_surfaces: Array = []     # phase 4: run-time platform tops [x0, x1, y] (Platform.make); surface_under scans them too
var ladders: Array = []            # phase 4: live Ladder nodes
var map_w := 19200.0
var run_mode := false
var stage_n := 1
var run_seed := 1
var lives := 0
var quota := 3
var run_spawned := 0
var run_title := ""
var run_wiped := false
var _clear_saved := false
var cleared_stage := 0
var cleared := false
var quake_t := 0.0           # v0.5 earthquake: time left of the 1 s quake
var chain: Array = []        # R2 lightning: enemies still waiting for their bolt
var chain_t := 0.0
var quake_age := 0.0
var quaked := {}             # enemies already stunned by the current quake
var exit_gate: Node2D
var test_mode_no_exit := false
# v0.6 roster (levels 2-4; scripts/game/roster.gd, monster.gd)
const MONSTER := preload("res://scripts/game/monster.gd")
const DRAGON := preload("res://scripts/game/dragon.gd")
const PERRY_BOSS := preload("res://scripts/game/perry_boss.gd")   # Perry, the boss of Perry's Arena (size is her health)
var mobs: Array = []
var boss: Node2D = null
var boss_spawned := false
var boss_dead := false
var mid_boss: Node2D = null       # the Warlord mid-boss of a Stage 3 level (levels 12 to 18); never game.boss, never locks the exit
var mid_spawned := false          # one mid-boss per visit
var cutscene: Node = null         # the story card that is open (scripts/game/cutscene.gd sets and clears it)
var music_player: AudioStreamPlayer = null     # the level music (a story slideshow mutes it while its own music plays)
var wave_i := 0
var wave_type_i := 0
var trickle_t := 8.0
var spawn_arg := ""
var last_up_bolt: Node2D = null   # v0.9.1 tests
var last_vbeam: Node2D = null
var pulses: Array = []
var behind_spawns: Array = []     # v0.9.1 monsters that came from behind Mera (tests)
# v0.7 allies (scripts/game/allies.gd, ally.gd, ally_card.gd, ally_picker.gd)
const ALLY := preload("res://scripts/game/ally.gd")
const CARD := preload("res://scripts/game/ally_card.gd")
var cards := {}               # ally id -> cards held
var allies_on: Array = []
var summons := 0
var picker: CanvasLayer
var fury_picker: CanvasLayer        # v0.26.14: L2 + R2 with extra Fury moves bought (scripts/game/fury_picker.gd)
var card_nodes: Array = []          # --enemy=ID: one of that enemy ahead of Mera (screenshots)
# v0.8 (S4) impact pass, breakables, secrets, debris (scripts/game/props.gd, prop.gd, debris.gd, hit_stop.gd)
const PROP := preload("res://scripts/game/prop.gd")
const PULSE_FX := preload("res://scripts/game/pulse_wave.gd")   # v0.9.1
const VBEAM := preload("res://scripts/game/vbeam.gd")
var debris: Debris
var props: Array = []
var secrets_found := 0
var strikes_made := 0               # lightning bolts created (tests: last_strike frees itself after about 1 s)
var drops_made: Array = []           # [tier, kind] of every smart drop (tests)
var mark_lock := false
var marker: Node2D


func _ready() -> void:
	var forced_level := false
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--level="):
			Levels.current = clampi(int(a.get_slice("=", 1)) - 1, 0, maxi(Levels.list().size() - 1, 0))
			forced_level = true
	if not test_mode and not forced_level:
		if carry.is_empty():
			_load_run()
	map_w = Levels.map_w()
	_build_background()
	world = Node2D.new()
	world.name = "World"
	add_child(world)
	mera = PerryPlayer.new() if Carry.perry_selected() else Mera.new()     # Stage 3: the title menu's character choice
	mera.name = "Perry" if mera is PerryPlayer else "Mera"
	mera.game = self
	mera.ground_y = GROUND_Y
	mera.position = Vector2(760, GROUND_Y)
	if tall:                                              # the tunnel map starts where its data says (_build_background has run)
		var st: Array = Levels.level()["start"]
		mera.position = Vector2(float(st[0]), float(st[1]))
		mera.ground_y = float(st[1])
	add_child(mera)
	mera.died.connect(_on_died)
	cam = Camera2D.new()
	cam.position = Vector2(cam_x, 540)
	add_child(cam)
	var rig := preload("res://scripts/game/cam_rig.gd").new()   # camera update after Mera has moved this frame
	rig.game = self
	add_child(rig)
	cam.make_current()
	snap_camera()
	debug_draw = Node2D.new()
	debug_draw.z_index = 50
	debug_draw.draw.connect(_draw_debug)
	add_child(debug_draw)
	hud = load("res://scripts/game/hud.gd").new()
	hud.game = self
	add_child(hud)
	crt_fx = load("res://scripts/app/crt_overlay.gd").new()
	add_child(crt_fx)
	picker = load("res://scripts/game/ally_picker.gd").new()
	picker.game = self
	add_child(picker)
	fury_picker = load("res://scripts/game/fury_picker.gd").new()
	fury_picker.game = self
	add_child(fury_picker)
	marker = load("res://scripts/game/mark_slash.gd").new()
	marker.game = self
	add_child(marker)
	HitStop.clear()
	debris = Debris.new()
	debris.game = self
	debris.ground_y = GROUND_Y
	debris.lo_x = Levels.EDGE - 60.0
	debris.hi_x = map_w - Levels.EDGE + 60.0
	world.add_child(debris)
	_place_cards()
	_place_props()
	_parse_args()
	var had_carry := FileAccess.file_exists(Carry.PATH)
	Carry.ensure()
	if not test_mode:
		if carry.is_empty():
			_load_run()
		if had_carry:
			_apply_carry()
		elif not carry.is_empty():
			_apply_run(carry)
			_sync_carry()
		else:
			_sync_carry()
	for c in cli_cards:
		cards[c] = int(cli_cards[c])
	mera.set_size(mera.size, true)
	explored_max = mera.position.x
	explored_min = mera.position.x
	_story_start.call_deferred()


# ---------------------------------------------------------------- the king arc (docs/KING_ARC.md, story_pages.gd)
## cards that play once at the start of a level, and the level's caged prisoner
func _story_start() -> void:
	if test_mode or run_mode or over or not is_inside_tree():
		return
	Prisoner.spawn_for_level(self, Levels.current)
	if Levels.current == 0:
		Cutscene.play(self, StoryPages.INTRO, Callable(), "intro")
	elif Levels.current == Levels.STAGE3_FROM:
		Cutscene.play(self, StoryPages.STAGE3_STEP, Callable(), "stage3_step")
	elif Levels.current == Levels.COURT:
		Cutscene.play(self, StoryPages.KING_INTRO, Callable(), "king_intro")


## a prisoner was freed (prisoner.gd calls this): gold, one broken-object drop, maybe a move, and their advice on a card
func prisoner_freed(pr: Node) -> void:
	var gold: int = int(pr.gold)
	Carry.add_gold(gold)
	break_drop(Vector2(pr.global_position.x, GROUND_Y - 10.0))
	var extra := ""
	if String(pr.give_move) != "" and Carry.give_move(String(pr.give_move)):
		extra = "  +%s" % String(pr.give_move)
	hud.flash("pickup:prisoner freed  +%d gold%s" % [gold, extra])
	Cutscene.play(self, [{"text": [String(pr.lore), String(pr.tip)], "speaker": String(pr.who), "name": String(pr.speaker_name)}], Callable(), "")


func _build_background() -> void:
	if run_mode:
		RunMaps.build(self)
		exit_gate = load("res://scripts/game/exit_gate.gd").new()
		exit_gate.position = Vector2(map_w - Levels.EXIT_PAD, GROUND_Y)
		exit_gate.set("game", self)
		exit_gate.z_index = -5
		add_child(exit_gate)
		return
	var lv := Levels.level()
	RenderingServer.set_default_clear_color(Color8(int(lv["bg"][0]), int(lv["bg"][1]), int(lv["bg"][2])))
	for L in lv["layers"]:
		var sp := Sprite2D.new()
		sp.texture = load(String(L["file"]))
		sp.centered = false
		sp.scale = Vector2(ART, ART)
		sp.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		sp.z_index = int(L["z"])
		sp.position.y = float(L["y"]) + float(Tuning.LAYER_LOWER.get(String(L["file"]), 0.0))
		var period := float(L["period"])
		if period > 0.0:
			sp.texture_repeat = CanvasItem.TEXTURE_REPEAT_ENABLED
			sp.region_enabled = true
			sp.region_rect = Rect2(0, 0, ceilf((1920.0 + period + 2.0 * Levels.pad()) / ART) + 1.0, sp.texture.get_height())
		add_child(sp)
		layers.append([sp, float(L["scroll"]), period])
	exit_gate = load("res://scripts/game/exit_gate.gd").new()
	exit_gate.position = Vector2(map_w - Levels.EXIT_PAD, GROUND_Y)
	exit_gate.set("game", self)
	exit_gate.z_index = -5
	add_child(exit_gate)
	tile_surfaces = lv.get("surfaces", [])
	pits = lv.get("pits", [])
	spikes = lv.get("spikes", [])
	tall = bool(lv.get("tall", false))
	if tall:                                              # the tunnel map: start, exit and enemies are placed in the level data
		lv_spawns = (lv.get("spawns", []) as Array).duplicate()
		solid = lv.get("solid", {})
		var ex: Array = lv["exit"]
		exit_gate.position = Vector2(float(ex[0]), float(ex[1]))
	_build_climbables(lv)
	_start_music(lv)


func _start_music(lv: Dictionary) -> void:
	if test_mode or not lv.has("music"):
		return
	var stream: AudioStream = load(String(lv["music"]))
	if stream == null:
		return
	if stream is AudioStreamOggVorbis:
		stream.loop = true
	var player := AudioStreamPlayer.new()
	player.process_mode = Node.PROCESS_MODE_ALWAYS           # the music keeps playing while a chest puzzle pauses the game
	player.stream = stream
	player.volume_db = -8.0
	music_player = player
	add_child(player)
	player.play()


## parallax: every layer is placed from the (unshaken) camera X, so the whole map shakes together with the camera
func _place_layers() -> void:
	var p := Levels.pad()
	for L in layers:
		var sp: Sprite2D = L[0]
		var s: float = L[1]
		var period: float = L[2]
		if period > 0.0:
			sp.position.x = roundf(cam_x - 960.0 - p - fposmod(cam_x * s, period))
		else:
			sp.position.x = roundf(cam_x * (1.0 - s) - 960.0 - p)


func _parse_args() -> void:
	for a in OS.get_cmdline_user_args():
		var v := a.get_slice("=", 1)
		if a.begins_with("--size="):
			mera.set_size(int(v), true)
		elif a.begins_with("--rage="):
			mera.rage = float(v)
		elif a.begins_with("--potions="):
			mera.potions = int(v)
		elif a == "--fury":
			mera.start_fury()
		elif a.begins_with("--aura-quality="):
			mera.set_aura_quality(int(v))
		elif a == "--no-knight":
			test_mode = true
		elif a == "--debug":
			mera.debug = true
		elif a == "--overlay":
			hud.overlay = true
		elif a.begins_with("--gallery="):
			var ks: Array = AnimLib.keys()
			mera.gallery_dev = true
			mera.gallery_idx = maxi(ks.find(v), 0)
			mera.gallery_toggle()
		elif a.begins_with("--shot="):
			shot_path = v
		elif a.begins_with("--shots="):
			shots_prefix = v
		elif a.begins_with("--at="):
			for f in v.split(","):
				shot_at.append(int(f))
		elif a.begins_with("--wait="):
			wait_frames = int(v)
		elif a.begins_with("--quit="):
			quit_at = int(v)
		elif a.begins_with("--summon="):         # --summon=dancer: that ally comes at once (capture / smoke tests)
			cards[v] = int(cards.get(v, 0)) + 1
			summon_type.call_deferred(v)
		elif a.begins_with("--cards="):          # --cards=priestess,ranger (capture / testing)
			for c in v.split(","):
				if c == "":
					continue
				cards[c] = int(cards.get(c, 0)) + 1
				cli_cards[c] = cards[c]
		elif a == "--open-picker":
			open_picker_shot = true
		elif a == "--picker-cycle":
			picker_cycle = true
		elif a == "--hold=right":
			mera.forced["right"] = true
		elif a == "--pause":
			pause_shot = true
		elif a.begins_with("--x="):
			mera.position.x = float(v)
		elif a.begins_with("--enemy="):
			spawn_arg = v
		elif a == "--demo":
			demo = load("res://scripts/game/demo.gd").STEPS.duplicate()
	if shot_path != "" or picker_cycle or quit_at > 0:
		process_mode = Node.PROCESS_MODE_ALWAYS


# ---------------------------------------------------------------- frame
## Pits and spike beds (levels.json "pits" / "spikes"). A body falls into a pit only when its whole
## visible sprite sits inside the pit's width, and only from the floor (a jump still clears it).
## The fall is straight down and death is instant. A spike bed still costs 1 on touch.
func _hazard_tick() -> void:
	if pits.is_empty() and spikes.is_empty():
		return
	if mera != null and is_instance_valid(mera):
		_try_pit(mera)
	for e in enemies():
		_try_pit(e)
	for a in allies_on:
		if is_instance_valid(a):
			_try_pit(a)
	if mera != null and is_instance_valid(mera) and mera.state not in ["dead", "gallery"] and not mera.flying and not mera.has_meta("pit_fall"):
		var p: Vector2 = mera.global_position
		if p.y >= GROUND_Y - 6.0 and mera.invuln <= 0.0:
			for sp in spikes:
				if p.x > float(sp[0]) + 24.0 and p.x < float(sp[1]) - 24.0:
					mera.take_hit(1, (float(sp[0]) + float(sp[1])) * 0.5)
					break
	for e in enemies():
		if not is_instance_valid(e) or not e.has_method("alive") or not e.alive():
			continue
		if bool(e.get("flyer")) or not bool(e.get("on_ground")) or e.has_meta("pit_fall"):
			continue
		if float(e.get("hazard_cd")) > 0.0:
			continue
		var ex: float = e.global_position.x
		var bed = _span_at(spikes, ex, 16.0)
		if bed != null and e.global_position.y <= GROUND_Y + 8.0:
			e.hazard_cd = 0.7
			e.take_damage(4, (float(bed[0]) + float(bed[1])) * 0.5, "spike")


## the pit whose width fully contains [span.x, span.y], or null. The whole sprite has to be inside.
func pit_holding(span: Vector2):
	var left := span.x
	var right := span.y
	if right - left < 8.0:
		return null
	var best = null
	var best_w := INF
	for pr in pits:
		var x0 := float(pr[0])
		var x1 := float(pr[1])
		var w := x1 - x0
		if left >= x0 and right <= x1 and w < best_w:
			best = pr
			best_w = w
	return best


func _try_pit(body: Node) -> void:
	if body == null or not is_instance_valid(body) or not body.has_method("fall_in_pit"):
		return
	if body.has_meta("pit_fall"):
		return
	if body.get("flying") == true or body.get("flyer") == true:
		return
	var st := String(body.get("state"))
	if st in ["dead", "gallery", "leave", "gone"]:
		return
	if body.global_position.y < GROUND_Y - 14.0:
		return
	if pit_holding(sprite_span_x(body)) == null:
		return
	pit_falls += 1
	body.fall_in_pit()


## straight down from the x where the sprite first fit in the hole. No sideways drift.
func pit_drop(body: Node2D, delta: float) -> void:
	var x := float(body.get_meta("pit_x", body.global_position.x))
	var vy := float(body.get_meta("pit_vy", 40.0)) + 3400.0 * delta
	vy = minf(vy, 2400.0)
	body.set_meta("pit_vy", vy)
	body.global_position = Vector2(x, body.global_position.y + vy * delta)


## world x of the opaque sprite: left, right. Transparent padding does not count.
func sprite_span_x(body: Node2D) -> Vector2:
	if body == null or not is_instance_valid(body):
		return Vector2.ZERO
	if body.get("is_perry") == true and body.get("spr") is Sprite2D:
		var ps: Sprite2D = body.spr
		if ps.texture != null:
			var reg := ps.region_rect if ps.region_enabled else Rect2()
			var local := _opaque_local(ps.texture, reg)
			return _world_x(ps, ps.offset.x + local.x, ps.offset.x + local.y)
	var anim_n = body.get("anim")
	if anim_n is LayeredAnim:
		var bspr: Sprite2D = anim_n.body
		if bspr != null and bspr.texture != null and bspr.visible:
			var reg2 := bspr.region_rect if bspr.region_enabled else Rect2()
			var local2 := _opaque_local(bspr.texture, reg2)
			return _world_x(bspr, local2.x, local2.y)
	var spr2 = body.get("sprite")
	if spr2 is AnimatedSprite2D and spr2.sprite_frames != null and spr2.sprite_frames.has_animation(String(spr2.animation)):
		var tex: Texture2D = spr2.sprite_frames.get_frame_texture(spr2.animation, spr2.frame)
		if tex != null:
			var local3 := _opaque_local(tex, Rect2())
			return _world_x(spr2, spr2.offset.x + local3.x, spr2.offset.x + local3.y)
	if body.has_method("hurt_rect"):
		var hr: Rect2 = body.hurt_rect()
		if hr.size.x > 1.0:
			return Vector2(hr.position.x, hr.end.x)
	return Vector2(body.global_position.x, body.global_position.x)


func _world_x(node: CanvasItem, local_x0: float, local_x1: float) -> Vector2:
	var a := node.get_global_transform() * Vector2(local_x0, 0.0)
	var b := node.get_global_transform() * Vector2(local_x1, 0.0)
	return Vector2(minf(a.x, b.x), maxf(a.x, b.x))


var _opaque_x_cache: Dictionary = {}


## opaque pixel span inside a texture (or a region of it), in drawn-rect pixels: (left, right)
func _opaque_local(tex: Texture2D, region: Rect2) -> Vector2:
	var src: Texture2D = tex
	var reg := region
	if tex is AtlasTexture:
		var at := tex as AtlasTexture
		if at.atlas != null:
			src = at.atlas
			reg = at.region
	var key := "%s|%s" % [src.resource_path if src != null else str(src), reg]
	if _opaque_x_cache.has(key):
		return _opaque_x_cache[key]
	var img: Image = src.get_image() if src != null else null
	var full_w := float(tex.get_width())
	if img == null:
		var empty := Vector2(0.0, full_w)
		_opaque_x_cache[key] = empty
		return empty
	var x0 := 0
	var y0 := 0
	var w := img.get_width()
	var h := img.get_height()
	if reg.size.x > 1.0 and reg.size.y > 1.0:
		x0 = clampi(int(reg.position.x), 0, img.get_width() - 1)
		y0 = clampi(int(reg.position.y), 0, img.get_height() - 1)
		w = mini(int(reg.size.x), img.get_width() - x0)
		h = mini(int(reg.size.y), img.get_height() - y0)
	var left := w
	var right := -1
	var step := 2 if w * h > 180000 else 1
	for y in range(0, h, step):
		var py := y0 + y
		for x in range(0, w, step):
			if img.get_pixel(x0 + x, py).a > 0.12:
				if x < left:
					left = x
				if x + step - 1 > right:
					right = x + step - 1
	if right < 0:
		left = 0
		right = maxi(w - 1, 0)
	var out := Vector2(float(left), float(right + 1))
	_opaque_x_cache[key] = out
	return out


func pit_at(x: float):
	return _span_at(pits, x, 0.0)


func _span_at(spans: Array, x: float, inset: float):
	for s in spans:
		if x > float(s[0]) + inset and x < float(s[1]) - inset:
			return s
	return null


func _physics_process(delta: float) -> void:
	_menu_guard_tick()
	_impact_tick()
	frame_n += 1
	_run_demo()
	mera.ground_y = surface_under(mera.global_position, mera.ground_y)
	_hazard_tick()
	if _trace and (mera.anim.key != _trace_k or (frame_n >= int(OS.get_environment("MERA_TRACE")) and frame_n < int(OS.get_environment("MERA_TRACE")) + 80)):
		_trace_k = mera.anim.key
		print("TRACE %d %s size=%d x=%.0f face=%d rage=%.0f" % [frame_n, _trace_k, mera.size, mera.global_position.x, mera.facing, mera.rage])
	if not test_mode and not mark_lock:
		if run_mode:
			_manage_run()
		elif Roster.LEVELS.has(Levels.current) or Roster.BOSSES.has(Levels.current):
			_manage_roster(delta)
		else:
			_manage_knight(delta)
		_manage_potions()
	if over or cleared:
		over_t += delta
	_quake_tick(delta)
	_lightning_tick(delta)
	debug_draw.queue_redraw()


func _process(_delta: float) -> void:
	if open_picker_shot and frame_n >= 5 and picker != null and not picker.open:
		open_picker_shot = false
		summon_ally()
	if picker_cycle and picker != null:
		if frame_n == 8 and not picker.open:
			summon_ally()
		if picker.open and frame_n > 30 and frame_n < 230 and frame_n % 45 == 0:
			picker.move(1)
		if frame_n == 240 and picker.open:
			picker.close()
			_line_up_cards()
	if pause_shot and frame_n >= 8 and not paused_play:
		pause_shot = false
		toggle_pause()
	if shot_path != "" and frame_n >= wait_frames:
		_save(shot_path)
		get_tree().quit()
		shot_path = ""
	if shots_prefix != "" and frame_n in shot_at:
		_save("%s_%04d.png" % [shots_prefix, frame_n])
		shot_at.erase(frame_n)
	if quit_at > 0 and frame_n >= quit_at:
		get_tree().quit()
	if not test_mode and not over:
		_save_t += _delta
		if _save_t >= 2.0:
			_save_t = 0.0
			if not run_mode:
				_bank(false)


func _save(path: String) -> void:
	var img := get_viewport().get_texture().get_image()
	img.save_png(path)
	print("SHOT ", path, " ", img.get_size())


func _run_demo() -> void:
	while not demo.is_empty() and int(demo[0][0]) <= frame_n:
		var st: Array = demo.pop_front()
		match String(st[1]):
			"press":
				mera.forced[st[2]] = true
			"release":
				mera.forced[st[2]] = false
			"size":
				mera.set_size(int(st[2]))
			"rage":
				mera.rage = float(st[2])
			"potions":
				mera.potions = int(st[2])
			"calm":
				knight_calm_until = int(st[2])
			"spawning":                       # demo: stop/allow automatic knight spawns
				test_mode = not bool(st[2])
			"overlay":
				hud.overlay = bool(st[2])
			"spawn":
				_spawn_knight(signi(int(st[2])))
				knight.position.x = mera.global_position.x + (float(st[2]) if absi(int(st[2])) > 1 else signf(float(st[2])) * 900.0)


## called by cam_rig.gd after all physics this frame: X locked on Mera, independent of her facing
func _follow_camera(delta: float) -> void:
	_clamp_to_map()
	cam_x = mera.global_position.x
	_place_layers()
	var off := Vector2.ZERO
	if shake_t > 0.0:
		shake_t -= delta
		off = Vector2(randf_range(-1, 1), randf_range(-1, 1)) * shake_amt
		if shake_t <= 0.0:
			shake_amt = 0.0
	if tall:
		var want_y := mera.global_position.y - 130.0 - 540.0
		cam_y += (want_y - cam_y) * minf(1.0, 6.0 * delta)
	cam.position = Vector2(roundf(cam_x + off.x), roundf(540 + cam_y + off.y))


## jump the camera onto its target (level start / restart)
func snap_camera() -> void:
	cam_x = mera.global_position.x
	_place_layers()
	cam_y = (mera.global_position.y - 130.0 - 540.0) if tall else 0.0
	cam.position = Vector2(roundf(cam_x), roundf(540 + cam_y))


func camera_x() -> float:
	return cam_x


func shake(amount: float, t: float) -> void:
	shake_amt = maxf(shake_amt, amount)
	shake_t = maxf(shake_t, t)


# ---------------------------------------------------------------- enemies
func enemies() -> Array:
	var out: Array = []
	for k in knights:
		if is_instance_valid(k) and k.alive():
			out.append(k)
	if knight != null and is_instance_valid(knight) and knight.alive() and not out.has(knight):
		out.append(knight)
	for b in blues:
		if is_instance_valid(b) and b.alive():
			out.append(b)
	for e in mobs:
		if is_instance_valid(e) and e.alive():
			out.append(e)
	return out


## v0.8: everything Mera's attacks can hit: live enemies + hittable props near the screen (breakables, levers ...)
func targets() -> Array:
	var out := enemies()
	for p in props:
		if is_instance_valid(p) and p.alive() and absf(p.global_position.x - cam_x) < 1500.0:
			out.append(p)
	return out


## the first breakable a projectile's rect touches (bolts, arrows, enemy shots, dragon bolts)
func prop_at(r: Rect2) -> Node2D:
	for p in props:
		if is_instance_valid(p) and p.alive() and r.intersects(p.hurt_rect()):
			return p
	return null


# ---------------------------------------------------------------- v0.8 props, secrets, smart drops
func _place_props() -> void:
	var cards_by_i := {}
	var lv_cards: Array = Allies.CARDS.get(Levels.current, [])
	for c in card_nodes:
		for i in lv_cards.size():
			if absf(float(lv_cards[i][0]) - c.global_position.x) < 1.0:
				cards_by_i[i] = c
	var doors := {}
	for it in Props.layout(_layout_level(), map_w):
		var pr: Node2D = PROP.new()
		pr.setup(self, String(it[0]), float(it[1]), it[2])
		world.add_child(pr)
		props.append(pr)
		var ex: Dictionary = it[2]
		if ex.has("card") and cards_by_i.has(int(ex["card"])):
			var cd: Node2D = cards_by_i[int(ex["card"])]
			pr.card = cd
			if pr.kind == "ledge":
				cd.base_y = pr.top_y - 40.0            # on the ledge: reached by the crumbling step (or flight, or a big Mera)
			else:
				cd.hidden_by = pr                      # behind the cracked wall / the door
		if pr.kind == "door":
			doors[float(it[1])] = pr
	for pr in props:
		if pr.kind == "lever":
			pr.door = doors.get(float(pr.extra["door_x"]), null)


## a secret wall broke / a door opened: its card can be taken
func reveal_secret(pr: Node2D) -> void:
	secrets_found += 1
	if pr.card != null and is_instance_valid(pr.card):
		pr.card.hidden_by = null
	Sfx.play("sphere", 0.6)
	hud.flash("pickup:secret found!")


## v0.8 one-way platforms (crumbling steps, card ledges): the surface Mera stands on or will land on at `p`
func surface_under(p: Vector2, cur: float) -> float:
	var best := GROUND_Y
	for pr in props:
		if not is_instance_valid(pr) or not pr.has_method("solid") or not pr.solid():
			continue
		var s3: Vector3 = pr.surface()
		if p.x >= s3.x and p.x <= s3.y and p.y <= s3.z + 2.0 and s3.z < best:
			best = s3.z
	for s in tile_surfaces:
		var x0 := float(s[0])
		var x1 := float(s[1])
		var y := float(s[2])
		if p.x >= x0 and p.x <= x1 and p.y <= y + 8.0 and y < best:
			best = y
	for s in built_surfaces:
		if p.x >= float(s[0]) and p.x <= float(s[1]) and p.y <= float(s[2]) + 8.0 and float(s[2]) < best:
			best = float(s[2])
	return best


## phase 4: a one-way plank whose top is at world y `top_y` (callers pick the height; Tuning.PLATFORM_STEP_H is the max rise
## one jump clears). ttl <= 0 is permanent.
func build_platform(center_x: float, top_y: float, width: float = 260.0, ttl: float = 25.0) -> Node2D:
	return load("res://scripts/game/platform.gd").make(self, center_x, top_y, width, ttl)


## phase 4: a ladder at x from bottom_y (larger y) up to top_y
func build_ladder(x: float, bottom_y: float, top_y: float, ttl: float = 25.0) -> Node2D:
	return load("res://scripts/game/ladder.gd").make(self, x, bottom_y, top_y, ttl)


## phase 4: the ladders whose column holds x and whose span holds y
func ladders_at(x: float, y: float) -> Array:
	var out: Array = []
	for l in ladders:
		if is_instance_valid(l) and absf(l.global_position.x - x) <= Tuning.LADDER_GRAB_PX and y >= l.top_y - 6.0 and y <= l.bottom_y + 6.0:
			out.append(l)
	return out


## phase 4: a level's permanent "platforms" [[x0, x1, y]] and "ladders" [[x, bottom_y, top_y]]
func _build_climbables(lv: Dictionary) -> void:
	for p in lv.get("platforms", []):
		build_platform((float(p[0]) + float(p[1])) * 0.5, float(p[2]), float(p[1]) - float(p[0]), 0.0)
	for l in lv.get("ladders", []):
		build_ladder(float(l[0]), float(l[1]), float(l[2]), 0.0)


## v0.8 drop table that favours what Mera is low on (size -> green potion, stamina -> blue potion, rage -> sphere)
func need_weights() -> Dictionary:
	var m := mera
	var size_need := clampf(float(Mera.SIZE_HEAL_MAX - m.size) / 5.0, 0.0, 1.0) * (1.0 if m.potions < 2 else 0.35)
	var st_need := clampf(1.0 - m.stamina / maxf(m.stamina_max, 1.0), 0.0, 1.0)
	var rage_need := 0.0 if m.fury else clampf(1.0 - m.rage / 100.0, 0.0, 1.0) * 0.7
	return {"potion": 0.12 + size_need, "stamina": 0.12 + st_need, "sphere": 0.12 + rage_need}


func _pick(w: Dictionary) -> String:
	var tot := 0.0
	for kk in w:
		tot += float(w[kk])
	var r := drop_rng.randf() * tot
	for kk in w:
		r -= float(w[kk])
		if r <= 0.0:
			return kk
	return w.keys()[0]


func smart_drop(p: Vector2, tier: String) -> Array:
	var out: Array = []
	if drop_rng.randf() > float(Props.DROP_P.get(tier, 1.0)):
		return out
	var w := need_weights()
	if tier == "small":
		w["potion"] = float(w["potion"]) * 0.25        # candles rarely drop a whole potion
	var first := _pick(w)
	out.append(first)
	if tier == "big":
		w.erase(first)
		out.append(_pick(w))
		if drop_rng.randf() < 0.15:
			out.append("stamina_max")
	var off := -50.0 * (out.size() - 1) / 2.0
	for kd in out:
		var pk: Pickup = Pickup.new()
		var v := -1.0
		if kd == "sphere":
			v = 4.0 if tier == "small" else 8.0
		elif kd == "stamina":
			v = 12.0 if tier == "small" else Tuning.STAMINA_POTION
		pk.setup(self, kd, Vector2(p.x + off, GROUND_Y) if kd != "sphere" else p + Vector2(off, 0), v)
		world.add_child.call_deferred(pk)
		drops_made.append([tier, kd])
		off += 50.0
	return out


## an explosive barrel went off at c: fixed damage + launch in a radius (kind "explosion" pierces the Fire Knight's
## block), other props caught in it react (barrels chain, chandeliers drop, breakables break). Mera is not hurt.
func barrel_blast(c: Vector2, src: Node2D) -> void:
	shake(22.0, 0.45)
	HitStop.stop(Tuning.HITSTOP_HEAVY_MS)
	Sfx.play("boom_big", 0.9)
	var b := Blast.new()
	b.setup("explosion", Vector2(c.x, GROUND_Y), 4.0)
	world.add_child(b)
	debris.spark(c, 5.0)
	for e in enemies():
		var ec: Vector2 = e.hurt_rect().get_center()
		if ec.distance_to(c) <= Props.BARREL_R + e.hurt_rect().size.x * 0.4:
			e.take_damage(Props.BARREL_DMG, c.x, "explosion")
	_blast_props(c, Props.BARREL_R, src)


## a failed chest puzzle: the chest explodes. Mera loses 1 (size, or HP for Perry) if she is close; the loot is gone
func chest_blast(c: Vector2) -> void:
	shake(22.0, 0.45)
	HitStop.stop(Tuning.HITSTOP_HEAVY_MS)
	Sfx.play("boom_big", 0.9)
	var b := Blast.new()
	b.setup("explosion", Vector2(c.x, GROUND_Y), 4.0)
	world.add_child(b)
	debris.spark(c, 5.0)
	if mera != null and is_instance_valid(mera) and mera.state != "dead" and mera.hurt_rect().get_center().distance_to(c) <= Tuning.CHEST_BLAST_R:
		mera.take_hit(1, c.x, null)


func _blast_props(c: Vector2, r: float, src: Node2D) -> void:
	for pr in props:
		if pr == src or not is_instance_valid(pr) or not pr.alive():
			continue
		var pc: Vector2 = pr.hurt_rect().get_center()
		var reach := r * (1.8 if pr.kind == "chandelier" else 1.0)
		if absf(pc.x - c.x) <= reach and (pr.kind == "chandelier" or pc.distance_to(c) <= reach):
			pr.blast_hit(Props.BARREL_CHAIN_S)


## R3 / numpad 5 / a tap at 100 rage: freeze the world and mark every enemy on screen (plus the boss). Costs 100. Does not start Fury.
func begin_mark() -> bool:
	if mark_lock or marker == null:
		return false
	var view := Rect2(cam.position.x - 960.0, cam.position.y - 540.0, 1920.0, 1080.0)
	var pool: Array = []
	for e in enemies():
		if e.has_method("hurt_rect") and e.hurt_rect().intersects(view):
			pool.append(e)
	if boss != null and is_instance_valid(boss) and boss.alive() and not pool.has(boss):
		pool.append(boss)
	if pool.is_empty():
		return false
	Controls.clear_gestures()
	marker.open(pool, Controls.prompt_arrows())
	mark_lock = true
	world.process_mode = Node.PROCESS_MODE_DISABLED
	return true


func end_mark() -> void:
	mark_lock = false
	if world:
		world.process_mode = Node.PROCESS_MODE_INHERIT


# ---------------------------------------------------------------- v0.6 roster
## one roster enemy at x (opts: variant, seed)
func spawn_enemy(eid: String, x: float, opts: Dictionary = {}) -> Node2D:
	var e: Node2D = (DRAGON if eid == "dragon" else (PERRY_BOSS if eid == "perry" else Roster.script_for(eid))).new()     # v0.8: the dragon has its own boss script
	opts = opts.duplicate()
	# Stage 2 doubling covers levels 6 to 10 only: Stage 3 enemies (cl_*) carry their final numbers in Roster.DEFS
	opts["stage2"] = not run_mode and Levels.current >= Levels.STAGE2_FROM and Levels.current <= 10
	e.setup(self, eid, clampf(x, Levels.EDGE, map_w - Levels.EDGE), opts)
	e.facing = -1 if x > mera.global_position.x else 1
	world.add_child(e)
	mobs.append(e)
	if e.boss and not bool(opts.get("mid", false)):
		boss = e
		boss_spawned = true
	return e


## the most enemies alive at once on this stage: the sum of every wave size between the first wave and the boss
func _stage_cap() -> int:
	var n := 0
	var i := 0
	var wx := Roster.WAVE_FIRST
	while wx < map_w - Roster.BOSS_AT:
		n += int(Roster.WAVE_SIZES[i % Roster.WAVE_SIZES.size()])
		i += 1
		wx = Roster.WAVE_FIRST + float(i) * Roster.WAVE_EVERY
	return maxi(n, 1)


## waves every WAVE_EVERY px, cycling through the level's list so every enemy type shows up; a trickle when the
## screen stays empty. A boss-only stage (the Dragon's Lair) spawns its boss at the gate and nothing else.
## A boss that shares a stage waits until Mera is near the exit.
func _manage_roster(delta: float) -> void:
	for e in mobs.duplicate():
		if not is_instance_valid(e):
			mobs.erase(e)          # v0.12.2: nothing despawns for distance. Enemies stay until they are beaten.
	if over:
		return
	if spawn_arg != "":
		spawn_enemy(spawn_arg, mera.global_position.x + mera.facing * 700.0)
		spawn_arg = ""
	var list: Array = Roster.LEVELS.get(Levels.current, [])
	var alive := 0
	for e in mobs:
		if is_instance_valid(e) and e.alive():
			alive += 1
	var wx := Roster.WAVE_FIRST + wave_i * Roster.WAVE_EVERY
	if not list.is_empty() and wx < map_w - Roster.BOSS_AT and mera.global_position.x > wx - 900.0:
		var n: int = Roster.WAVE_SIZES[wave_i % Roster.WAVE_SIZES.size()]
		var behind: bool = wave_i in Roster.BEHIND_WAVES.get(Levels.current, [])
		wave_i += 1
		var jf := 0                                   # slots ahead / behind are numbered separately
		for j in n:
			if alive >= _stage_cap():
				break
			if _spawn_next(list, jf, behind):
				behind = false                         # one walker per listed wave comes from behind
			else:
				jf += 1
			alive += 1
	trickle_t -= delta
	if not list.is_empty() and not _waves_done() and alive == 0 and trickle_t <= 0.0:
		_spawn_next(list, 0)
		trickle_t = 8.0
	elif alive > 0:
		trickle_t = maxf(trickle_t, 5.0)
	if tall:
		_tall_spawns()
	if tall and Roster.BOSSES.has(Levels.current) and not boss_spawned:
		var ba: Array = Levels.level().get("boss_at", [])
		if not ba.is_empty() and Vector2(float(ba[0]), float(ba[1])).distance_to(mera.global_position) < 2600.0:
			spawn_enemy(Roster.BOSSES[Levels.current], float(ba[0]), {"floor_y": float(ba[1])})
			Sfx.play("boom_big", 0.6)
	elif Roster.BOSSES.has(Levels.current) and not boss_spawned:
		var boss_only := not Roster.LEVELS.has(Levels.current)
		if boss_only or mera.global_position.x > map_w - Roster.BOSS_AT:
			var bx := map_w - Roster.BOSS_X
			if boss_only:
				bx = minf(mera.global_position.x + 2200.0, bx)
			spawn_enemy(Roster.BOSSES[Levels.current], bx)
			Sfx.play("boom_big", 0.6)
	# Stage 3 (levels 12 to 18): a smaller Warlord blocks the road once Mera is 42 % of the way along
	if not mid_spawned and not run_mode and Levels.current >= Tuning.MID_BOSS_FROM and Levels.current <= Tuning.MID_BOSS_TO \
			and mera.global_position.x > map_w * Tuning.MID_BOSS_AT:
		mid_spawned = true
		var mx := minf(mera.global_position.x + 1500.0, map_w - Levels.EDGE - 600.0)
		mid_boss = spawn_enemy("cl_warlord", mx, {"mid": true})
		shake(10.0, 0.3)
		Sfx.play("boom_big", 0.6)
		hud.flash("pickup:the Warlord's captain bars the road")


## the tunnel map's enemies: each one is created when Mera is within 2600 px sideways and 1800 px up or down of its place
func _tall_spawns() -> void:
	var keep: Array = []
	for sp in lv_spawns:
		if absf(float(sp[0]) - mera.global_position.x) < 2600.0 and absf(float(sp[1]) - mera.global_position.y) < 1800.0:
			spawn_enemy(String(sp[2]), float(sp[0]), {"floor_y": float(sp[1])})
		else:
			keep.append(sp)
	lv_spawns = keep


## the current level's roster list (tests)
func Roster_list() -> Array:
	return Roster.LEVELS.get(Levels.current, [])


## returns true when this one came from behind Mera (v0.9.1: `behind` asks for it; risers never do)
func _spawn_next(list: Array, j: int, behind: bool = false) -> bool:
	if list.is_empty():
		return false
	var eid: String = list[wave_type_i % list.size()]
	wave_type_i += 1
	var riser: bool = Roster.def(eid).has("spawn")
	var back := behind and not riser and String(Roster.def(eid).get("ai", "")) != "turret"   # it has to walk in
	var side := _spawn_side(-mera.facing if back else mera.facing, 960.0 + 200.0)
	back = back and side == -mera.facing    # no room behind (map end): it comes from ahead as before
	var x := cam_x + side * (960.0 + 200.0 + (0 if back else j) * 240.0)
	if riser:                               # risers (skeleton, Death) climb out of the ground on screen
		x = mera.global_position.x + side * (520.0 + j * 200.0)
	var e := spawn_enemy(eid, x)
	if back:
		behind_spawns.append({"id": eid, "x": x, "mera_x": mera.global_position.x, "facing": mera.facing, "level": Levels.current, "node": e})
	return back


## v0.9.4: one drop. sphere / green potion / blue stamina are common; +5 max stamina and +5 max rage are rare.
func enemy_loot_kind(roll: float) -> String:
	var x := clampf(roll, 0.0, 0.999999) * 100.0
	var acc := 0.0
	for row in Tuning.ENEMY_LOOT:
		acc += float(row[1])
		if x < acc:
			return String(row[0])
	return "sphere"


func _spawn_loot(kind: String, p: Vector2, rage_v: float) -> void:
	var po: Pickup = Pickup.new()
	po.setup(self, kind, p, rage_v if kind == "sphere" else -1.0)
	world.add_child.call_deferred(po)


func on_enemy_defeated(e: Node2D) -> void:
	defeated += 1
	mobs.erase(e)
	var p: Vector2 = Vector2(e.global_position.x, GROUND_Y)
	_spawn_loot(enemy_loot_kind(drop_rng.randf()), p + Vector2(0, -10), float(Roster.def(e.id)["rage"]))
	if Allies.DROPS.has(String(e.id)):
		drop_ally_card(String(Allies.DROPS[String(e.id)]), p)
	if e == boss:
		boss_dead = true
		shake(24.0, 0.8)
		Sfx.play("boom_big", 0.5)
		if Roster.FINALE.has(Levels.current):
			_start_finale_victory()
	elif e == mid_boss:                                  # the Warlord mid-boss: gold and one drop, no card, the exit never waited on him
		mid_boss = null
		shake(14.0, 0.5)
		Sfx.play("boom_big", 0.5, -4.0)
		Carry.add_gold(Tuning.MID_BOSS_GOLD)
		hud.flash("pickup:the Warlord's captain falls  +%d gold" % Tuning.MID_BOSS_GOLD)
		break_drop(p + Vector2(0, -10))
	else:
		Sfx.play("boom", 1.8, -10.0)


# ---------------------------------------------------------------- finale victory (the dragon, Perry)
var victory := false
var victory_card := false           # set when the finale card is on screen (hud.gd draws victory_text)
var victory_text: PackedStringArray = PackedStringArray()   # the card's two lines, set by _start_finale_victory
const FINALE_GOLD := 100           # the reward for a stage-ending boss (the dragon, Perry)
const DRAGON_GOLD := FINALE_GOLD   # old name (tests)
const VICTORY_DELAY_S := 2.0      # the corpse falls and bursts before the card shows
const VICTORY_CARD_S := 3.5       # the card holds this long, then the title screen


func _start_dragon_victory() -> void:      # old name (tests)
	_start_finale_victory()


## a FINALE boss is dead: the stage counts as cleared (unlock + clear gold), then the title card, then the title screen
func _start_finale_victory() -> void:
	if victory:
		return
	victory = true
	var who: String = String(Roster.FINALE.get(Levels.current, "the Cavern Dragon"))
	if String(Roster.BOSSES.get(Levels.current, "")) == "dragon":
		victory_text = PackedStringArray(["You Defeated the Cavern Dragon!", "Stage 2: The Island is open"])
	elif Levels.current == Levels.STAGE3_FROM - 1:
		victory_text = PackedStringArray(["You Defeated Perry!", "Stage 3: Changeling is open"])
	elif Levels.current == Levels.THRONE:
		victory_text = PackedStringArray(["You Defeated the Warlord!", "The king's court is open"])
	else:
		victory_text = PackedStringArray(["You Defeated King Nerochilde!", "The mad king is gone"])
	if not run_mode:
		cleared = true                          # the stage counts as cleared (also stops a second payment at the exit)
		over_t = 0.0
		Carry.unlock_through(Levels.current + 1)
		var pay := Carry.record_clear(Levels.current)
		Carry.add_gold(FINALE_GOLD)            # the finale boss pays a bonus
		hud.flash("pickup:%s falls  +%d gold" % [who, pay + FINALE_GOLD])
	var tm := Timer.new()
	tm.one_shot = true
	tm.wait_time = VICTORY_DELAY_S
	var story := _story_for_finale()
	tm.timeout.connect(_show_story_finale.bind(story) if not story.is_empty() else _show_victory_card)
	add_child(tm)
	tm.start()


## Perry's fall and the king's death play as story pages instead of the two-line card
func _story_for_finale() -> Array:
	if Levels.current == Levels.STAGE3_FROM - 1:
		return StoryPages.PERRY_FALLS
	if Levels.current == Levels.COURT:
		return StoryPages.KING_END
	return []


func _show_story_finale(pages: Array) -> void:
	if Levels.current == Levels.STAGE3_FROM - 1:
		Carry.free_perry()                      # his spell breaks: she is free, and starts again from nothing (once)
	var cs: Node = Cutscene.play(self, pages, _to_title, "")
	if cs == null:                              # a menu or another card was open: straight to the title
		_to_title()


func _show_victory_card() -> void:
	victory_card = true
	var layer := CanvasLayer.new()
	layer.layer = 10                               # under the HUD (layer 20), which draws the card text on top
	layer.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(layer)
	var dim := ColorRect.new()
	dim.color = Color(0.0, 0.0, 0.0, 0.72)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	layer.add_child(dim)
	var tm := Timer.new()
	tm.one_shot = true
	tm.wait_time = VICTORY_CARD_S
	tm.process_mode = Node.PROCESS_MODE_ALWAYS
	tm.timeout.connect(_to_title)
	layer.add_child(tm)
	tm.start()
	get_tree().paused = true


func _to_title() -> void:
	var tree := get_tree()
	tree.paused = false
	if not test_mode:
		tree.change_scene_to_file.call_deferred("res://scenes/menu.tscn")


# ---------------------------------------------------------------- v0.7 allies
func _layout_level() -> int:
	if run_mode:
		var cycle := [0, 1, 2, 4]
		return cycle[posmod(stage_n - 1, cycle.size())]
	return Levels.current


func _place_cards() -> void:
	return


func collect_card(c: Node2D) -> void:
	Carry.ensure()
	if Carry.give_card(c.ally_id):
		cards = Carry.cards.duplicate(true)
		Sfx.play("sphere", 0.8)
		hud.flash("pickup:%s card  (%s: summon)" % [Allies.NAMES[c.ally_id], summon_key()])
	else:
		Carry.add_gold(1)
		hud.flash("pickup:card slots full  +1 gold")
	card_nodes.erase(c)
	if not run_mode:
		_bank(false)


func allies() -> Array:
	var out: Array = []
	for a in allies_on:
		if is_instance_valid(a) and a.alive():
			out.append(a)
	return out


## the dancing girl while she is out (not leaving). Enemies come watch instead of swinging into her.
func dancer() -> Node2D:
	for a in allies():
		if a.id == "dancer" and a.state != "leave" and a.state != "dead":
			return a
	return null


## the brawler while she is out (monster.gd: non-boss enemies chase her instead of Mera)
func brawler() -> Node2D:
	for a in allies():
		if a.id == "brawler" and a.alive() and a.state != "leave" and a.state != "dead":
			return a
	return null


## Stage 3 phase 7: a defeated playable-character enemy leaves a card of its own face (always). A full hand does not
## destroy it: the pickup stays on the floor until there is room (pickup.gd)
func drop_ally_card(aid: String, p: Vector2) -> Pickup:
	var pk: Pickup = Pickup.new()
	pk.setup(self, "card", p + Vector2(0, -10))
	pk.set_ally(aid)
	pk.pop(p + Vector2(0, -60), Vector2(p.x, GROUND_Y - 10.0))
	world.add_child.call_deferred(pk)
	return pk


## the ally that draws enemy attention while it is out (the Changeling Knight); monster.gd _prey()
func taunter() -> Node2D:
	for a in allies():
		if a.id == "cl_knight" and a.state != "leave" and a.state != "dead":
			return a
	return null


## card types that can be summoned now (held, and that ally isn't already on the field)
func summonable() -> Array:
	var out: Array = []
	var here := {}
	for a in allies():
		if a.state != "leave":
			here[a.id] = true
	for aid in Allies.IDS:
		if int(cards.get(aid, 0)) > 0 and not here.has(aid):
			out.append(aid)
	return out


## the control that summons an ally, for hint text: Perry uses the right stick, Mera R1
func summon_key() -> String:
	if is_instance_valid(mera) and mera.get("is_perry") == true:
		match Controls.prompt_style():
			"key":
				return "numpad"
			"touch":
				return "a swipe"
			_:
				return "right stick"
	return Controls.button("r1")


## R1 (mera.gd): one type -> summon it; several -> the picker; none -> false (fail cue)
func summon_ally() -> bool:
	var ch := summonable()
	var active := 0
	for a in allies():
		if a.state != "leave":
			active += 1
	if ch.is_empty() or active >= Allies.MAX_ACTIVE:
		return false
	if ch.size() == 1:
		summon_type(ch[0])
	else:
		picker.show_choices(ch)
	return true


func summon_type(aid: String) -> Node2D:
	Carry.ensure()
	if not Carry.take_card(aid):
		return null
	cards = Carry.cards.duplicate(true)
	var a: Node2D = ALLY.new()
	a.setup(self, aid)
	world.add_child(a)
	allies_on.append(a)
	summons += 1
	Sfx.play("heal", 0.8)
	return a


func exit_locked() -> bool:
	if run_mode:
		return defeated < quota or _roster_threat()
	if Roster.BOSSES.has(Levels.current):
		if not Roster.LEVELS.has(Levels.current):    # boss only (the Dragon's Lair has no waves)
			return not boss_dead
		return not _waves_done() or _roster_threat() or not boss_dead   # waves, then the boss near the exit
	if not Roster.LEVELS.has(Levels.current):
		return knights_spawned < Roster.KNIGHT_CAP or _knight_fight_live()
	return not _waves_done() or _roster_threat()


## the scheduled waves have all been placed (the boss, if any, stands in the ground after that)
func _waves_done() -> bool:
	return Roster.WAVE_FIRST + float(wave_i) * Roster.WAVE_EVERY >= map_w - Roster.BOSS_AT


func _roster_threat() -> bool:
	for e in mobs:
		if is_instance_valid(e) and e.alive() and not e.boss:
			return true
	return false


func _knight_fight_live() -> bool:
	for k in knights:
		if is_instance_valid(k) and k.alive():
			return true
	if knight != null and is_instance_valid(knight) and knight.alive():
		return true
	for b in blues:
		if is_instance_valid(b) and b.alive():
			return true
	return false


## tests: the level's fight is over, so the exit may open
func finish_endpoint() -> void:
	if Roster.BOSSES.has(Levels.current) and not Roster.LEVELS.has(Levels.current):
		boss_dead = true
		return
	if not Roster.LEVELS.has(Levels.current):
		knights_spawned = Roster.KNIGHT_CAP
		for k in knights:
			if is_instance_valid(k):
				k.queue_free()
		if knight != null and is_instance_valid(knight):
			knight.queue_free()
		knights.clear()
		knight = null
		blues.clear()
		return
	wave_i = 100
	for e in mobs.duplicate():
		if is_instance_valid(e) and not e.boss:
			e.queue_free()
	mobs = mobs.filter(func(e): return is_instance_valid(e) and e.boss)
	if Roster.BOSSES.has(Levels.current):
		boss_dead = true
		boss_spawned = true                          # a boss that never appeared must not appear after the exit opened


func exit_lock_text() -> String:
	if String(Roster.BOSSES.get(Levels.current, "")) == "dragon":
		return "SLAY THE DRAGON"
	if Levels.current == Levels.STAGE3_FROM - 1:
		return "DEFEAT PERRY"
	if Levels.current == Levels.THRONE:
		return "DEFEAT THE WARLORD"
	if Levels.current == Levels.COURT:
		return "DEFEAT THE KING"
	if Roster.BOSSES.has(Levels.current) and Roster.LEVELS.has(Levels.current):
		if _waves_done() and not _roster_threat():
			return "SLAY THE " + String(Roster.NAMES.get(Roster.BOSSES[Levels.current], "BOSS")).to_upper()
		return "CLEAR THE ROAD"
	if not Roster.LEVELS.has(Levels.current):
		return "SLAY THE KNIGHT"
	return "CLEAR THE ROAD"


func is_last_level() -> bool:
	return Levels.current >= Levels.list().size() - 1


## v0.12.2: the three fixed spots of the cemetery fight, at 25 %, 50 % and 75 % of the walkable map
func _knight_points() -> Array:
	var lo := Levels.EDGE
	var hi := map_w - Levels.EDGE
	var span := hi - lo
	return [lo + span * 0.25, lo + span * 0.50, lo + span * 0.75]


## a Fire Knight at x on a numbered spot. Nothing is freed: up to three knights stand at once.
func _spawn_knight_at(x: float, spot: int) -> void:
	var k: FireKnight = FireKnight.new()
	k.setup(self, "fire")
	k.position = Vector2(x, GROUND_Y)
	k.facing = -1 if x > mera.global_position.x else 1
	k.set_meta("spot", spot)
	world.add_child(k)
	knights.append(k)
	knight = k
	knights_spawned += 1


## demo and tests only (the fight itself never places a knight from the camera): one knight just past the screen edge,
## replacing the previous one
func _spawn_knight(side: int = 0) -> void:
	if side == 0:
		side = mera.facing
	if knight != null and is_instance_valid(knight):
		knights.erase(knight)
		knight.queue_free()
	side = _spawn_side(side, 960.0 + KNIGHT_GAP)
	_spawn_knight_at(clampf(cam_x + side * (960.0 + KNIGHT_GAP), Levels.EDGE, map_w - Levels.EDGE), -1)
	knight.facing = -side


func _spot_has_knight(spot: int) -> bool:
	for k in knights:
		if is_instance_valid(k) and k.alive() and int(k.get_meta("spot", -1)) == spot:
			return true
	return false


## v0.12.2: three knights start on the fixed points. A death refills that same point (after knight_timer) until
## Roster.KNIGHT_CAP have been spawned in total. Nobody despawns for distance.
func _manage_knight(delta: float) -> void:
	for k in knights.duplicate():
		if not is_instance_valid(k) or not k.alive():
			knights.erase(k)
	if knight != null and (not is_instance_valid(knight) or not knight.alive()):
		knight = knights[0] if not knights.is_empty() else null
	for b in blues.duplicate():           # no despawn for distance (Blue Knights stay until beaten)
		if not is_instance_valid(b):
			blues.erase(b)
	if over:
		return
	var pts := _knight_points()
	if knights_spawned == 0:
		for spot in 3:
			_spawn_knight_at(pts[spot], spot)
		return
	if knights_spawned >= Roster.KNIGHT_CAP:
		return
	var open := false
	for spot in 3:
		if not _spot_has_knight(spot):
			open = true
	if not open:
		return
	knight_timer -= delta
	if knight_timer > 0.0:
		return
	for spot in 3:
		if knights_spawned >= Roster.KNIGHT_CAP:
			break
		if not _spot_has_knight(spot):
			_spawn_knight_at(pts[spot], spot)


## a side of the screen that still lies inside the map (near an end, enemies come in from the other side)
func _spawn_side(side: int, dist: float) -> int:
	var x := cam_x + side * dist
	if x < Levels.EDGE or x > map_w - Levels.EDGE:
		return -side
	return side


## invisible walls at both map ends, and cracked walls / closed doors in the level
func _clamp_to_map() -> void:
	var lo := Levels.EDGE
	var hi := map_w - Levels.EDGE
	mera.position.x = clampf(mera.position.x, lo, hi)
	_block_body(mera)
	_wall_body(mera)
	for e in enemies():
		e.position.x = clampf(e.position.x, lo, hi)
		_block_body(e)
		_wall_body(e)
	for a in allies_on:
		if is_instance_valid(a):
			a.position.x = clampf(a.position.x, lo, hi)
			_block_body(a)
			_wall_body(a)
	if not cleared and not over and not test_mode_no_exit and not exit_locked() and mera.position.x >= map_w - Levels.EXIT_PAD - 40.0:
		cleared = true
		over_t = 0.0
		Sfx.play("potion", 0.7)
		if not run_mode:
			Carry.unlock_through(Levels.current + 1)
			var pay := Carry.record_clear(Levels.current)
			hud.flash("pickup:level clear  +%d gold" % pay)
		if run_mode and not _clear_saved:
			cleared_stage = stage_n
			lives += 1
			stage_n += 1
			quota += 1
			_clear_saved = true
			_bank(false, true)


func _line_up_cards() -> void:
	var i := 0
	for c in card_nodes:
		if not is_instance_valid(c):
			continue
		c.hidden_by = null
		c.global_position = Vector2(cam_x - 420.0 + float(i) * 220.0, GROUND_Y - 40.0)
		c.base_y = GROUND_Y - 40.0
		i += 1


## the tunnel map's rock: true when the world point is inside rock (outside the grid counts as rock)
func solid_at(x: float, y: float) -> bool:
	if solid.is_empty():
		return false
	var cell := float(solid["cell"])
	var cx := int(floorf((x - float(solid["x0"])) / cell))
	var cy := int(floorf((y - float(solid["y0"])) / cell))
	if cx < 0 or cy < 0 or cx >= int(solid["w"]) or cy >= int(solid["h"]):
		return true
	return (solid["rows"][cy] as String)[cx] == "1"


func _hits_rock(body: Node2D) -> bool:
	var hr: Rect2 = body.hurt_rect()
	if hr.size.x < 1.0:
		return false
	var l := hr.position.x + 6.0
	var r := hr.end.x - 6.0
	var t := hr.position.y + 6.0
	var b := hr.end.y - 8.0                                   # the feet stand a little inside the floor line
	var m := (t + b) * 0.5
	for p in [Vector2(l, t), Vector2(r, t), Vector2(l, m), Vector2(r, m), Vector2(l, b), Vector2(r, b), Vector2((l + r) * 0.5, t), Vector2((l + r) * 0.5, b)]:
		if solid_at(p.x, p.y):
			return true
	return false


## a body that ends the frame inside rock goes back: first keep the sideways move, then the up/down move, else the last free spot
func _wall_body(body: Node2D) -> void:
	if solid.is_empty() or body == null or not is_instance_valid(body) or not body.has_method("hurt_rect"):
		return
	var cur: Vector2 = body.global_position
	var safe: Vector2 = body.get_meta("_wsafe", cur)
	if not _hits_rock(body):
		body.set_meta("_wsafe", cur)
		return
	for k in 3:
		var t: Vector2 = [Vector2(cur.x, safe.y), Vector2(safe.x, cur.y), safe][k]
		body.global_position = t
		if not _hits_rock(body):
			body.set_meta("_wsafe", t)
			if k != 1:                                             # the up/down part was blocked: head against a ceiling, or the ground
				if "vel" in body:
					body.vel.y = 0.0
				elif "vy" in body:
					body.vy = 0.0
			if k != 0:                                             # the sideways part was blocked: a wall
				if "vel" in body:
					body.vel.x = 0.0
				elif "vx" in body:
					body.vx = 0.0
			return
	body.global_position = safe


func _block_body(body: Node2D) -> void:
	if body == null or not is_instance_valid(body) or not body.has_method("hurt_rect"):
		return
	var prev := float(body.get_meta("_bx", body.global_position.x))
	var hr: Rect2 = body.hurt_rect()
	for pr in props:
		if not is_instance_valid(pr) or not pr.has_method("blocks_path") or not pr.blocks_path():
			continue
		var r: Rect2 = pr.hurt_rect()
		if hr.size.x < 1.0 or hr.size.y < 1.0 or hr.end.y <= r.position.y + 6.0 or hr.position.y >= r.end.y:
			continue
		var to_x := body.global_position.x
		var overlap := hr.intersects(r)
		var sweep_l := minf(hr.position.x, hr.position.x - (to_x - prev))
		var sweep_r := maxf(hr.end.x, hr.end.x - (to_x - prev))
		var crossed := sweep_r >= r.position.x and sweep_l <= r.end.x and absf(to_x - prev) > 0.25
		if not overlap and not crossed:
			continue
		var from_left := prev <= r.get_center().x
		var lead_r := hr.end.x - to_x
		var lead_l := to_x - hr.position.x
		if from_left:
			var nx := r.position.x - lead_r - 0.5
			if to_x > nx:
				body.position.x += nx - to_x
				_kill_x(body, 1)
		else:
			var nx2 := r.end.x + lead_l + 0.5
			if to_x < nx2:
				body.position.x += nx2 - to_x
				_kill_x(body, -1)
		hr = body.hurt_rect()
	body.set_meta("_bx", body.global_position.x)


func _kill_x(body: Node2D, dir: int) -> void:
	if body == mera:
		if (dir > 0 and mera.vel.x > 0.0) or (dir < 0 and mera.vel.x < 0.0):
			mera.vel.x = 0.0
		return
	if body.get("vx") != null:
		var vx := float(body.vx)
		if (dir > 0 and vx > 0.0) or (dir < 0 and vx < 0.0):
			body.vx = 0.0


func _manage_run() -> void:
	for e in mobs.duplicate():
		if not is_instance_valid(e):
			mobs.erase(e)
	if over or cleared or run_spawned >= quota:
		return
	var spacing := (map_w - 2800.0) / float(maxi(quota, 1))
	while run_spawned < quota:
		var x := 1600.0 + float(run_spawned) * spacing
		if mera.global_position.x < x - 1200.0:
			return
		var rng := RandomNumberGenerator.new()
		rng.seed = stage_n * 1000 + run_spawned
		var pool: Array = Roster.RUN_POOL
		spawn_enemy(String(pool[rng.randi() % pool.size()]), x)
		run_spawned += 1


## v0.4: a Blue Knight comes in from off-screen behind Mera (he prefers her back)
func spawn_blue(_from: Node2D = null) -> FireKnight:
	var b: FireKnight = FireKnight.new()
	b.setup(self, "blue")
	var side := _spawn_side(-mera.facing, 960.0 + 160.0)
	b.position = Vector2(clampf(cam_x + side * (960.0 + 160.0), Levels.EDGE, map_w - Levels.EDGE), GROUND_Y)
	b.facing = -side
	world.add_child(b)
	blues.append(b)
	blues_spawned += 1
	return b


func on_knight_defeated(k: Node2D) -> void:
	if k.variant == "blue":
		_blue_defeated(k)
		return
	defeated += 1
	_spawn_loot(enemy_loot_kind(drop_rng.randf()), k.global_position + Vector2(0, -10), 10.0)
	knights.erase(k)
	knight = knights[0] if not knights.is_empty() else null
	knight_timer = 2.0
	Sfx.play("boom", 1.6, -8.0)


## the two independent rolls -> what a Blue Knight drops
func blue_drops(r_stamina: float, r_max: float) -> Array:
	var out: Array = []
	if r_stamina < Tuning.BLUE_STAMINA_P:
		out.append("stamina")
	if r_max < Tuning.BLUE_MAX_P:
		out.append("stamina_max")
	return out


## one roll from the same table as every other enemy. A sphere still grants this knight's small rage value.
func _blue_defeated(k: Node2D) -> void:
	defeated += 1
	blues.erase(k)
	_spawn_loot(enemy_loot_kind(drop_rng.randf()), k.global_position + Vector2(0, -10), float(Tuning.BLUE["rage"]))
	Sfx.play("boom", 2.0, -10.0)


## A chest asks for a puzzle (prop.gd). One of the three is picked from the drop RNG (so a seeded run is deterministic),
## the tree pauses, and `done(won: bool)` is called when the player wins, loses or quits. Returns the host, or null if one is
## already open. `forced` picks a kind ("pipes", "match3", "needle") for tests.
func start_puzzle(done: Callable, forced: String = "") -> Node:
	if puzzle != null and is_instance_valid(puzzle):
		return null
	var kinds: Array = Tuning.PUZZLE_KINDS
	var pick: String = forced if forced != "" else String(kinds[drop_rng.randi() % kinds.size()])
	var seed_v: int = drop_rng.randi()
	var p: Node = load("res://scripts/puzzles/%s.gd" % pick).new()
	puzzle = p
	p.open(self, seed_v, done)
	return p


## v0.12.1: 3-5 coins and 1-3 other items (potion, mana or card) pop out of an opened chest
func chest_contents(p: Vector2) -> void:
	var coins := Tuning.CHEST_COINS[0] + drop_rng.randi() % (Tuning.CHEST_COINS[1] - Tuning.CHEST_COINS[0] + 1)
	var items := Tuning.CHEST_ITEMS[0] + drop_rng.randi() % (Tuning.CHEST_ITEMS[1] - Tuning.CHEST_ITEMS[0] + 1)
	var kinds: Array = []
	for i in coins:
		kinds.append("coin")
	var tot := 0.0
	for kk in Props.CHEST_ITEM_W:
		tot += float(Props.CHEST_ITEM_W[kk])
	for i in items:
		var r := drop_rng.randf() * tot
		var pick := "potion"
		for kk in Props.CHEST_ITEM_W:
			r -= float(Props.CHEST_ITEM_W[kk])
			if r <= 0.0:
				pick = kk
				break
		kinds.append(pick)
	var n := kinds.size()
	for i in n:
		var pk: Pickup = Pickup.new()
		pk.setup(self, String(kinds[i]), p, float(Tuning.CHEST_COIN_GOLD) if kinds[i] == "coin" else -1.0)
		var dest := Vector2(p.x + (float(i) - float(n - 1) / 2.0) * 44.0, GROUND_Y - 10.0)
		pk.pop(p, dest)
		world.add_child.call_deferred(pk)


func _manage_potions() -> void:
	return
	var x := mera.global_position.x
	if x > potion_next_r:
		potion_next_r += POTION_EVERY
		_drop_potion(cam_x + 960.0 + 200.0)
	elif x < potion_next_l:
		potion_next_l -= POTION_EVERY
		_drop_potion(cam_x - 960.0 - 200.0)


func _drop_potion(x: float) -> void:
	if x < Levels.EDGE or x > map_w - Levels.EDGE:
		return
	var n := 0
	for c in world.get_children():
		if c is Pickup and c.kind == "potion":
			n += 1
	if n >= 2:
		return
	var po: Pickup = Pickup.new()
	po.setup(self, "potion", Vector2(x, GROUND_Y))
	world.add_child(po)


func _apply_carry() -> void:
	mera.potions = Carry.potions
	mera.mana_pots = Carry.mana_pots
	mera.stamina_max = Carry.stamina_max
	mera.stamina = clampf(Carry.stamina, 0.0, mera.stamina_max)
	mera.rage_max = Carry.rage_max
	mera.rage = clampf(Carry.rage, 0.0, mera.rage_max)
	cards = Carry.cards.duplicate(true)
	mera.set_size(mini(Carry.size, Carry.scale_cap), true)
	on_potions_changed()


func _sync_carry() -> void:
	if mera == null:
		return
	Carry.push_play({
		"potions": mera.potions,
		"mana_pots": mera.mana_pots,
		"cards": cards,
		"stamina": mera.stamina,
		"stamina_max": mera.stamina_max,
		"rage": mera.rage,
		"rage_max": mera.rage_max,
		"size": mera.size,
	})


## one item from a broken prop. Chances are Tuning.BREAK_DROP_* (40 coin, 30 health potion, 20 mana, 10 card),
## even when the bar and the potion slots are already full. Fury orbs never come from these.
## A card with no ally_id goes through collect(): a full hand gives 1 gold instead.
func break_drop(p: Vector2) -> void:
	Carry.ensure()
	var roll := drop_rng.randf() * (Tuning.BREAK_DROP_COIN + Tuning.BREAK_DROP_POTION + Tuning.BREAK_DROP_MANA + Tuning.BREAK_DROP_CARD)
	var kind := "coin"
	if roll < Tuning.BREAK_DROP_COIN:
		kind = "coin"
	elif roll < Tuning.BREAK_DROP_COIN + Tuning.BREAK_DROP_POTION:
		kind = "potion"
	elif roll < Tuning.BREAK_DROP_COIN + Tuning.BREAK_DROP_POTION + Tuning.BREAK_DROP_MANA:
		kind = "mana"
	else:
		kind = "card"
	var po: Pickup = Pickup.new()
	po.setup(self, kind, Vector2(p.x, GROUND_Y - 10.0))
	if _sliding():
		collect(po)
		po.free()
		return
	world.add_child.call_deferred(po)


func _sliding() -> bool:
	return mera != null and is_instance_valid(mera) and mera.state == "move" and String(mera.mv.get("key", "")) == "slide"


func collect(p: Pickup) -> void:
	Carry.ensure()
	if p.kind == "potion":
		if mera.size < mera.scale_cap():
			mera.set_size(mera.size + 1)
			Sfx.play("heal")
			hud.flash("pickup:+1 size")
		elif Carry.give_potion():
			mera.potions = Carry.potions
			Sfx.play("potion")
			hud.flash("pickup:health potion stored  %d" % mera.potions)
		else:
			Carry.add_gold(1)
			hud.flash("pickup:potion slots full  +1 gold")
	elif p.kind == "mana":
		if mera.stamina < mera.stamina_max - 0.5:
			mera.add_stamina(Tuning.STAMINA_POTION)
			Sfx.play("heal", 1.15)
			hud.flash("pickup:+%d mana" % int(Tuning.STAMINA_POTION))
		elif Carry.give_mana():
			mera.mana_pots = Carry.mana_pots
			Sfx.play("potion", 1.3)
			hud.flash("pickup:mana potion stored  %d" % mera.mana_pots)
		else:
			Carry.add_gold(1)
			hud.flash("pickup:mana slots full  +1 gold")
	elif p.kind == "coin":
		var worth := int(p.value) if p.value >= 1.0 else 1       # chest coins carry Tuning.CHEST_COIN_GOLD, others 1
		Carry.add_gold(worth)
		Sfx.play("potion", 1.2)
		hud.flash("pickup:gold +%d  (%d)" % [worth, Carry.gold])
	elif p.kind == "card":
		var id: String = p.ally_id if p.ally_id != "" else String(Carry.ALLIES[drop_rng.randi() % Carry.ALLIES.size()])
		if Carry.give_card(id):
			cards = Carry.cards.duplicate(true)
			Sfx.play("sphere", 0.8)
			hud.flash("pickup:%s card" % Allies.NAMES[id])
		else:
			Carry.add_gold(1)
			hud.flash("pickup:card slots full  +1 gold")
	elif p.kind == "stamina":
		var amt := p.value if p.value > 0.0 else Tuning.STAMINA_POTION
		mera.add_stamina(amt)
		Sfx.play("potion", 1.3)
		hud.flash("pickup:+%d mana" % int(amt))
	elif p.kind == "stamina_max":
		var before := mera.stamina_max
		mera.add_stamina_max(Tuning.STAMINA_MAX_POTION)
		Sfx.play("potion", 1.6)
		hud.flash("pickup:+5 max mana (%d)" % int(mera.stamina_max) if mera.stamina_max > before else "pickup:max mana is already %d" % int(Tuning.STAMINA_MAX_CAP))
	elif p.kind == "rage_max":
		var before_r := mera.rage_max
		mera.add_rage_max(Tuning.RAGE_MAX_POTION)
		Sfx.play("sphere", 1.3)
		hud.flash("pickup:+5 max rage (%d)" % int(mera.rage_max) if mera.rage_max > before_r else "pickup:max rage is already %d" % int(Tuning.RAGE_MAX_CAP))
	else:
		mera.add_rage(p.value)
		Sfx.play("sphere")
	on_potions_changed()
	_sync_carry()


func on_potions_changed() -> void:
	if hud:
		hud.queue_redraw_all()


func flash_hud(what: String) -> void:
	hud.flash(what)


# ---------------------------------------------------------------- spells
func spawn_bolt(_m: Node, p: Vector2, d: int, s: float, dmg: bool, speed_mult: float = 1.0) -> void:
	var sh := Shot.new()
	sh.setup(self, "bolt", p, d, s, {}, dmg)
	sh.speed_mult = speed_mult
	sh.homing = Carry.owns("homing")
	world.add_child(sh)


## Up+Y: the same bolt, three of them, drawn twice as big. Straight up, and both upward diagonals.
func spawn_bolt_up(_m: Node, p: Vector2, s: float, dmg: bool) -> Node2D:
	var last: Node2D = null
	for aim in [Vector2(-0.7071, -0.7071), Vector2.UP, Vector2(0.7071, -0.7071)]:
		var sh := Shot.new()
		sh.up = true
		sh.aim = aim
		sh.bulk = 2.0
		sh.homing = Carry.owns("homing")
		sh.setup(self, "bolt", p, 1, s, {}, dmg)
		world.add_child(sh)
		last = sh
	last_up_bolt = last
	return last


## v0.9.1 Y Y Y, L2: every enemy within reach is pushed away from Mera (bosses stay put). Knockback only: no damage,
## no rage, no stun; a wind-up in progress is cancelled.
func pulse_wave(m: Mera) -> Array:
	var s := m.shown
	var c := m.global_position + Vector2(0, -30.0 * s)
	var reach := Tuning.PULSE_REACH * s / 2.0
	var pushed: Array = []
	var fx: Node2D = PULSE_FX.new()
	fx.setup(c, reach, s)
	world.add_child(fx)
	shake(5.0 + s, 0.15)
	Sfx.play("barrier", 0.7)
	for e in enemies():
		if not e.alive() or e.get("boss"):
			continue
		var d: Vector2 = e.hurt_rect().get_center() - c
		if absf(d.x) > reach or absf(d.y) > reach:
			continue
		var away := 1.0 if d.x >= 0.0 else -1.0
		var to := clampf(e.position.x + away * Tuning.PULSE_PUSH * s / 2.0, Levels.EDGE, map_w - Levels.EDGE)
		if e.has_method("_to_idle") and String(e.get("state")) in ["tell", "atk"]:
			e._to_idle(0.4)
		var tw: Tween = e.create_tween()
		tw.tween_property(e, "position:x", to, 0.25).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		pushed.append(e)
	pulses.append({"t": frame_n, "pushed": pushed.size(), "reach": reach})
	return pushed


## v0.9.1 Y Y Y, X: vertical anti-air beam from the raised wand
func vertical_beam(m: Mera, p: Vector2) -> Node2D:
	var b: Node2D = VBEAM.new()
	world.add_child(b)
	b.setup(self, p, m.shown)
	last_vbeam = b
	shake(4.0 + m.shown, 0.2)
	Sfx.play("beam", 1.2)
	return b


func spawn_fireball(_m: Node, p: Vector2, d: int, s: float, shot: Dictionary, dmg: bool) -> void:
	var sh := Shot.new()
	sh.homing = Carry.owns("homing")
	sh.setup(self, "fireball", p, d, s, shot, dmg)
	world.add_child(sh)


func explode(p: Vector2, s: float, dmg: bool) -> void:
	var b := Blast.new()
	b.setup("explosion", p, s)
	world.add_child(b)
	shake(10.0 + 3.0 * s, 0.35)            # rear explosion: screen shake on detonation
	Sfx.play("boom")
	if dmg:
		var r := Rect2(p.x - 50.0 * s, p.y - 90.0 * s, 100.0 * s, 90.0 * s)
		for e in targets():
			if r.intersects(e.hurt_rect()):
				mera.deal(e, 3, p.x, "explosion")
		_blast_props(p + Vector2(0, -40.0 * s), 60.0 * s, null)


func call_lightning(m: Mera) -> void:
	var view := Rect2(cam_x - 960.0, cam.position.y - 540.0, 1920.0, 1080.0)
	var list: Array = []
	for e in enemies():
		if e.has_method("hurt_rect") and e.hurt_rect().intersects(view):
			list.append(e)
	list.sort_custom(func(a, b): return a.global_position.x < b.global_position.x)
	chain = list
	chain_t = 0.0
	if chain.is_empty():
		_bolt(m, m.global_position.x + m.facing * 160.0 * m.shown, null)
		return
	_bolt_next(m)


func _lightning_tick(delta: float) -> void:
	if chain.is_empty():
		return
	chain_t -= delta
	if chain_t <= 0.0:
		_bolt_next(mera)


func _bolt_next(m: Mera) -> void:
	while not chain.is_empty():
		var e = chain.pop_front()
		if is_instance_valid(e) and e.alive() and e.has_method("hurt_rect"):
			_bolt(m, e.global_position.x, e)
			chain_t = Tuning.LIGHTNING_CHAIN_S
			return
	chain_t = 0.0


func _bolt(m: Mera, x: float, victim: Node) -> void:
	var s := m.shown
	x = clampf(x, cam_x - 900.0, cam_x + 900.0)
	var b := Strike.new()
	world.add_child(b)
	b.setup(self, Vector2(x, GROUND_Y), s)
	last_strike = b
	strikes_made += 1
	var e2 := Blast.new()
	e2.setup("electro", Vector2(x, GROUND_Y), s)
	world.add_child(e2)
	shake(8.0 + 2.0 * s, 0.3)
	Sfx.play("thunder")
	if victim != null:
		m.deal(victim, 3, x, "lightning")
		return
	var top := cam.position.y - 540.0 - Strike.MARGIN
	var r := Rect2(x - 40.0 * s, top, 80.0 * s, GROUND_Y + 10.0 - top)
	for e in targets():
		if r.intersects(e.hurt_rect()):
			m.deal(e, 3, x, "lightning")


func hit_spark(p: Vector2, s: float) -> void:
	var b := Blast.new()
	b.setup("spark", p, s)
	world.add_child(b)
	if debris:
		debris.spark(p, s)


## v0.8 parry: a white-gold flash ring + sparks where the blow was turned aside
func parry_fx(p: Vector2, s: float) -> void:
	shake(7.0, 0.12)
	if debris:
		debris.spark(p, s * 2.0)
		debris.spark(p, s * 1.2)
	var b := Blast.new()
	b.setup("spark", p, s * 1.8)
	b.modulate = Color(1.6, 1.5, 1.0)
	world.add_child(b)
	hud.flash("parry")


# ---------------------------------------------------------------- v0.5 earthquake
## Down+Y while crouching: the ground shakes for QUAKE_S (very fast, violent shake of the whole map). Every enemy
## touching the ground at any moment of the quake is stunned until QUAKE_STUN_S after the quake started.
func earthquake() -> void:
	quake_t = Tuning.QUAKE_S
	quake_age = 0.0
	quaked = {}
	for pr in props:                        # v0.8: the quake shakes every chandelier on screen loose
		if is_instance_valid(pr) and pr.kind == "chandelier" and pr.alive() and absf(pr.global_position.x - cam_x) < 1100.0:
			pr.blast_hit(0.0)
	Sfx.play("boom_big", 0.5, 4.0)
	Sfx.play("thunder", 0.4, 2.0)


# ---------------------------------------------------------------- v0.8 SUPER EARTHQUAKE
var impact_t := 0.0             # impact frame time left (real time, counted per physics tick)
var super_on := false           # the running quake is the super one
var super_count := 0
var impact_layer: CanvasLayer
var impact_rect: ColorRect


## Down+Y crouching with a full meter (outside Fury): impact frame, then a 2 s super quake
func super_earthquake() -> void:
	super_count += 1
	impact_t = Tuning.IMPACT_FRAME_S
	HitStop.impact(Tuning.IMPACT_FRAME_S * 1000.0)
	_impact_show(true, 1.0)
	Sfx.play("thunder", 0.5, 6.0)
	Sfx.play("boom_big", 0.4, 6.0)


var impact_rumble_amp := Tuning.PERRY_HEAVY_QUAKE_SHAKE   # set by heavy_slam: the rumble that follows Perry's impact frame
var impact_rumble_s := Tuning.PERRY_HEAVY_QUAKE_S
var slam_count := 0                                          # Perry impact frames played (chop, jump crash, earthquake), for the tests
var impact_quake_only := false  # the running impact frame is Perry's overhead chop: a camera rumble follows it, not the super quake


## Perry's heavy overhead chop lands: the black and white impact frame (110 ms, as the original), then a 1 s rumble
func heavy_slam(rumble_amp: float = Tuning.PERRY_HEAVY_QUAKE_SHAKE, rumble_s: float = Tuning.PERRY_HEAVY_QUAKE_S) -> void:
	impact_t = Tuning.PERRY_HEAVY_BW_MS / 1000.0
	impact_quake_only = true
	impact_rumble_amp = rumble_amp
	impact_rumble_s = rumble_s
	slam_count += 1
	HitStop.impact(Tuning.PERRY_HEAVY_BW_MS)
	_impact_show(true, 1.0)
	Sfx.play("boom_big", 0.6, 6.0)


func _impact_show(on: bool, inv: float) -> void:
	if impact_layer == null:
		impact_layer = CanvasLayer.new()
		impact_layer.layer = 60
		impact_rect = ColorRect.new()
		impact_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
		impact_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var mat := ShaderMaterial.new()
		mat.shader = load("res://shaders/impact_frame.gdshader")
		impact_rect.material = mat
		impact_layer.add_child(impact_rect)
		add_child(impact_layer)
	impact_layer.visible = on
	(impact_rect.material as ShaderMaterial).set_shader_parameter("invert", inv)


func _impact_tick() -> void:
	if impact_t <= 0.0:
		return
	impact_t -= 1.0 / float(Engine.physics_ticks_per_second)
	if impact_t <= Tuning.IMPACT_FRAME_S * 0.4:
		_impact_show(true, 0.0)              # second beat: plain black/white
	if impact_t <= 0.0:
		impact_t = 0.0
		_impact_show(false, 0.0)
		if impact_quake_only:
			impact_quake_only = false
			shake(impact_rumble_amp, impact_rumble_s)      # the rumble (1 s for the chop, 1.5 s for the earthquake: its aftershake) ...
			earthquake()                                                             # ... and a real earthquake: grounded enemies on screen are stunned
		else:
			_super_quake_go()


func _super_quake_go() -> void:
	quake_t = Tuning.SUPER_QUAKE_S
	quake_age = 0.0
	quaked = {}
	super_on = true
	shake(Tuning.SUPER_QUAKE_SHAKE, 0.3)
	Sfx.play("boom_big", 0.45, 8.0)
	Sfx.play("thunder", 0.35, 6.0)
	for e in enemies():                     # flat damage to every enemy, the dragon's size pool included
		if is_instance_valid(e) and e.alive():
			e.take_damage(Tuning.SUPER_QUAKE_DMG, mera.global_position.x, "quake")
	for pr in props:                        # every ground breakable near the screen is destroyed (barrels chain)
		if not is_instance_valid(pr) or not pr.alive() or absf(pr.global_position.x - cam_x) > Tuning.SUPER_QUAKE_REACH:
			continue
		if pr.kind == "chandelier":
			pr.blast_hit(0.0)
		elif pr.kind != "lever":
			pr.take_damage(999, pr.global_position.x + randf_range(-40.0, 40.0), "explosion")


func _quake_tick(delta: float) -> void:
	if quake_t <= 0.0:
		return
	quake_t -= delta
	quake_age += delta
	shake(Tuning.SUPER_QUAKE_SHAKE if super_on else Tuning.QUAKE_SHAKE, 0.05)
	var stun_total := Tuning.SUPER_QUAKE_STUN_S if super_on else Tuning.QUAKE_STUN_S
	if quake_t <= 0.0:
		super_on = false
	if int(quake_age * 60.0) % (3 if super_on else 6) == 0:
		for i in (4 if super_on else 2):    # dust bursting out of the ground across the screen (visual only)
			var b := Blast.new()
			b.setup("explosion", Vector2(cam_x + randf_range(-960.0, 960.0), GROUND_Y + 6.0), randf_range(1.5, 2.6))
			b.modulate = Color(0.75, 0.62, 0.5, 0.8)
			world.add_child(b)
	for e in enemies():
		if quaked.has(e) or not is_instance_valid(e):
			continue
		if e.on_ground and e.has_method("stun"):
			quaked[e] = true
			e.stun(stun_total - quake_age)


# ---------------------------------------------------------------- game over / input
func _on_died() -> void:
	if over or ambidex_on:
		return
	death_x = mera.global_position.x
	death_gy = mera.ground_y
	if test_mode or DisplayServer.get_name() == "headless" or not Carry.has_respawn():
		_death_bank()
		return
	_open_ambidex()


func _death_bank() -> void:
	over = true
	over_t = 0.0
	if run_mode:
		if lives > 0:
			lives -= 1
		_bank(true, true)
		return
	_bank(true)


func _open_ambidex() -> void:
	if ambidex_on:
		return
	ambidex_on = true
	HitStop.clear()
	if music_player:
		music_player.stop()
		music_player.process_mode = Node.PROCESS_MODE_DISABLED
	var tree := get_tree()
	if tree:
		tree.paused = true
	var layer := CanvasLayer.new()
	layer.layer = 25
	layer.process_mode = Node.PROCESS_MODE_ALWAYS
	if randi() % 2 == 0:
		var duel := AmbidexDuel.new()
		duel.as_perry = mera.get("is_perry") == true
		duel.process_mode = Node.PROCESS_MODE_ALWAYS
		duel.finished.connect(_on_ambidex_finished)
		layer.add_child(duel)
	else:
		var maze = SoulMazeScene.instantiate()
		maze.embedded = true
		maze.process_mode = Node.PROCESS_MODE_ALWAYS
		maze.finished.connect(_on_ambidex_finished)
		layer.add_child(maze)
	ambidex_layer = layer
	add_child(layer)


func _close_ambidex() -> void:
	ambidex_on = false
	if ambidex_layer != null and is_instance_valid(ambidex_layer):
		ambidex_layer.queue_free()
	ambidex_layer = null
	var tree := get_tree()
	if tree:
		tree.paused = false


func _respawn_here() -> void:
	over = false
	over_t = 0.0
	HitStop.clear()
	if mera and mera.has_method("revive_here"):
		mera.revive_here(death_x, death_gy)


func _on_ambidex_finished(won: bool) -> void:
	_close_ambidex()
	if won:
		if music_player:
			music_player.process_mode = Node.PROCESS_MODE_ALWAYS
			if not music_player.playing:
				music_player.play()
		_respawn_here()
		return
	over = true
	to_menu()


var restart_requests := 0       # tests


static var carry: Dictionary = {}   # the run. Never wiped by death or the level select.
const RUN_PATH := "user://mera_run.json"
var _save_t := 0.0


## potions, cards, size, both meters and both max upgrades.
func _pack_run() -> Dictionary:
	return {
		"potions": mera.potions,
		"stamina": mera.stamina,
		"stamina_max": mera.stamina_max,
		"rage": mera.rage,
		"rage_max": mera.rage_max,
		"size": mera.size,
		"cards": cards.duplicate(true),
		"stage": stage_n,
		"lives": lives,
		"quota": quota,
		"seed": run_seed,
	}


func _apply_run(bag: Dictionary) -> void:
	mera.potions = int(bag.get("potions", mera.potions))
	mera.stamina_max = float(bag.get("stamina_max", mera.stamina_max))
	mera.stamina = clampf(float(bag.get("stamina", mera.stamina)), 0.0, mera.stamina_max)
	mera.rage_max = float(bag.get("rage_max", mera.rage_max))
	mera.rage = clampf(float(bag.get("rage", mera.rage)), 0.0, mera.rage_max)
	var saved_cards: Dictionary = bag.get("cards", {})
	var clean := {}
	for k in saved_cards:
		clean[String(k)] = int(saved_cards[k])
	cards = clean
	if bag.has("stage"):
		stage_n = maxi(int(bag["stage"]), 1)
		lives = maxi(int(bag.get("lives", 0)), 0)
		quota = maxi(int(bag.get("quota", Roster.RUN_START)), Roster.RUN_START)
	mera.set_size(int(bag.get("size", mera.size)), true)
	on_potions_changed()


func _bank(reset_size: bool, checkpoint := false) -> void:
	if test_mode or mera == null or run_wiped:
		return
	if run_mode and not checkpoint:
		return
	var bag := _pack_run()
	if reset_size:
		bag["size"] = 2
		mera.size = 2
	carry = bag
	var f := FileAccess.open(RUN_PATH, FileAccess.WRITE)
	if f:
		f.store_string(JSON.stringify(bag))
	_sync_carry()


func _load_run() -> void:
	if not FileAccess.file_exists(RUN_PATH):
		return
	var f := FileAccess.open(RUN_PATH, FileAccess.READ)
	if f == null:
		return
	var data = JSON.parse_string(f.get_as_text())
	if data is Dictionary and not data.is_empty():
		carry = data


func held_run() -> Dictionary:
	return carry


func drop_run() -> void:
	carry = {}


func death_bag() -> Dictionary:
	var bag := _pack_run()
	bag["size"] = 2
	return bag


func _wipe_run() -> void:
	run_wiped = true
	carry = {}
	var abs_path := ProjectSettings.globalize_path(RUN_PATH)
	if FileAccess.file_exists(abs_path):
		DirAccess.remove_absolute(abs_path)


func restart() -> void:
	if run_wiped:
		to_menu()
		return
	if not run_mode:
		_bank(over)                             # only a death sends her back to size 2; a restart from the pause menu keeps her size
	restart_requests += 1
	HitStop.clear()
	AnimLib.set_fury(false)
	Sfx.fury = false
	paused_play = false
	var tree := get_tree()
	if tree == null or tree.current_scene == null:      # headless tests add the game under root by hand: nothing to reload
		return
	tree.paused = false
	tree.reload_current_scene.call_deferred()


func to_menu() -> void:
	if run_wiped:
		carry = {}
	elif not run_mode:
		_bank(over and not cleared)
	HitStop.clear()
	AnimLib.set_fury(false)
	Sfx.fury = false
	paused_play = false
	var tree := get_tree()
	if tree == null:
		return
	tree.paused = false
	tree.change_scene_to_file.call_deferred("res://scenes/menu.tscn")


func next_level() -> void:
	if not run_mode:
		_bank(false)
		if is_last_level():
			to_menu()
			return
		Levels.current += 1
	restart_requests += 1
	HitStop.clear()
	AnimLib.set_fury(false)
	Sfx.fury = false
	if get_tree().current_scene == null:
		return
	get_tree().reload_current_scene()


var _menu_pending := {}   # joypad Start/Select waiting out the trigger-collision guard (Controls.GUARD_FRAMES)


func _menu_guard_tick() -> void:
	if _menu_pending.is_empty():
		return
	var f: int = _menu_pending["f"]
	if Engine.get_physics_frames() - f < Controls.GUARD_FRAMES:
		return
	var a: String = _menu_pending["a"]
	_menu_pending = {}
	if Controls.trigger_near(f):
		menu_guard_drops += 1
		return
	_menu_action(a)


var menu_guard_drops := 0
var paused_play := false          # v0.9.1: Start freezes gameplay (the controls overlay stays up)


func toggle_pause() -> void:
	if picker != null and picker.open:
		return
	if fury_picker != null and fury_picker.open:
		return
	if puzzle != null and is_instance_valid(puzzle):
		return                                      # a chest puzzle owns the pause
	if over or cleared:
		return
	paused_play = not paused_play
	if hud:
		hud.pause_sel = 0
		if hud.pause_controls:
			hud.pause_controls = false
			hud.overlay = false
	get_tree().paused = paused_play
	Controls.clear_gestures()                        # a stick flick made during the pause must not fire when play resumes


func _menu_action(a: String) -> void:
	if a == "start":
		if over and over_t > 1.0:
			restart()
		else:
			toggle_pause()
	elif a == "select" and not over:
		pass


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventJoypadButton and (event.is_action_pressed("start") or event.is_action_pressed("select")) \
			and not cleared and not (over and over_t > 1.0 and event.is_action_pressed("start")):
		if not Controls.trigger_near(Engine.get_physics_frames()):
			_menu_pending = {"a": "start" if event.is_action_pressed("start") else "select", "f": Engine.get_physics_frames()}
		else:
			menu_guard_drops += 1
		return
	if victory:
		return                                      # the dragon card runs by itself and returns to the title
	if (over or cleared) and over_t > 1.0 and event.is_action_pressed("btn_b") and not event.is_echo():
		to_menu()
		return
	if cleared and over_t > 1.0 and (event.is_action_pressed("btn_a") or event.is_action_pressed("start")) and not event.is_echo():
		next_level()
		return
	if over and not cleared and over_t > 1.0 and event.is_action_pressed("btn_a") and not event.is_echo():
		restart()                                   # v0.8: A (Z key) restarts too, like Start
		return
	if event.is_action_pressed("start") and not event.is_echo():
		if over and over_t > 1.0:
			restart()
		else:
			toggle_pause()
	elif event.is_action_pressed("debug") and not event.is_echo():
		mera.debug = not mera.debug
	elif event.is_action_pressed("size_up") and mera.debug and not event.is_echo():
		mera.set_size(mera.size + 1)
	elif event.is_action_pressed("size_down") and mera.debug and not event.is_echo():
		mera.set_size(mera.size - 1)
	elif event is InputEventKey and event.pressed and not event.echo:
		match event.physical_keycode:
			KEY_F11:
				var w := get_window()
				w.mode = Window.MODE_WINDOWED if w.mode == Window.MODE_FULLSCREEN else Window.MODE_FULLSCREEN
			KEY_ESCAPE:
				if get_window().mode == Window.MODE_FULLSCREEN:
					get_window().mode = Window.MODE_WINDOWED
				else:
					get_tree().quit()


func _draw_debug() -> void:
	if not mera.debug:
		return
	var o := Vector2.ZERO
	debug_draw.draw_rect(mera.hurt_rect(), Color(0.2, 0.8, 1.0, 0.9), false, 2.0)
	var h := mera.hit_rect()
	if h.size != Vector2.ZERO:
		debug_draw.draw_rect(h, Color(1, 0.2, 0.2, 0.9), false, 3.0)
	for e in enemies():
		debug_draw.draw_rect(e.hurt_rect(), Color(0.2, 0.8, 1.0, 0.9), false, 2.0)
		var ar: Rect2 = e.attack_rect()
		if ar.size != Vector2.ZERO:
			debug_draw.draw_rect(ar, Color(1, 0.5, 0.1, 0.9), false, 3.0)
	debug_draw.draw_line(Vector2(cam_x, 0) + o, Vector2(cam_x, 1080), Color(1, 1, 0, 0.3), 2.0)


func _exit_tree() -> void:
	if paused_play and is_inside_tree():
		paused_play = false
		get_tree().paused = false
	SegStrip.drain.call_deferred()


## v0.9.1 projectile rules: a timed basic attack reflects foe shots; a player shot and a foe shot both explode;
## beams (the combo beam and the vertical beam) destroy foe shots. Called after Mera's hitboxes update.
func resolve_projectiles() -> void:
	if world == null or mera == null:
		return
	var foes: Array = []
	var friends: Array = []
	for n in world.get_children():
		if not is_instance_valid(n):
			continue
		if n is Shot and not n.done:
			friends.append(n)
		elif _live_foe_shot(n):
			foes.append(n)
	var beams: Array[Rect2] = []
	var br: Rect2 = mera.beam_world_rect()
	if br.size != Vector2.ZERO:
		beams.append(br)
	if last_vbeam != null and is_instance_valid(last_vbeam):
		var cr: Rect2 = last_vbeam.column()
		if cr.size.y > 8.0:
			beams.append(cr)
	var swinging := mera.swing_parry_open()
	var sword := mera.hit_rect() if swinging else Rect2()
	for f in foes:
		if not is_instance_valid(f) or not _live_foe_shot(f):
			continue
		var fr: Rect2 = f.rect()
		if swinging and sword.size != Vector2.ZERO and sword.intersects(fr):
			f.deflect()
			mera.swing_parries += 1
			parry_fx(fr.get_center(), mera.shown)
			continue
		var beamed := false
		for b in beams:
			if b.intersects(fr):
				_pop_foe(f)
				beamed = true
				break
		if beamed:
			continue
		for p in friends:
			if not is_instance_valid(p) or p.done:
				continue
			if p.hit_rect().intersects(fr):
				p.burst()
				_pop_foe(f)
				break


func _live_foe_shot(n: Node) -> bool:
	if not is_instance_valid(n) or not n.has_method("rect") or not n.has_method("deflect"):
		return false
	if n.get("deflected") == true or n.get("done") == true:
		return false
	var path := ""
	if n.get_script() != null:
		path = str(n.get_script().resource_path)
	return path.ends_with("enemy_shot.gd") or path.ends_with("dragon_bolt.gd")


func _pop_foe(n: Node) -> void:
	if is_instance_valid(n) and n.has_method("pop_clash"):
		n.pop_clash()
