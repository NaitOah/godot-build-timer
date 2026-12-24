extends Control

# Whole percentages make the boundaries explicit. Only 100% is complete.
const STARTS := [0, 34, 67, 100]
const TITLES := ["Groundwork", "Structure", "Roof", "Complete"]
const SECONDS := 10.0
const OPTIONAL := "res://Riverside/Scenes2D/CourtyardCottage.tscn"
const INK := Color("#102d30")
const PAPER := Color("#fff4d9")
const GOLD := Color("#ffc774")
const SOFT := Color("#b7d4c9")

var percent := -1
var stage := 0
var elapsed := 0.0
var playing := true
var site: Node2D
var slider := HSlider.new()
var play: Button
var reset: Button
var title: Label
var meter: Label
var counter: Label
var stops: Array[Button] = []

func _ready() -> void:
    # A runtime lookup keeps this project runnable without the optional folder.
    var packed: PackedScene
    if ResourceLoader.exists(OPTIONAL, "PackedScene"):
        packed = load(OPTIONAL)
    if packed:
        site = packed.instantiate()
        site.scale = Vector2.ONE * 0.59
        site.position = Vector2(305, 404)
    else:
        site = preload("res://Sketch.gd").new()
        site.position = Vector2(305, 404)
    _make_controls("COTTAGE SCENE" if packed else "VECTOR SKETCH")
    _display(0)
    add_child(site)
    slider.grab_focus()

func _process(delta: float) -> void:
    if playing:
        elapsed = minf(elapsed + delta, SECONDS)
        # Compensate for tiny rounding errors when frame deltas sum to a boundary.
        _display(floori(100.0 * elapsed / SECONDS + 1e-8))
        if percent == 100:
            _set_playing(false)

func _display(value: int) -> void:
    if value == percent:
        return
    percent = value
    meter.text = "%d%%" % percent
    # Updating the slider silently keeps automatic playback from pausing itself.
    slider.set_value_no_signal(percent)
    var next := STARTS.bsearch(percent, false)
    if next == stage:
        return
    stage = next
    site.set("stage", stage)
    title.text = TITLES[stage - 1]
    counter.text = "STAGE   0%d   /   04" % stage
    for i in stops.size():
        stops[i].set_pressed_no_signal(i + 1 == stage)

func _seek(value: float) -> void:
    elapsed = value * SECONDS / 100.0
    _display(roundi(value))
    _set_playing(false)

func _toggle() -> void:
    if percent == 100:
        _seek(0)
    _set_playing(not playing)

func _set_playing(active: bool) -> void:
    playing = active
    play.text = "Pause" if active else ("Replay" if percent == 100 else "Play")

func _make_controls(mode: String) -> void:
    _label("Build Timer", 54, 20, 400, 32, PAPER)
    _label("GODOT 4    /    2D", 808, 20, 258, 16, SOFT, true)
    _label(mode, 54, 110, 260, 15, GOLD)
    _label("Drag the slider or jump to a stage.", 54, 598, 500, 18, SOFT)
    counter = _label("", 642, 128, 364, 16, GOLD)
    title = _label("", 640, 178, 396, 48, PAPER)
    _label("Stage starts", 642, 247, 250, 17, SOFT)
    for i in STARTS.size():
        var b := _button("%d%%" % STARTS[i], 642 + i * 98, 305, 88)
        b.toggle_mode = true
        b.pressed.connect(b.set_pressed_no_signal.bind(true))
        b.pressed.connect(_seek.bind(STARTS[i]))
        stops.append(b)
    _label("Progress", 642, 394, 220, 18, SOFT)
    meter = _label("", 866, 394, 158, 33, PAPER, true)
    slider.position = Vector2(642, 457)
    slider.size = Vector2(382, 44)
    slider.max_value = 100
    slider.step = 1
    slider.add_theme_stylebox_override("slider", _style(Color("#36575a"), 5))
    for key in ["grabber_area", "grabber_area_highlight"]:
        slider.add_theme_stylebox_override(key, _style(GOLD, 5))
    slider.value_changed.connect(_seek)
    slider.drag_started.connect(_set_playing.bind(false))
    add_child(slider)
    play = _button("Pause", 642, 542, 223, true)
    play.pressed.connect(_toggle)
    reset = _button("Reset", 878, 542, 146)
    reset.pressed.connect(_seek.bind(0))

func _label(value: String, x: int, y: int, w: int, px: int, color: Color, right := false) -> Label:
    var item := Label.new()
    item.text = value
    item.position = Vector2(x, y)
    item.size = Vector2(w, 56)
    item.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
    item.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT if right else HORIZONTAL_ALIGNMENT_LEFT
    item.add_theme_font_size_override("font_size", px)
    item.add_theme_color_override("font_color", color)
    item.mouse_filter = Control.MOUSE_FILTER_IGNORE
    add_child(item)
    return item

func _style(color: Color, padding := 0) -> StyleBoxFlat:
    var style := StyleBoxFlat.new()
    style.bg_color = color
    style.set_corner_radius_all(9)
    style.set_content_margin_all(padding)
    return style

func _button(value: String, x: int, y: int, w: int, primary := false) -> Button:
    var b := Button.new()
    b.text = value
    b.position = Vector2(x, y)
    b.size = Vector2(w, 54)
    b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
    b.add_theme_font_size_override("font_size", 19 if w > 100 else 17)
    b.add_theme_stylebox_override("normal", _style(GOLD if primary else Color("#274c4d")))
    b.add_theme_stylebox_override("hover", _style(PAPER if primary else Color("#3b6261")))
    b.add_theme_stylebox_override("pressed", _style(GOLD))
    b.add_theme_stylebox_override("hover_pressed", _style(GOLD))
    for key in ["font_color", "font_hover_color", "font_focus_color"]:
        b.add_theme_color_override(key, INK if primary else PAPER)
    b.add_theme_color_override("font_pressed_color", INK)
    b.add_theme_color_override("font_hover_pressed_color", INK)
    add_child(b)
    return b

func _draw() -> void:
    var edge := Color("#355457")
    draw_line(Vector2(54, 96), Vector2(1066, 96), edge, 1.0)
    draw_line(Vector2(585, 142), Vector2(585, 640), edge, 1.0)
    for y in range(188, 576, 24):
        for x in range(65, 554, 24):
            draw_circle(Vector2(x, y), 1.55, edge)
    draw_circle(Vector2(305, 367), 197.0, Color("#16383a"))
    draw_arc(Vector2(305, 367), 197.0, 0.0, TAU, 100, edge, 1.0, true)
