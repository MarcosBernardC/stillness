extends Node

signal phase_changed(phase: String)

enum Phase {
    INHALING,
    EXHALING
}

@export var inhalation_duration: float = 4.0
@export var exhalation_duration: float = 4.0

var current_phase: Phase = Phase.INHALING
var elapsed: float = 0.0

func _process(delta: float) -> void:
    elapsed += delta

    var duration := get_current_duration()

    if elapsed >= duration:
        elapsed = 0.0
        advance_phase()

func get_current_duration() -> float:
    match current_phase:
        Phase.INHALING:
            return inhalation_duration
        Phase.EXHALING:
            return exhalation_duration

    return 4.0

func advance_phase() -> void:
    current_phase = (
        Phase.EXHALING
        if current_phase == Phase.INHALING
        else Phase.INHALING
    )

    phase_changed.emit(get_phase_name())

func get_phase_name() -> String:
    return "Inhala" if current_phase == Phase.INHALING else "Exhala"

func get_progress() -> float:
    return clampf(elapsed / get_current_duration(), 0.0, 1.0)
