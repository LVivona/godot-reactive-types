## A reactive wrapper for a primitive [int] value.
class_name ObserverInt
extends Observer

## The underlying integer value. Mutating this property triggers a signal update.
var state : int:
	set(v):
		state = v
		handle_change.emit(self)


func _init(value: int, obs : Observer = null) -> void:
	super._init(obs)
	state = value
