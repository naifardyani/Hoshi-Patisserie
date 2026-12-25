extends RefCounted
class_name CustomerDatabase

const CHARACTERS: Dictionary ={
	"raven_head" : {
		"name": "Station Head: Mr. Kuro",
		"desc": "A strict night-line raven in charge of this station. He looks scary, but maybe he has some soft spots?",
		"reactions" : {
			"greeting": "Evening. The express will leave on schedule as always. Now, surprise me.",
			"lock_break": "Precisely timed. Keep it up",
			"one_more_limit": "Impressive tempo. Let's see what you made",
			"all_locks_broken": "Deliciosoooooo! Ehem...i mean, Good job!",
			"stack": "A fair addition. Stay mindful, though",
			"clash": "Hmmm...I don't think  those flavors belong together",
			"basic_sp": "Regaining your rhythm? Smart choice",
			"basic_guard": "A composed stance. Good discipline",
			"basic_heal": "Take a breath. Panicking won't stop the express",
			"assist": "What a practical thinking...I learned from you",
			"turn_wait": "Hello? Minutes are ticking...",
			"turn_wait_guarded": "Hmmph. You held your nerve well.",
			"no_sp": "Running short on prep? Check your basics.",
			"served": "Your pastry is the best! The night line is lucky to have you :)",
			"lose_hp": "Enough for tonight. Rest before the next shift",
			"lose_turn": "Final whistle. The express have to depart without your plate :("
		},
		"day_overrides": {
			1: {
				"greeting": "First night open, eh? Your grandfather pastries was good, so don't dissapoint him."
			},
			4: {
				"greeting": "Inspectors have been asking about this station and it gave me headache. Can you do something?"
			},
			7: {
				"greeting": "The Mayor is aboard the next train. Give it everything you've got!"
			}
		}
	},
	"bunny_florist": {
		"name": "Flower Shop Owner",
		"desc": "Gentle lop-eared bunny with a kind heart who hates watching you stress.",
		"reactions" : {
			"greeting": "Oh, hello... The station felt kinda chilly, isn't it?",
			"lock_break": "That smells wonderful already",
			"one_more_limit": "Take your time, okay? That was already so fast!",
			"all_locks_broken": "Ah! My heart is fluttering...",
			"stack": "That looks lovely. I'm curious what goes next",
			"clash": "Eek! Oh, ah! Those flavors fought a little...",
			"basic_sp": "I love watching you bake, hehe",
			"basic_guard": "You look calmer now. Ah! Don't mind me!",
			"basic_heal": "Warm tea helps so much, isn't it? I'm glad you paused",
			"assist": "Oh, clever! Now it feels soft and balanced again",
			"turn_wait": "Um...I'm waiting...Well, whenever you're ready",
			"turn_wait_guarded": "Oh, sorry if I rushed you! You're doing great",
			"no_sp": "Maybe take a moment to prep more base?",
			"served": "Oh my, this tastes like a warm hug. Thank you!",
			"lose_hp": "Please don't push yourself too hard tonight...",
			"lose_turn": "Oh no, that's my train...Sorry, I'll come back tomorrow"
		},
		"day_overrides": {
			2: {
				"greeting": "Hi! It's me. I heard from Mr.Kuro your pastry is amazing. Any recommendation?"
			},
			7: {
				"greeting": "Look how crowded the platfrom is! Everyone is cheering for you!"
			}
		}
	},
	"cat_critic": {
		"name": "Travelling Food Critic",
		"desc": "Sharp-eyed cat with a giant spoon. Acts strict and seems to have knowledge of a 4th wall beyond this world.",
		"reactions" : {
			"greeting": "I'm back. Convince me this stop is worth my time",
			"lock_break": "Oh? Passable. Better than I expected",
			"one_more_limit": "Fast paws. I see you understand how this game works",
			"all_locks_broken": "OMGGG! Just plate it already!",
			"stack": "Safe but not that smart. I suggest you learn more about craving locks",
			"clash": "Tch. Amateur mistakes. Learn more about the rules from the menu on your right",
			"basic_sp": "More whisking? Don't stall too long",
			"basic_guard": "Bracing for critique? You're self aware",
			"basic_heal": "Tea mid-shift? Fine, composure matters anyway",
			"assist": "Hiding a misstep? or a part of strategy?",
			"turn_wait": "Hello, person behind the screen? Stop hovering, I'm bored.",
			"turn_wait_guarded": "Hmph. You're tough.",
			"no_sp": "Out of energy already? Pace yourself",
			"served": "...Don't look so smug. I'm writing 5 stars",
			"lose_hp": "That's it? Next time, keep your cool",
			"lose_turn": "Turn's up! Skill issue lol :P "
		},
		"day_overrides": {
			3: {
				"greeting": "Developer says this patisserie so good and she asked me to come. Prove it."
			},
			7: {
				"greeting": "This patisserie becomes important somehow. Must be nice being the developer's favorite child"
			}
		}
	},
	"bear_mayor" : {
		"name": "Mayor Kumara",
		"desc": "Stern official weighing whether to shut the night station down for good.",
		"reactions" : {
			"greeting": "I am here to inspect whether this night station warrants staying open",
			"lock_break": "Hmmm...That aroma  carries farther than my ledger suggested",
			"one_more_limit": "Quite the display of skill. Impressive",
			"all_locks_broken": "Well then. Present your final case on that plate",
			"stack": "Adequate technique. You may continue",
			"clash": "Disjointed! That is exactly what worries the council",
			"basic_sp": "Measured preparation. I can respect that",
			"basic_guard": "Good. Steadying yourself is important in diplomation",
			"basic_heal": "A pause? ...Wiser than rushing",
			"assist": "You're clever. Proceed",
			"turn_wait": "Time and taxpayers wait for no one",
			"turn_wait_guarded": "Steadyness is good, but you have to hurry",
			"no_sp": "Lacking supplies? Manage your resources",
			"served": "...Magnificent! Look at this crowd! I'll considering keep opening the station",
			"lose_hp": "Order lost. I fear my decision is made",
			"lose_turn": "The inspection window has closed"
		}
	},
	"default_male" : {
		"name": "Tired Office Worker",
		"desc": "Random average guy",
		"reactions" : {
			"greeting": ["Long day at the office. Got anything good?", "Man, I missed previous train...I HATE OVERTIME T_T"],
			"lock_break": "Whoa, that actually woke me right up!",
			"one_more_limit": "Dang, you're moving fast back there",
			"all_locks_broken": "Oh man, that looks ready to eat!",
			"stack": "Sounds good to me",
			"clash": "Uh...is it supposed to taste like that?",
			"basic_sp": "No rush. I've got a couple minutes",
			"basic_guard": "Hey, am I too harsh on you?",
			"basic_heal": "Seems like a good tea, give me some?",
			"assist": "Ooh? saving the batch? Nice save",
			"turn_wait": "I want to go home asap...",
			"turn_wait_guarded": "Haha, steady hands! Respect.",
			"no_sp": "Low on energy? Same here ( - ⌓ - )",
			"served": "Thanks a ton!",
			"lose_hp": "Take a break, bro. You look beat",
			"lose_turn": "Shoot, there's my train! Maybe tomorrow!"
		}
	},
	"default_female" : {
		"name": "Evening Passenger",
		"desc": "Random average girl.",
		"reactions" : {
			"greeting": [
				"Ooh, this little stop is so cozy! Got something delicious tonight?",
				"Just unwinding before my train~ Surprise me with something cute!"
			],
			"lock_break": "Ooh, yes!! That smells like pure comfort!",
			"one_more_limit": "Whoa, smooth moves!",
			"all_locks_broken": "Ready when you are!",
			"stack": "Layering the vibes? I trust the process",
			"clash": "Huh? That looks chaotic o_o",
			"basic_sp": "The sound whisking is relaxing...",
			"basic_guard": "You are doing great, I promise!",
			"basic_heal": "Tea break! Seems so cozy",
			"assist": "Oh, a plot twist?",
			"turn_wait": "I'll listen to my playlist for now",
			"turn_wait_guarded": "So calm and guarded. Love that energy!",
			"no_sp": "Out of steam? Happens to the best of us!",
			"served": "OMG, this made my whole week!! Definitely coming back ^^",
			"lose_hp": "Hey, don't push yourself too hard, okay? Rest up!",
			"lose_turn": "Aw, that's my train... save me a seat tomorrow, okay?"
		}
	},
	"hs_student" : {
		"name": "Overpacking Student",
		"desc": "A senior high school student with a BIG heavy backpack. Looks exhausted",
		"reactions" : {
			"greeting": "Hello",
			"lock_break": "Oh, nice! Honestly, needed a win today",
			"one_more_limit": "Whoa, fast! I wish i can clear questions that fast.",
			"all_locks_broken": "Looks really good! Mind plaing it once you're ready?",
			"stack": "Fine by me. Sometimes sticking to safe option is the best option",
			"clash": "Oof...feels like mixing 2 heavy subject into cram school",
			"basic_sp": "No rush!",
			"basic_guard": "Smart. I amazed anyone actually guard",
			"basic_heal": "Chamomile? My caffeine intake is...questionable",
			"assist": "Nice save. We all need a reset buttton",
			"turn_wait": "Just resting my back from this heavy backpack! Take your time",
			"turn_wait_guarded": "Pretty calm over here. It's pretty reassuring",
			"no_sp": "Out of energy? Yeah...story of my life actually",
			"served": "Thanks! I am also happy when you can serve customer smoothly",
			"lose_hp": "Hey, don't beat yourself up!",
			"lose_turn": "Ah, my train here. I'll catch you tomorrow"
		}
	},
	"developer": {
		"name": "The Developer [Before: Overpacking Student]",
		"desc": "It's me! XD I am the developer behind this game. I hope you enjoy this! If you're the reviewer or fraud team, ganbatte! :D",
		"reactions" : {
			"greeting": "Hi, again! For real this time. Thanks for playing this far ^_^",
			"lock_break": "Nice one! I am still proud with this since i put a lot of time for it",
			"one_more_limit": "Whoa, fast! You're better than me playing this game",
			"all_locks_broken": "Looks really good! Mind plating it once you're ready?",
			"stack": "Playing it safe? Totally valid!",
			"clash": "Yikes! If you think the clash is too bad, blame my half-awake self on 2 AM",
			"basic_sp": "Smart move for pace yourself! Drop your shoulder for a second IRL too, okay?",
			"basic_guard": "Smart. I amazed anyone actually guard lol. I don't actually use it",
			"basic_heal": "I drank a lot of coffee...Seriously, drink a sip of water IRL if you haven't!",
			"assist": "Nice save. I made this card so nobody gets stuck",
			"turn_wait": "No rush at all. Just happy you're playing this game with me >///<",
			"turn_wait_guarded": "Glad if guard is actually useful for you",
			"no_sp": "Out of energy? Maybe i need to balance this later...",
			"served": "Thanks! I am so happy when you can serve customer smoothly. I always hope your life would go smoothly :D",
			"lose_hp": "Don't stress. I kept feeling like i didn't deserve to finish this, but here we are if u can read this...",
			"lose_turn": "Ah, out of turns...Try again? One rough run doesn't erase all your hard works"
		}
	}
}

