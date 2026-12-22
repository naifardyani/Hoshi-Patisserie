extends Node
class_name BattleStats

#State Battle
var max_hp : int = BattleConfig.MAX_HP
var hp : int = BattleConfig.START_HP
var max_sp : int = BattleConfig.MAX_SP
var sp : int = BattleConfig.START_SP

var max_satisfaction: int = BattleConfig.MAX_SATISFACTION
var satisfaction: int = BattleConfig.START_SATISFACTION

var current_turn: int = 1
var max_turn: int = 7

func reset_satisfaction() -> void:
	satisfaction = BattleConfig.START_SATISFACTION
	
func change_hp(delta: int) -> void:
	hp = clampi(hp + delta, 0, max_hp)

func change_sp(delta: int) -> void:
	sp = clampi(sp + delta, 0, max_sp)
	
func change_satisfaction(delta: int) -> void:
	satisfaction = clampi(satisfaction + delta, 0, max_satisfaction)
	
func spend_sp(cost: int) -> bool:
	if sp < cost:
		return false
	change_sp(-cost)
	return true
	
func advance_turn() -> void:
	current_turn += 1

func is_out_of_hp() -> bool:
	return hp <= 0

func is_out_of_turns() -> bool:
	return current_turn > max_turn
	
func reset_night(turn_limit: int) -> void:
	max_hp = BattleConfig.MAX_HP
	hp = BattleConfig.START_HP
	max_sp = BattleConfig.MAX_SP
	sp = BattleConfig.START_SP
	max_satisfaction = BattleConfig.MAX_SATISFACTION
	satisfaction = BattleConfig.START_SATISFACTION
	current_turn = 1
	max_turn = turn_limit
	
