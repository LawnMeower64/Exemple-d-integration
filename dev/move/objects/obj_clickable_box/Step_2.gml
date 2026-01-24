mouseLeftButtonHeld = mouse_check_button(mb_left);

function mouseIsInsideBox() {
	return (mouse_x <= x + sprite_width &&
			mouse_x >= x &&
			mouse_y <= y + sprite_height &&
			mouse_y >= y );
}

if (mouseIsInsideBox()) {
	cursor_sprite = spr_cursor_selecting;
}

if (mouseLeftButtonHeld && mouseIsInsideBox()) {
	audio_play_sound(snd_break, 1, false);
	instance_destroy(id);
}