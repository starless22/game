extends RefCounted

const DIALOGUES = {
	"John": {
		"start": {
			"text": "Well, Arthur? What is it?",
			"expression": "neutral",
			"choices": [
				{"text": "Just checking on you.", "next": "friendly", "consequence": "john_trust"},
				{"text": "Nothing important.", "next": "rude", "consequence": "john_distrust"}
			]
		},
		"friendly": {
			"text": "Well, that's mighty kind of you.",
			"expression": "happy",
			"choices": []
		},
		"rude": {
			"text": "Then quit wasting my time.",
			"expression": "upset",
			"choices": []
		},
		"fishing_pole_found": {
			"text": "Found Jack's fishing pole lying around. Thought you might want to know.",
			"expression": "neutral",
			"choices": [
				{"text": "You ought to spend more time with the boy.", "next": "john_confronted", "consequence": "john_distrust"},
				{"text": "Jack misses going fishing with you.", "next": "john_gentle", "consequence": "john_trust"}
			]
		},
		"john_confronted": {
			"text": "You reckon I don't know that, Arthur? I ain't exactly proud of it.",
			"expression": "upset",
			"choices": []
		},
		"john_gentle": {
			"text": "Yeah... I suppose I could take him fishing sometime.",
			"expression": "neutral",
			"choices": []
		},
	},

	"Lenny": {
		"start": {
			"text": "Hey, Arthur. Everything alright?",
			"expression": "neutral",
			"choices": [
				{"text": "How are you holding up?", "next": "friendly", "consequence": "lenny_trust"},
				{"text": "I've got other things to do.", "next": "rude", "consequence": "lenny_distrust"}
			]
		},
		"friendly": {
			"text": "I'm doing alright, thanks for asking.",
			"expression": "happy",
			"choices": []
		},
		"rude": {
			"text": "Right. See you around, then.",
			"expression": "upset",
			"choices": []
		},
		"father_list_found": {
			"text": "Well, I'll be... That's my pa's handwriting. Haven't seen that in a long while.",
			"expression": "surprised",
			"choices": [
				{"text": "You want to tell me about him?", "next": "father_list_response", "consequence": "lenny_trust"},
				{"text": "Didn't mean to pry.", "next": "father_list_response", "consequence": "lenny_neutral"}
			]
		},

		"father_list_response": {
			"text": "He was a hard man, but he taught me a thing or two. Funny what you find lying around camp, ain't it?",
			"expression": "happy",
			"choices": []
		},
	},

	"MaryBeth": {
		"start": {
			"text": "Arthur! Surely you've got a moment?",
			"expression": "happy",
			"choices": [
				{"text": "Of course. What's on your mind?", "next": "friendly", "consequence": "marybeth_trust"},
				{"text": "Not right now.", "next": "rude", "consequence": "marybeth_distrust"}
			]
		},
		"friendly": {
			"text": "I knew you'd listen. Thank you. Actually, I've misplaced my favourite pen. I can't seem to find it anywhere.",
			"expression": "upset",
			"choices": [
				{"text": "I'll keep an eye out for it.", "next": "pen_quest", "consequence": "marybeth_trust"},
				{"text": "I'm sure it'll turn up.", "next": "no_pen_quest", "consequence": "marybeth_neutral"}
			]
		},
		"no_pen_quest": {
			"text": "I suppose you're right. It'll turn up eventually.",
			"expression": "neutral",
			"choices": []
		},
		"pen_quest": {
			"text": "Oh, would you? I'd be ever so grateful!",
			"expression": "happy",
			"choices": []
		},
		"rude": {
			"text": "Oh. Well, perhaps another time.",
			"expression": "upset",
			"choices": []
		},
		"pen_return": {
			"text": "Arthur! You found it! I thought it was gone for good. Thank you! I do love writing, you know. It's one of my favourite pastimes.",
			"expression": "happy",
			"choices": [
				{"text": "You write often?", "next": "hobby", "consequence": "marybeth_trust"}
			]
		},
		"hobby": {
			"text": "Whenever I can. Stories, little poems... Sometimes I write just to make sense of things.",
			"expression": "happy",
			"choices": [
				{"text": "How are you settling in, Mary-Beth?", "next": "sadie_request", "consequence": "marybeth_trust"}
			]
		},
		"sadie_request": {
			"text": "I'm doing quite well, thank you. Though I do worry about Sadie. Perhaps you could check on her?",
			"expression": "upset",
			"choices": [
				{"text": "I'll go talk to her.", "next": "sadie_quest", "consequence": "marybeth_trust"}
			]
		},
		"sadie_quest": {
			"text": "Thank you, Arthur. I think she'd appreciate it.",
			"expression": "happy",
			"choices": []
		}
	},

	"Sadie": {
		"start": {
			"text": "What is it, Arthur?",
			"expression": "neutral",
			"choices": [
				{"text": "Just wanted to check on you.", "next": "friendly", "consequence": "sadie_trust"},
				{"text": "Easy, I'm only talking.", "next": "rude", "consequence": "sadie_distrust"}
			]
		},
		"friendly": {
			"text": "Well... I appreciate that.",
			"expression": "happy",
			"choices": []
		},
		"rude": {
			"text": "I don't have time for this.",
			"expression": "upset",
			"choices": []
		},
		"marybeth_request": {
			"text": "Mary-Beth sent you, did she? I suppose she's worried about me. That's kind of her.",
			"expression": "neutral",
			"choices": [
				{"text": "She just wanted to make sure you're alright.", "next": "request_response", "consequence": "sadie_trust"}
			]
		},
		"request_response": {
			"text": "Well, I'm managing. Tell her I appreciate it, but she needn't worry so much.",
			"expression": "happy",
			"choices": []
		},
	},

	"Arthur": {
		"closing": {
			"text": "Reckon that's enough for today.",
			"choices": [
				{"text": "Finish for today.", "next": "colter_results", "consequence": "chapter_complete"}
			]
		}
	}
}
