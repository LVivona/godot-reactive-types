## Abstract base class implementing the Observer pattern for reactive data bindings.
##
## Manages automatic signal propagation up a parent-child chain and utilizes 
## [RefCounted] (via [Resource]) memory management for clean lifecycle teardown.
##
## [br][b]Ref:[/b] [url]https://github.com/NoBS-Code/godot-reactive-ui[/url]
class_name Observer
extends Resource

## Emitted whenever this observer's internal state or a nested child observer changes.
signal handle_change(event: Observer)

## An optional parent observer. When set, this class automatically pipes its 
## [signal handle_change] events into the parent's emission pipeline.
var observer : Observer:
	set(value):
		if observer != null and handle_change.is_connected(observer._emit):
			handle_change.disconnect(observer._emit)
		observer = value
		if observer != null:
			handle_change.connect(observer._emit)


func _init(obs : Observer = null) -> void:
	observer = obs


## Internal callback designed to catch child mutations and bubble them 
## up through this observer's own [signal handle_change] pipe.
func _emit(_observer : Observer = null) -> void:
	handle_change.emit(self)
