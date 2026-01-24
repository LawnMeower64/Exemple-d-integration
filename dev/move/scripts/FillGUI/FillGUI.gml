function tweenPos(element, tweenTimeSeconds, targetPosX, targetPosY) {
	element.tweenStartX = element.x;
	element.tweenStartY = element.y;
	
	element.tweenStopX = targetPosX;
	element.tweenStopY = targetPosY;
	
	element.tweenTime = max(1, tweenTimeSeconds * game_get_speed(gamespeed_fps));
	element.tweenTimer = 0;
	
	element.tweenActive = true;
}

function waitThen(seconds, callback) {
    alarm[0] = game_get_speed(gamespeed_fps) * seconds;
    _wait_callback = callback;
}


function FillGUI(appearTime, waitTime, goTime, color) {
	with (obj_player) {
		STOP_CAMERA = true;
		CAN_CONTROL = false;
	}
	
	var cam = view_camera[0];
	var cam_x = camera_get_view_x(cam);
	var cam_y = camera_get_view_y(cam);
	var cam_height = camera_get_view_height(cam);
	
	var scr = instance_create_layer(cam_x, cam_y + cam_height, "Instances", obj_screen);
	scr.image_xscale = 1;
	scr.image_yscale = 1;
	scr.image_alpha = 1;
	scr.image_blend = color;
	
	tweenPos(scr, goTime, cam_x, cam_y);
	
	scr.nextTweenX = cam_x;
	scr.nextTweenY = cam_y - (cam_height * 2);
	scr.nextTweenTime = goTime;
	scr.alarm[0] = (appearTime + waitTime) * game_get_speed(gamespeed_fps);
}