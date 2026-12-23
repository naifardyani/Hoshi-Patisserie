extends RefCounted
class_name CustomerQueue

var customers: Array[Dictionary] = []
var current_index: int = 0
var served: int = 0

var locks: Array[Dictionary] = []

#ALL abt handling customer data
func current() -> Dictionary:
	if current_index < customers.size():
		return customers[current_index]
	return {}
	
func total() -> int:
	return customers.size()
	
func mark_served() -> void:
	served += 1

func all_served() -> bool:
	return served >= customers.size()

#ALL abt lock 
func find_matching_lock(tag: String) -> int:
	for i in locks.size():
		if locks[i]["tag"] == tag and not locks[i]["broken"]:
			return i
	return -1
	
func break_lock(index: int) -> void:
	locks[index]["broken"] = true
	
func all_lock_broken() -> bool:
	for lock in locks:
		if not lock["broken"]:
			return false
	return true
	
func _load_locks() -> void:
	locks.clear()
	for tag in current().get("locks", []):
		locks.append({"tag": str(tag), "broken": false})

func _init(list: Array[Dictionary]) -> void:
	customers = list
	_load_locks()
	
func advance() -> bool:
	if current_index + 1 < customers.size():
		current_index += 1
		_load_locks()
		return true
	return false
