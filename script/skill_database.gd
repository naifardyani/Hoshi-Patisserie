class_name SkillDatabase
extends RefCounted

enum CardType {
		TECHNIQUE,
		BASIC,
		ASSIST
}

const OPPOSITE_FLAVORS: Dictionary = {
	"WARM": "CHILLED",
	"CHILLED": "WARM",
	"SWEET": "BITTER",
	"BITTER": "SWEET",
	"CRISP": "FUDGY",
	"FUDGY": "CRISP",
}

const FLAVORS_COLORS: Dictionary = {
	"WARM" : Color("f85448ff"),
	"CHILLED" : Color("#1c7fd6"),
	"SWEET" : Color("#f76de5"),
	"BITTER" : Color("#7ee093"),
	"CRISP" : Color("e9be84ff"),
	"FUDGY" : Color("241201ff"),
	"NEUTRAL" : Color("495057")
}

const ALL_TECHNIQUES: Array[Dictionary] = [
{
	"id": "skill1_warm",
	"name": "Torch Caramel",
	"tag": "WARM",
	"sp": 15,
	"desc": "Torch a thin layer of sugar and make a slightly burned caramel! Breaking craving [WARM]"
},
{
	"id": "skill2_sweet",
	"name": "Honey Glaze",
	"tag": "SWEET",
	"sp": 15,
	"desc": "Glaze the top with that shiny golden sweet honey! Breaking craving [SWEET]"
},
{
	"id": "skill3_crisp",
	"name": "Flaky Fold",
	"tag": "CRISP",
	"sp": 20,
	"desc": "Fold layers of dough to make pastry crispy and flacky! Breaking craving [CRISP]"
},
{
	"id": "skill4_chilled",
	"name": "Velvet Cream",
	"tag": "CHILLED",
	"sp": 15,
	"desc": "Spread soft cold cream! Breaking craving [CHILLED]"
},
{
	"id": "skill5_bitter",
	"name": "Espresso Dust",
	"tag": "BITTER",
	"sp": 15,
	"desc": "Sprinkle homemade coffee powder. It's so bitter, so not everyone like it! Breaking craving [BITTER]"
},
{
	"id": "skill6_fudgy",
	"name": "Gooey Ganache",
	"tag": "FUDGY",
	"sp": 20,
	"desc": "It's so gooey that it sticks to your teeth, but at least it's tasty! Breaking craving [FUDGY]"
}	
]

const BASIC_ACTIONS: Array[Dictionary] = [
{
	"id": "add_sp",
	"name": "Whisk Base",
	"tag": "NEUTRAL",
	"sp": 0,
	"effect_value": 25,
	"badge": "+25 SP",
	"desc": "Whisk the base. Recover +25 Craft SP"
},
{
	"id": "guard",
	"name": "Steady Hands",
	"tag": "NEUTRAL",
	"sp": 15,
	"effect_value": 0.6,
	"badge": "-60% Damage Taken",
	"desc": "Anticipate yourself for harsh complaints. Recover"
},
{
	"id": "heal",
	"name": "Sip Chamomile",
	"tag": "NEUTRAL",
	"sp": 0,
	"effect_value": 25,
	"badge": "+25 SP",
	"desc": "Get nervous? Sip chamomile to calm yourself first! Add +25 Craft SP"
}
]

const ASSIST_CARD: Array[Dictionary] = [
{
	"id": "neutraling",
	"name": "Neutral Syrup",
	"tag": "Assist",
	"sp": 0,
	"badge": "1x/Night",
	"desc": "Reset last flavor to [NEUTRAL]"
}
]

#ambil 4 skill ajah buat day 1-6 yg milih
static func get_equipped_technique() -> Array[Dictionary]:
	var equipped: Array[Dictionary] = []
	for i:int in range(4):
		equipped.append(ALL_TECHNIQUES[i].duplicate())
	return equipped
	
#ambil 6 skill buat day 7 final boss :D
static func get_all_technique() -> Array[Dictionary]:
	var all_list: Array[Dictionary] = []
	for item: Dictionary in ALL_TECHNIQUES:
		all_list.append(item.duplicate())
	return all_list

#ambil yg basic skill
static func get_basic_actions() -> Array[Dictionary]:
	var basics: Array[Dictionary] = []
	for item: Dictionary in BASIC_ACTIONS:
		basics.append(item.duplicate())
	return basics
	
static func get_assist_cards(index: int = 0) -> Array[Dictionary]:
	var assist: Array[Dictionary] = []
	if index >= 0 and  index < ASSIST_CARD.size():
		assist.append(ASSIST_CARD[index].duplicate())
	return assist
	
static func is_flavor_clash(last_tag: String, next_tag: String) -> bool:
	var opposite: String = str(OPPOSITE_FLAVORS.get(last_tag, ""))
	return opposite != "" and opposite == next_tag
