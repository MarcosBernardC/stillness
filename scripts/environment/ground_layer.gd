extends Node2D

func _draw() -> void:
    # Superficie principal
    draw_colored_polygon(
        PackedVector2Array([
            Vector2(0, 820),
            Vector2(1920, 820),
            Vector2(1920, 1080),
            Vector2(0, 1080)
        ]),
        Color("#172f2c")
    )

    # Borde superior de la plataforma
    draw_rect(
        Rect2(0, 820, 1920, 12),
        Color("#527b60")
    )

    # Detalle de superficie
    draw_line(
        Vector2(0, 832),
        Vector2(1920, 832),
        Color("#29483c"),
        3.0
    )
