## A reactive wrapper around the native [Array] that signals observers on mutations.
## 
## Provides a transaction mechanism ([method stage_changes] and [method commit_changes]) 
## to batch multiple array operations silently, preventing signal spam during bulk modifications.
class_name ObserverArray
extends Observer

## Emitted whenever the array state is mutated outside of a staged chunk.
# signal handle_change(observer: Observer) # (Inherited from Observer)

## The underlying data array. Setting this directly will trigger [method _try_emit].
var state : Array:
	set(v):
		state = v
		_try_emit()

## Internal flag tracking whether multiple modifications are currently being batched.
var _is_chunk : bool = false


func _init(value : Array = []) -> void:
	state = value


## Evaluates whether conditions allow a [member handle_change] signal emission.
func _try_emit() -> void:
	if not _is_chunk:
		handle_change.emit(self)


## Pauses signal emissions to begin batching multiple operations together.
func stage_changes() -> void:
	_is_chunk = true
	

## Re-enables signal emissions and fires a single [member handle_change] update 
## if mutations occurred while staged.
func commit_changes() -> void:
	if _is_chunk:
		_is_chunk = false
		handle_change.emit(self)


## Returns the element at the specified index [param i].
func get_at(i : int) -> Variant:
	return state[i]


## Overwrites the value at the specified index [param i] with [param v].
func set_at(i : int, v : Variant) -> void:
	state[i] = v
	_try_emit()


## Appends an element [param v] to the end of the array.
func append(v : Variant) -> void:
	state.append(v)
	_try_emit()


## Appends all elements from another [param array] to the end of this array.
func append_array(array : Array) -> void:
	state.append_array(array)
	_try_emit()


## Resets the array and assigns it the values of the provided [param array].
func assign(array : Array) -> void:
	state.assign(array)
	_try_emit()


## Clears all elements from the array, resizing its size to 0.
func clear() -> void:
	state.clear()
	_try_emit()


## Removes the first occurrence of a value [param v] from the array.
func erase(v : Variant) -> void:
	state.erase(v)
	_try_emit()


## Inserts a new element [param v] at a given integer [param position].
func insert(position : int, v : Variant) -> void:
	state.insert(position, v)
	_try_emit()


## Removes and returns the element at index [param index].
func pop_at(index : int) -> Variant:
	var tmp = state.pop_at(index)
	_try_emit()
	return tmp


## Removes and returns the last element of the array.
func pop_back() -> Variant:
	var tmp = state.pop_back()
	_try_emit()
	return tmp


## Removes and returns the first element of the array.
func pop_front() -> Variant:
	var tmp = state.pop_front()
	_try_emit()
	return tmp


## Appends an element [param v] to the end of the array. Alternate syntax for [method append].
func push_back(v : Variant) -> void:
	state.append(v)
	_try_emit() # Fixed: removed the 'v' argument to match signature


## Removes an element from the array by its [param index].
func remove_at(index : int) -> void:
	state.remove_at(index)
	_try_emit()


## Shuffles the order of all elements randomly.
func shuffle() -> void:
	state.shuffle()
	_try_emit()


## Sorts the elements of the array in ascending order.
func sort() -> void:
	state.sort()
	_try_emit()


## Sorts the elements of the array using a custom [Callable] comparison method.
func sort_custom(callable : Callable) -> void:
	state.sort_custom(callable)
	_try_emit()
