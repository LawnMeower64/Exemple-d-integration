plr = obj_player;

var playerDirection = point_direction(x, y, plr.x, plr.y);
var accel = 0.3;

hspeed += lengthdir_x(accel, playerDirection);
vspeed += lengthdir_y(accel, playerDirection);

var currentSpeed = point_distance(0, 0, hspeed, vspeed);

if (currentSpeed > moveSpeed) {
    var speedFactor = moveSpeed / currentSpeed;
    hspeed *= speedFactor;
    vspeed *= speedFactor;
}

x += hspeed;
y += vspeed;


function isPlayerInEnemy() {
	return (
		x <= plr.x &&
		x >= plr.x - plr.sprite_width &&
		y <= plr.y &&
		y >= plr.y - plr.sprite_height
	);
}

if (isPlayerInEnemy() && !DEATH) {
	DEATH = true;
	audio_play_sound(snd_death, 5, false);
	
	var cam = view_camera[0];
	var cam_x = camera_get_view_x(cam);
	var cam_y = camera_get_view_y(cam);
	var cam_height = camera_get_view_height(cam);
	
	var scr = instance_create_layer(cam_x, cam_y, "Instances", obj_death);
	scr.image_xscale = 1;
	scr.image_yscale = 1;
	scr.image_alpha = 1;
	
	with (plr) {
		STOP_CAMERA = true;
	}
	
	
	waitThen(.6, function() {
		room_goto(plr.currentLevel);
		DEATH = false;
	});
}