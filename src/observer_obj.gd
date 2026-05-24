## A reactive wrapper for a native Godot [Object].
##
## Automatically checks if the assigned target object is itself an [Observer]. 
## If it is, it establishes a nested reactive dependency, forwarding its child updates.
class_name ObserverObject
extends Observer

## The tracked object. If an [Observer] subclass is assigned, its internal signals 
## will dynamically connect to and bind with this wrapper.
var state : Object:
	set(v):
		if state != null and state is Observer:
			state.handle_change.disconnect(_emit)
		
		state = v
		
		if state != null and state is Observer:
			state.handle_change.connect(_emit)
			
		handle_change.emit(self)


func _init(value : Object, obs : Observer = null) -> void:
	super._init(obs)
	state = value
