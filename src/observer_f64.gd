## A reactive wrapper for a primitive [float] value.
class_name ObserverFloat
extends Observer

## The underlying float value. Mutating this property triggers a signal update.
var state : float:
	set(v):
		state = v
		handle_change.emit(self)


func _init(value: float, obs : Observer = null) -> void:
	super._init(obs)
	state = value
