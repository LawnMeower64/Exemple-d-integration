distance = point_distance(x, y, obj_player.x, obj_player.y);
angle = point_direction(x, y, obj_player.x, obj_player.y);

var arrowLength = clamp(distance, 30, 200);
	
var powerPercent = (arrowLength - 30) / 30;
	
var minPower = 5;
var maxPower = 40;
var powerVal = minPower + (powerPercent * (maxPower - minPower));
	
var impulseX = lengthdir_x(powerVal, angle);
var impulseY = lengthdir_y(powerVal, angle);
    
physics_apply_impulse(x, y, impulseX, impulseY);

alarm[0] = 60;