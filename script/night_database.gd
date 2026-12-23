# the data for all customer every day
extends Node
class_name NightDatabase

const NIGHT: Dictionary = {
	1: {"turn_limit" : 7,  "customer" : [
		{"name": "Customer 1", "desc": "Lorem ipsum dolor sit amet1", "greetings": "Hi. This is my first time here. Have any speciality?", "locks": ["WARM", "CRISP", "CHILLED"]},
		{"name": "Customer 2", "desc": "Lorem ipsum dolor sit amet2", "greetings": "Greetings2", "locks": ["CHILLED", "BITTER"]},
		{"name": "Customer 3", "desc": "Lorem ipsum dolor sit amet3", "greetings": "Greetings3", "locks": ["SWEET", "FUDGY"]},	
	]
		},
	2: {"turn_limit" : 7,  "customer" : [
		{"name": "Customer 1", "desc": "Lorem ipsum dolor sit amet1", "greetings": "Hi. This is my first time here. Have any speciality?", "locks": ["WARM", "CRISP"]},
		{"name": "Customer 2", "desc": "Lorem ipsum dolor sit amet2", "greetings": "Greetings2", "locks": ["CHILLED", "BITTER"]},
		{"name": "Customer 3", "desc": "Lorem ipsum dolor sit amet3", "greetings": "Greetings3", "locks": ["SWEET", "FUDGY"]},	
	]
		},
	3: {"turn_limit" : 7,  "customer" : [
		{"name": "Customer 1", "desc": "Lorem ipsum dolor sit amet1", "greetings": "Hi. This is my first time here. Have any speciality?", "locks": ["WARM", "CRISP"]},
		{"name": "Customer 2", "desc": "Lorem ipsum dolor sit amet2", "greetings": "Greetings2", "locks": ["CHILLED", "BITTER"]},
		{"name": "Customer 3", "desc": "Lorem ipsum dolor sit amet3", "greetings": "Greetings3", "locks": ["SWEET", "FUDGY"]},	
	]
		},
	4: {"turn_limit" : 7,  "customer" : [
		{"name": "Customer 1", "desc": "Lorem ipsum dolor sit amet1", "greetings": "Hi. This is my first time here. Have any speciality?", "locks": ["WARM", "CRISP"]},
		{"name": "Customer 2", "desc": "Lorem ipsum dolor sit amet2", "greetings": "Greetings2", "locks": ["CHILLED", "BITTER"]},
		{"name": "Customer 3", "desc": "Lorem ipsum dolor sit amet3", "greetings": "Greetings3", "locks": ["SWEET", "FUDGY"]},	
	]
		},
	5: {"turn_limit" : 7,  "customer" : [
		{"name": "Customer 1", "desc": "Lorem ipsum dolor sit amet1", "greetings": "Hi. This is my first time here. Have any speciality?", "locks": ["WARM", "CRISP"]},
		{"name": "Customer 2", "desc": "Lorem ipsum dolor sit amet2", "greetings": "Greetings2", "locks": ["CHILLED", "BITTER"]},
		{"name": "Customer 3", "desc": "Lorem ipsum dolor sit amet3", "greetings": "Greetings3", "locks": ["SWEET", "FUDGY"]},	
	]
		},
	6: {"turn_limit" : 7,  "customer" : [
		{"name": "Customer 1", "desc": "Lorem ipsum dolor sit amet1", "greetings": "Hi. This is my first time here. Have any speciality?", "locks": ["WARM", "CRISP"]},
		{"name": "Customer 2", "desc": "Lorem ipsum dolor sit amet2", "greetings": "Greetings2", "locks": ["CHILLED", "BITTER"]},
		{"name": "Customer 3", "desc": "Lorem ipsum dolor sit amet3", "greetings": "Greetings3", "locks": ["SWEET", "FUDGY"]},	
	]
		},
	7: {"turn_limit" : 7,  "customer" : [
		{"name": "Customer 1", "desc": "Lorem ipsum dolor sit amet1", "greetings": "Hi. This is my first time here. Have any speciality?", "locks": ["WARM", "CRISP"]},
		{"name": "Customer 2", "desc": "Lorem ipsum dolor sit amet2", "greetings": "Greetings2", "locks": ["CHILLED", "BITTER"]},
		{"name": "Customer 3", "desc": "Lorem ipsum dolor sit amet3", "greetings": "Greetings3", "locks": ["SWEET", "FUDGY"]},	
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
