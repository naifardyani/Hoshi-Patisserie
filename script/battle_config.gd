extends RefCounted
class_name BattleConfig

# Early Player Stats
const MAX_HP : int = 100
const START_HP : int = 100
const MAX_SP : int = 100
const START_SP : int = 60

const MAX_SATISFACTION: int = 100
const START_SATISFACTION: int = 0

const NEUTRAL_FLAVOR: String = "NEUTRAL"

#Battle Rules (FUTURE ME, PLEASE ADJUST IT TO MAKE IT BALANCE LATER)
const CLASH_SATISFACTION_PENALTY: int = 20
const CLASH_HP_PENALTY: int = 10
const LOCK_SATISFACTION_BONUS: int = 25
const STACK_SATISFACTION_BONUS: int = 8
const CUSTOMER_STRESS_HP: int = 10
const GUARD_REDUCTION: float = 0.6
const WHISK_SP_GAIN: int = 25
const CHAMOMILE_HP_GAIN: int = 25
