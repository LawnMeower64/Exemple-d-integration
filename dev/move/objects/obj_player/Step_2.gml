mouseRightButtonHeld = mouse_check_button(mb_right);

var canLook = true;

var _cam = view_camera[0];
var _cam_width = camera_get_view_width(_cam);
var _cam_height = camera_get_view_height(_cam);

var _cam_x = x - _cam_width / 2;
var _cam_y = y - _cam_height / 2;

if (mouseRightButtonHeld) {
	canLook = false;
}

//show_debug_message("aaa: {0}", STOP_CAMERA);

if (canLook && !STOP_CAMERA) {
	camera_set_view_pos(_cam, _cam_x, _cam_y);
	camPosX = _cam_x;
	camPosY = _cam_y;
} else {
	
}