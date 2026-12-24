# the data for all customer every day
extends Node
class_name NightDatabase

const NIGHT: Dictionary = {
	1: {"turn_limit" : 7,  "customer" : [
		{"id": "station_head", "locks": ["WARM", "CRISP", "CHILLED"]},
		{"id": "hs_student", "locks": ["SWEET", "WARM", "BITTER"]},
		{"id": "default_female", "locks": ["BITTER", "FUDGY", "CHILLED"]}
	]
		},
	2: {"turn_limit" : 7,  "customer" : [
		{"id": "station_head", "locks": ["WARM", "CRISP", "CHILLED"]},
		{"id": "default_male", "locks": ["SWEET", "WARM", "BITTER"]},
		{"id": "developer", "locks": ["BITTER", "FUDGY", "CHILLED"]}
	]
		},
	3: {"turn_limit" : 7,  "customer" : [
		{"id": "station_head", "locks": ["WARM", "CRISP", "CHILLED"]},
		{"id": "default_male", "locks": ["SWEET", "WARM", "BITTER"]},
		{"id": "developer", "locks": ["BITTER", "FUDGY", "CHILLED"]}
	]
		},
	4: {"turn_limit" : 7,  "customer" : [
		{"id": "station_head", "locks": ["WARM", "CRISP", "CHILLED"]},
		{"id": "default_male", "locks": ["SWEET", "WARM", "BITTER"]},
		{"id": "developer", "locks": ["BITTER", "FUDGY", "CHILLED"]}
	]
		},
	5: {"turn_limit" : 7,  "customer" : [
		{"id": "station_head", "locks": ["WARM", "CRISP", "CHILLED"]},
		{"id": "default_male", "locks": ["SWEET", "WARM", "BITTER"]},
		{"id": "developer", "locks": ["BITTER", "FUDGY", "CHILLED"]}
	]
		},
	6: {"turn_limit" : 7,  "customer" : [
		{"id": "station_head", "locks": ["WARM", "CRISP", "CHILLED"]},
		{"id": "default_male", "locks": ["SWEET", "WARM", "BITTER"]},
		{"id": "developer", "locks": ["BITTER", "FUDGY", "CHILLED"]}
	]
		},
	7: {"turn_limit" : 7,  "customer" : [
		{"id": "station_head", "locks": ["WARM", "CRISP", "CHILLED"]},
		{"id": "default_male", "locks": ["SWEET", "WARM", "BITTER"]},
		{"id": "developer", "locks": ["BITTER", "FUDGY", "CHILLED"]}
	]
		}
}

static func get_night(day: int) -> Dictionary:
	return NIGHT.get(clampi(day, 1, 7), NIGHT[1])

static func get_customer(day: int) -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	for customer in get_night(day).get("customer", []):
		result.append(customer.duplicate())
	return result
	
static func get_customer_for_battle(day: int, limit: int = -1, start_index: int = 0) -> Array[Dictionary]:
	var all_customers: Array[Dictionary] = get_customer(day)
	var start: int = maxi(start_index, 0)
	if start >= all_customers.size() or limit == 0:
		return[]
	
	var end: int = all_customers.size() if limit < 0 else mini(start + limit, all_customers.size())
	var result: Array[Dictionary] = []
	for i: int in range(start, end):
		result.append(all_customers[i])
	return result
