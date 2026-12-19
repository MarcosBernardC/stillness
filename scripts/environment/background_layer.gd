extends Node2D

func _draw() -> void:
    # Cielo
    draw_rect(
        Rect2(0, 0, 1920, 1080),
        Color("#182b3a")
    )

    # Luz ambiental
    draw_circle(
        Vector2(960, 390),
        230,
        Color("#496c70", 0.12)
    )

    # Montañas lejanas
    draw_colored_polygon(
        PackedVector2Array([
            Vector2(0, 680),
            Vector2(350, 390),
            Vector2(720, 670),
            Vector2(1100, 420),
            Vector2(1550, 680),
            Vector2(1920, 460),
            Vector2(1920, 850),
            Vector2(0, 850)
        ]),
        Color("#304d55")
    )

    # Silueta intermedia
    draw_colored_polygon(
        PackedVector2Array([
            Vector2(0, 740),
            Vector2(450, 560),
            Vector2(850, 740),
            Vector2(1300, 570),
            Vector2(1700, 730),
            Vector2(1920, 620),
            Vector2(1920, 850),
            Vector2(0, 850)
        ]),
        Color("#243f45")
    )
