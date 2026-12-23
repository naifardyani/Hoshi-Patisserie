extends RefCounted
class_name CustomerDatabase

const CHARACTERS: Dictionary ={
	"raven_head" : {
		"name": "Station Head",
		"desc": "A strict night-line raven in charge of this station. He looks scary, but maybe he has some soft spots?",
		"reactions" : {
			"greeting:": "Evening. The express will leave on schedule as always. Now, surprise me.",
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
			"greeting:": "Oh, hello... The station felt kinda chilly, isn't it?",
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
				"greeting": "Hi! I am the flower owner shop across this station. I heard from Mr.Kuro your pastry is amazing. Any recommendation?"
			},
			7: {
				"greeting": "Look how crowded the platfrom is! Everyone is cheering for you!"
			}
		}
	},
	"cat-critic": {
		"name": "Travelling Food Critic",
		"desc": "Sharp-eyed cat with a giant spoon",
		"reactions" : {
			"greeting:": "",
			"lock_break": "",
			"one_more_limit": "",
			"all_locks_broken": "",
			"stack": "",
			"clash": "",
			"basic_sp": "",
			"basic_guard": "t",
			"basic_heal": "",
			"assist": "",
			"turn_wait": "",
			"turn_wait_guarded": "",
			"no_sp": "",
			"served": "",
			"lose_hp": "",
			"lose_turn": ""
		},
		"day_overrides": {
			3: {
				"greeting": ""
			},
			7: {
				"greeting": ""
			}
		}
	},
	"bear_mayor" : {
		"name": "Town's Mayor",
		"desc": "This towns mayor",
		"reactions" : {
			"greeting:": "",
			"lock_break": "",
			"one_more_limit": "",
			"all_locks_broken": "",
			"stack": "",
			"clash": "",
			"basic_sp": "",
			"basic_guard": "t",
			"basic_heal": "",
			"assist": "",
			"turn_wait": "",
			"turn_wait_guarded": "",
			"no_sp": "",
			"served": "",
			"lose_hp": "",
			"lose_turn": ""
		}
	},
	"default_male" : {
		"name": "Tired Office Worker",
		"desc": "Random guy",
		"reactions" : {
			"greeting:": "",
			"lock_break": "",
			"one_more_limit": "",
			"all_locks_broken": "",
			"stack": "",
			"clash": "",
			"basic_sp": "",
			"basic_guard": "t",
			"basic_heal": "",
			"assist": "",
			"turn_wait": "",
			"turn_wait_guarded": "",
			"no_sp": "",
			"served": "",
			"lose_hp": "",
			"lose_turn": ""
		}
	},
	"default_female" : {
		"name": "Excited Young Girl",
		"desc": "Random girl",
		"reactions" : {
			"greeting:": "",
			"lock_break": "",
			"one_more_limit": "",
			"all_locks_broken": "",
			"stack": "",
			"clash": "",
			"basic_sp": "",
			"basic_guard": "t",
			"basic_heal": "",
			"assist": "",
			"turn_wait": "",
			"turn_wait_guarded": "",
			"no_sp": "",
			"served": "",
			"lose_hp": "",
			"lose_turn": ""
		}
	}
}
