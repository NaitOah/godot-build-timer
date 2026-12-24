extends Node2D

# The fallback and the optional scene both accept a one-based stage.
var stage := 0:
    set(value):
        if stage != value:
            stage = value
            queue_redraw()

const WOOD := Color("#875338")
const BEAM := Color("#b06c41")
const WALL := Color("#fce4b1")
const STONE := Color("#748884")
const LIGHT := Color("#ffca62")
const DARK := Color("#173237")

func _box(x: int, y: int, w: int, h: int, paint: Color) -> void:
    draw_rect(Rect2(x, y, w, h), paint)

func _peak(x: int, y: int, w: int, h: int, paint: Color) -> void:
    draw_colored_polygon(PackedVector2Array([
        Vector2(x - w, y), Vector2(x, y - h), Vector2(x + w, y)
    ]), paint)

func _tree(x: int, y: int) -> void:
    _box(x - 5, y - 40, 10, 40, BEAM)
    for i in 3:
        _peak(x, y - 23 - i * 26, 38 - 6 * i, 58, Color("#367765").lightened(i * 0.11))

func _window(x: int) -> void:
    _box(x - 27, -26, 54, 63, WOOD)
    _box(x - 22, -21, 44, 53, LIGHT if stage == 4 else DARK)
    _box(x - 3, -21, 6, 53, BEAM)
    _box(x - 22, 3, 44, 5, BEAM)
    _box(x - 32, 37, 64, 6, BEAM)

func _draw() -> void:
    _tree(-175, 91)
    _tree(171, 82)
    _tree(208, 96)
    _box(-222, 95, 444, 7, Color("#89b590"))
    _box(-151, 65, 302, 30, STONE)
    for i in 7:
        _box(-150 + i * 43, 68, 41, 19, Color("#adc0ae"))
    _box(-48, 83, 96, 14, STONE)
    _box(-55, 94, 110, 10, Color("#d2d5b8"))
    if stage == 1:
        for x in [-133, 133]:
            _box(x, -22, 6, 87, BEAM)
            _box(x, -22, 32, 18, LIGHT)
        _box(-86, 44, 142, 11, WOOD)
        _box(-92, 55, 154, 10, BEAM)
        return

    _box(-132, -60, 264, 125, WALL)
    for x in [-139, -42, 30, 127]:
        _box(x, -84, 12, 149, BEAM)
    _box(-143, -70, 286, 17, WOOD)
    _box(-28, -27, 56, 92, DARK)
    _window(-86)
    _window(86)
    if stage == 2:
        return

    _box(81, -173, 34, 80, WOOD)
    _box(76, -181, 44, 14, BEAM)
    _peak(0, -65, 164, 127, WALL)
    for y in [0, 12]:
        var points := PackedVector2Array([Vector2(-163, -52 + y), Vector2(0, -191 + y), Vector2(163, -52 + y)])
        draw_polyline(points, Color("#638f98") if y == 0 else WOOD, 18.0, true)
    draw_circle(Vector2(0, -106), 25, WOOD)
    draw_circle(Vector2(0, -106), 19, LIGHT if stage == 4 else DARK)
    _box(-3, -127, 6, 43, WOOD)
    _box(-21, -109, 42, 6, WOOD)
    if stage == 3:
        return

    _box(-26, -24, 52, 89, WOOD)
    for x in [-22, -7, 8]:
        _box(x, -20, 12, 82, BEAM)
    draw_circle(Vector2(15, 20), 4, LIGHT)
    for x in [-103, 78]:
        _box(x, 63, 27, 24, Color("#ca704b"))
        for i in 3:
            draw_circle(Vector2(x + i * 14, 58), 11, Color("#64976c"))
            draw_circle(Vector2(x + i * 14, 52 + i % 2 * 7), 5, LIGHT)
    for i in 3:
        draw_circle(Vector2(98 + i * 11, -195 - i * 15), 8 + i * 2, Color("#bfdccab0"))
