plr = obj_player;

function isPlayerInFlag() {
	return (
		x <= plr.x &&
		x >= plr.x - plr.sprite_width &&
		y <= plr.y &&
		y >= plr.y - plr.sprite_height
	);
}

if (!variable_instance_exists(id, "inCutscene")) {
	inCutscene = false;
}

if (!inCutscene && isPlayerInFlag()) {
	inCutscene = true;
	
	show_debug_message("HOLA");
	
	FillGUI(.25, .5, 0.25, #FFFFFF);
	
	audio_play_sound(snd_win, 5, false);
	
	waitThen(.75, function() {
		if (variable_instance_exists(id, "LevelTP") && id.LevelTP != noone) {
			plr.currentLevel = id.LevelTP;
			room_goto(id.LevelTP);
		}
	});
	
}