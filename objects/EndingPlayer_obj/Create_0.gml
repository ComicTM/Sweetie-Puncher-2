// The full text to be displayed
full_text = ""

// The text currently displayed on screen
displayed_text = "";

// Index of the next character to add to displayed_text
char_index = 0;

// Speed at which characters appear (e.g., 5 steps per character)
text_speed = 15;

// Counter for the text speed
text_timer = text_speed;

Switch_text = 0
audio_playing = 0

typewriter_sounds = [typewriter_1, typewriter_2, typewriter_3, typewriter_4, typewriter_5, typewriter_6, typewriter_7, typewriter_8, typewriter_9]

switch (Switch_text) {
	case 0: {
		full_text = "Wait something is wrong     "
		break
	}
}