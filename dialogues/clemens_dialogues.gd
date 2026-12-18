
extends RefCounted

const DIALOGUES = {
	"Sean": {
		"start": {
			"text": "Arthur! There you are. I need a favour.",
			"expression": "happy",
			"choices": [
				{
					"text": "What are you on about?",
					"next": "meet_sadie",
					"consequence": "sean_trust"
				},
				{
					"text": "Not now, Sean.",
					"next": "sean_declined",
					"consequence": "sean_distrust"
				}
			]
		},

		"meet_sadie": {
			"text": "Come on, I'll explain on the way. Sadie's over there.",
			"expression": "happy",
			"choices": [
				{
					"text": "All right, let's go.",
					"next": "sadie_question",
					"consequence": "sean_trust"
				}
			]
		},

		"sadie_question": {
			"speaker": "Sadie",
			"text": "Sean! What on earth are you dragging Arthur into?",
			"expression": "shocked",
			"choices": [
				{
					"text": "He said he needed a witness.",
					"next": "sean_explains",
					"consequence": "sean_trust"
				},
				{
					"text": "I've got no idea.",
					"next": "sean_explains",
					"consequence": "sean_distrust"
				}
			]
		},

		"sean_explains": {
			"speaker": "Sean",
			"text": "Now, Sadie, there's no need to get all worked up!",
			"expression": "happy",
			"choices": [
				{
					"text": "You two can sort this out yourselves.",
					"next": "sean_ending",
					"consequence": "sean_distrust"
				},
				{
					"text": "All right, Sean. What's the favour?",
					"next": "sean_ending",
					"consequence": "sean_trust"
				}
			]
		},

		"sean_ending": {
			"speaker": "Sadie",
			"text": "Unbelievable. Both of you.",
			"expression": "upset",
			"choices": []
		},

		"sean_declined": {
			"text": "Suit yourself, Morgan. More glory for me, then.",
			"expression": "shocked",
			"choices": []
		}
	},

	"Sadie": {
		"start": {
			"text": "Morgan. Got a minute? I wanted to ask you something.",
			"expression": "neutral",
			"choices": [
				{
					"text": "What's on your mind?",
					"next": "sadie_talk",
					"consequence": "sadie_trust"
				},
				{
					"text": "Make it quick.",
					"next": "sadie_short",
					"consequence": "sadie_distrust"
				}
			]
		},

		"sadie_talk": {
			"text": "You ever get tired of watching everyone make the same mistakes?",
			"expression": "upset",
			"choices": [
				{
					"text": "More often than I'd like.",
					"next": "sadie_ending",
					"consequence": "sadie_trust"
				},
				{
					"text": "Ain't much we can do about it.",
					"next": "sadie_ending",
					"consequence": "sadie_distrust"
				}
			]
		},

		"sadie_short": {
			"text": "Forget it. I can see you're busy.",
			"expression": "upset",
			"choices": []
		},

		"sadie_ending": {
			"text": "Well, I suppose that's something we can agree on.",
			"expression": "neutral",
			"choices": []
		}
	},

	"Tilly": {
		"start": {
			"text": "Arthur, can I ask you something?",
			"expression": "neutral",
			"choices": [
				{
					"text": "Sure. What's wrong?",
					"next": "tilly_talk",
					"consequence": "tilly_trust"
				},
				{
					"text": "If it's trouble, I'm not interested.",
					"next": "tilly_short",
					"consequence": "tilly_distrust"
				}
			]
		},

		"tilly_talk": {
			"text": "Sometimes I wonder if this gang will ever find somewhere to settle down.",
			"expression": "upset",
			"choices": [
				{
					"text": "Maybe we just ain't built for settling.",
					"next": "tilly_ending",
					"consequence": "tilly_distrust"
				},
				{
					"text": "Everyone deserves a little peace.",
					"next": "tilly_ending",
					"consequence": "tilly_trust"
				}
			]
		},

		"tilly_short": {
			"text": "Never mind, Arthur. It wasn't that important.",
			"expression": "upset",
			"choices": []
		},

		"tilly_ending": {
			"text": "I hope you're right, Arthur. I really do.",
			"expression": "neutral",
			"choices": []
		}
	},

	"Dutch": {
		"start": {
			"text": "Arthur! I was just thinking about the future of this family.",
			"expression": "happy",
			"choices": [
				{
					"text": "That sounds familiar.",
					"next": "dutch_talk",
					"consequence": "dutch_trust"
				},
				{
					"text": "Should I be worried?",
					"next": "dutch_joke",
					"consequence": "dutch_distrust"
				}
			]
		},

		"dutch_talk": {
			"text": "We need faith, Arthur. Faith in ourselves, and in the plan.",
			"expression": "happy",
			"choices": [
				{
					"text": "I reckon we need more than faith.",
					"next": "dutch_ending",
					"consequence": "dutch_distrust"
				},
				{
					"text": "I hear you, Dutch.",
					"next": "dutch_ending",
					"consequence": "dutch_trust"
				}
			]
		},

		"dutch_joke": {
			"text": "Worried? Arthur, you wound me!",
			"expression": "shocked",
			"choices": []
		},

		"dutch_ending": {
			"text": "Good. I knew I could count on you.",
			"expression": "happy",
			"choices": []
		}
	},
	"Arthur": {
		"closing": {
			"text": "Well, that's enough talking for one day. At least I tried.",
			"expression": "neutral",
			"choices": [
				{
					"text": "Finish the day.",
					"next": "colter_results",
					"consequence": "chapter3_complete"
				}
			]
		}
	}
}
