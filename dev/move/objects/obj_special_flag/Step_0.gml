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
	
	game_end();
}