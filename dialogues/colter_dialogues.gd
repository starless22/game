
extends RefCounted

const DIALOGUES = {
	"John": {
		"start": {
			"text": "You got something to say, Arthur?",
			"expression": "neutral",
			"choices": [
				{
					"text": "Just checking on you.",
					"next": "friendly",
					"consequence": "john_trust"
				},
				{
					"text": "You always this grumpy?",
					"next": "rude",
					"consequence": "john_distrust"
				}
			]
		},

		"friendly": {
			"text": "Well... I suppose I appreciate that.",
			"expression": "happy",
			"journal": "John seems glad Arthur checked on him.",
			"choices": []
		},

		"rude": {
			"text": "And you always this annoying?",
			"expression": "upset",
			"choices": []
		}
	},

	"Charles": {
		"start": {
			"text": "Everything alright, Arthur?",
			"expression": "neutral",
			"choices": [
				{
					"text": "Just wanted to check on you.",
					"next": "friendly",
					"consequence": "charles_trust"
				},
				{
					"text": "You worry too much.",
					"next": "dismissive",
					"consequence": "charles_distrust"
				}
			]
		},

		"friendly": {
			"text": "That's kind of you, Arthur.",
			"expression": "happy",
			"choices": []
		},

		"dismissive": {
			"text": "Perhaps. But someone has to.",
			"expression": "upset",
			"choices": []
		}
	},
	"Dutch": {
		"start": {
			"text": "Arthur! What do you make of our situation?",
			"expression": "neutral",
			"choices": [
				{
					"text": "We'll get through this.",
					"next": "optimistic",
					"consequence": "dutch_trust"
				},
				{
					"text": "Maybe we need a better plan.",
					"next": "doubtful",
					"consequence": "dutch_distrust"
				}
			]
		},

		"optimistic": {
			"text": "That's the spirit! I knew I could count on you.",
			"expression": "happy",
			"choices": []
		},

		"doubtful": {
			"text": "You have to trust me, Arthur.",
			"expression": "upset",
			"choices": []
		}
	},
	"Arthur": {
		"closing": {
			"text": "Alright... reckon that's enough for today.",
			"expression": "neutral",
			"choices": [
				{
					"text": "Finish for today.",
					"next": "colter_results",
					"consequence": "colter_day_complete"
				}
			]
		},

		"colter_results": {
			"text": "Well, that was something.",
			"expression": "neutral",
			"choices": []
		}
	}
}
