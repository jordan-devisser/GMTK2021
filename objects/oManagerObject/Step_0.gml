if (keyboard_check(ord("R"))) game_restart();

arrayLength = array_length(global.FOLLOWERS);

if (keyboard_check_released(vk_space)) {
	thisLeader = global.FOLLOWERS[arrayLength - 1];
	leaderX = thisLeader.x;
	leaderY = thisLeader.y;
	
	show_debug_message("THISLEADER.X: " + string(thisLeader.x));
	
	// if leader going right
	if (thisLeader.direction == 0) {
		newX = 	leaderX - thisLeader.speed;
		newY = leaderY;
	}
	// if leader going left
	if (thisLeader.direction == 180) {
		newX = leaderX + thisLeader.speed;
		newY = leaderY;
	}
	// if leader going up
	if (thisLeader.direction == 90) {
		newY = leaderY + thisLeader.speed;
		newX = leaderX;
	}
	// if leader going down
	if (thisLeader.direction == 270) {
		newY = leaderY - thisLeader.speed;
		newX = leaderX;
	}

	show_debug_message("NEW.X: " + string(newX));

	thisFollower = instance_create_layer(
										newX,
										newY,
										"Instances",
										oFollower
										);
	global.FOLLOWERS[arrayLength] = thisFollower;
		
	with (thisFollower) {
		myIndex = other.arrayLength;
		sprite_index = spritesArray[floor(random(array_length(spritesArray)))];
	}
}