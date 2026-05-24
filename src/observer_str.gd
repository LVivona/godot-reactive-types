class_name ObserverString
extends Observer

func _init(value : String, initial_owner : Observer = null) -> void:
	super._init(initial_owner)
	state = value

var state : String:
	set(v):
		state = v
		handle_change.emit(self)
		return state
