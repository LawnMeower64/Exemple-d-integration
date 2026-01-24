mouseLeftButtonHeld = mouse_check_button(mb_left);

middleWidth = self.sprite_width;   // on n'aime pas la redondance   @palleja ou es tu
middleHeight = self.sprite_height;

function mouseIsInBox() {
	return (mouse_x >= x - middleWidth &&
			mouse_x <= x + middleWidth &&
			mouse_y >= y - middleHeight &&
			mouse_y <= y + middleHeight);
}

/*function isTouchingWall() {
	var nearestBlock = instance_nearest(x, y, obj_block_parent);
	
	show_debug_message("riz cordonnees: {0}, {1}", nearestBlock.x, nearestBlock.y);
	 
	return (x + middleWidth >= nearestBlock.x - (nearestBlock.sprite_width / 2) &&
			x - middleWidth <= x + (nearestBlock.sprite_width / 2) &&
			y >= y - (nearestBlock.sprite_height / 2) &&
			y <= y + (nearestBlock.sprite_height / 2));
}*/



if (!variable_instance_exists(id, "boxIsPressed")) {
    boxIsPressed = false;
}

if (mouseIsInBox() || boxIsPressed) {
	cursor_sprite = spr_cursor_selecting;
} else {
	cursor_sprite = spr_cursor_default;
}

if (mouseLeftButtonHeld && mouseIsInBox() && !boxIsPressed && CAN_CONTROL) {
	boxIsPressed = true;
}


if (boxIsPressed) {
	centerX = x;
    centerY = y;
    distance = point_distance(mouse_x, mouse_y, centerX, centerY);
    angle = point_direction(mouse_x, mouse_y, centerX, centerY);
}


if (!mouseLeftButtonHeld && boxIsPressed) {
	if (!CAN_CONTROL) { return; }
	var arrowLength = clamp(distance, 30, 200);
	
	if (arrowLength < 40) {
		boxIsPressed = false;
		return;
	}
	
    var powerPercent = (arrowLength - 30) / 30;
	
    var minPower = 5;
    var maxPower = 75;
    var powerVal = minPower + (powerPercent * (maxPower - minPower));
	
    var impulseX = lengthdir_x(powerVal, angle);
    var impulseY = lengthdir_y(powerVal, angle);
    
    physics_apply_impulse(x, y, impulseX, impulseY);
    
    boxIsPressed = false;
	
	alarm[1] = 60; // cooldown du tir / boing (si tu veux)

	audio_play_sound(snd_boing, 1, false);
	
	self.image_xscale = 1;
	self.image_yscale = 1;
}



if (!mouseLeftButtonHeld || !CAN_CONTROL) {
    boxIsPressed = false;
}


/*if(place_meeting(x,y,obj_border)){
	sprite_index=persoBressomhit;	
}

if(!place_meeting(x,y,obj_block) && variable_instance_exists(id, "IdlePersoBressom")){
	sprite_index=IdlePersoBressom;
}*/

// Si on touche le mur : lancer HIT une seule fois


// Si on n'est pas lock : animation normale (idle)
if (!anim_lock) {
    sprite_index = IdlePersoBressom;
}



/*

if(!place_meeting(x,y,obj_block) && variable_instance_exists(id, "IdlePersoBressom")){
	sprite_index=IdlePersoBressom;

}


*/



/*if (isTouchingWall()) {
	show_debug_message("je suis toucheeeeeeeee");
}*/