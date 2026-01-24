
depth = -10;
self.image_angle = 0; // il suffisait juste de le mettre avant le draw ...
draw_self();

<<<<<<< HEAD
=======

>>>>>>> refs/remotes/origin/main
function updateColorDependingOnStep(arrowLength) {
    var color;
    
    if (arrowLength <= 110) {
        var t = (arrowLength - 30) / (110 - 30);
        color = merge_color(c_lime, c_yellow, t);
    } else if (arrowLength <= 200) {
        var t = (arrowLength - 110) / (200 - 110);
        color = merge_color(c_yellow, c_red, t);
    }
    
    return color;
}

if (boxIsPressed && variable_instance_exists(id, "distance")) {
    var arrowLength = clamp(distance, 30, 200);
	
	var arrowColor = updateColorDependingOnStep(arrowLength); // jsp pk il est pas content lui
    
    // le tete
    draw_sprite_ext(spr_arrowhead, 0, centerX, centerY, 
                    1, 1, angle - 90, arrowColor, 1);
    
    // le pied
    var feetX = centerX - lengthdir_x(arrowLength, angle);
    var feetY = centerY - lengthdir_y(arrowLength, angle);
    draw_sprite_ext(spr_arrowfeet, 0, feetX, feetY, 
                1, 1, angle - 90, arrowColor, 1);
    
    // le pas tete et pas pied
    var bodyHeight = sprite_get_height(spr_arrowbody);
    var bodyScale = max((arrowLength / bodyHeight) - 1, 0.1);
    
    var arrowBody = draw_sprite_ext(spr_arrowbody, 0, (centerX + feetX) / 2, (centerY + feetY) / 2, 
				1, bodyScale, angle - 90, arrowColor, 1);
				
	self.image_xscale = 1 + abs(dcos(angle)) * (arrowLength / 400);
	self.image_yscale = 1 + abs(dsin(angle)) * (arrowLength / 400);

	
    show_debug_message("Distance: " + string(distance) + ", Angle: " + string(angle));
}