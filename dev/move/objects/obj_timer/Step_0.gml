if (!variable_instance_exists(id, "steps")) {
	steps = 0;
}

steps += 1;

ms += delta_time;

if (steps >= game_get_speed(gamespeed_fps)) {
	steps = 0;
	ms = 0;
	seconds += 1;

	if seconds >= 60 {
		seconds = 0;
		minutes += 1;
	}
}