const FALLBACK_REACTION: Dictionary = {
	"greeting": "Hello, one pastry please.",
		"lock_break": "That hit the spot",
		"one_more_limit": "Great pace",
		"all_locks_broken": "Looks ready to serve",
		"stack": "Interesting layer",
		"clash": "They are clashing",
		"basic_sp": "Preparing the base...",
		"basic_guard": "Staying steady...",
		"basic_heal": "Take a quick sip",
		"assist": "Assisting",
		"turn_wait": "Waiting...",
		"turn_wait_guarded": "You look steady",
		"no_sp": "Not enough sp",
		"served": "Delicious! Thank you!",
		"lose_hp": "Out of compusure",
		"lose_turn": "Out of turns"
}

static func get_character(character_id: String) -> Dictionary:
	if CHARACTERS.has(character_id):
		return CHARACTERS[character_id]
	return CHARACTERS["default_male"]
	
static func get_display_name(character_id: String) -> String:
	return str(get_character(character_id).get("name", "Customer"))

static func get_display_desc(character_id: String) -> String:
	return str(get_character(character_id).get("desc", ""))
	
static func _pick_line(entry: Variant) -> String:
	if entry is Array:
		var list: Array = entry as Array
		return str(list.pick_random())
	return str(entry)

static func get_line(character_id:String, event_key: String, day: int) -> String:
	var char_data: Dictionary = get_character(character_id)
	
	var overrides: Dictionary = char_data.get("day_overrides", {})
	if overrides.has(day):
		var day_lines: Dictionary = overrides[day]
		if day_lines.has(event_key):
			return _pick_line(day_lines[event_key])
			
	var reactions: Dictionary = char_data.get("reactions", {})
	if reactions.has(event_key):
			return _pick_line(reactions[event_key])
			
	return _pick_line(FALLBACK_REACTION.get( event_key, ""))

const EVENT_EXPRESSION: Dictionary = {
	"greeting": "talking",
	"lock_break": "happy",
	"one_more_limit": "excited",
	"all_locks_broken": "excited",
	"stack": "talking",
	"clash": "negative",
	"basic_sp": "talking",
	"basic_guard": "talking",
	"basic_heal": "talking",
	"assist": "talking",
	"turn_wait": "talking",
	"turn_wait_guarded": "normal",
	"no_sp": "talking",
	"served": "excited",
	"lose_hp": "negative",
	"lose_turn": "negative"
}

static func get_expression(event_key: String) -> String:
	return str(EVENT_EXPRESSION.get(event_key, "normal"))
