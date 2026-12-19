extends Node2D

@export var min_radius: float = 90.0
@export var max_radius: float = 180.0
@export var transition_duration: float = 4.0

var circle_radius: float = 90.0
var breathing_in := true
var tween: Tween

func _ready() -> void:
    start_breathing()

func _draw() -> void:
    draw_circle(
        Vector2.ZERO,
        circle_radius,
        Color("#91d8cf")
    )

    draw_arc(
        Vector2.ZERO,
        max_radius + 18.0,
        0.0,
        TAU,
        128,
        Color("#91d8cf", 0.25),
        2.0
    )

func start_breathing() -> void:
    if tween and tween.is_running():
        tween.kill()

    tween = create_tween()
    tween.set_loops()

    tween.tween_method(
        set_circle_radius,
        min_radius,
        max_radius,
        transition_duration
    ).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

    tween.tween_method(
        set_circle_radius,
        max_radius,
        min_radius,
        transition_duration
    ).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

func set_circle_radius(value: float) -> void:
    circle_radius = value
    queue_redraw()
