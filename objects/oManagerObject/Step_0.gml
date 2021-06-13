if (keyboard_check(ord("R"))) game_restart();

arrayLength = array_length(global.FOLLOWERS);

if (keyboard_check_released(vk_space)) {
	thisLeader = global.FOLLOWERS[arrayLength - 1];
	leaderX = thisLeader.x;
	leaderY = thisLeader.y;
	
	// if leader going right
	if (thisLeader.direction == 0) {
		newX = 	leaderX - spawnDistance;
		newY = leaderY;
	}
	// if leader going left
	if (thisLeader.direction == 180) {
		newX = leaderX + spawnDistance;
		newY = leaderY;
	}
	// if leader going up
	if (thisLeader.direction == 90) {
		newY = leaderY + spawnDistance;
		newX = leaderX;
	}
	// if leader going down
	if (thisLeader.direction == 270) {
		newY = leaderY - spawnDistance;
		newX = leaderX;
	}

	thisFollower = instance_create_layer(
										newX,
										newY,
										"Instances",
										oFollower
										);
	global.FOLLOWERS[arrayLength] = thisFollower;
		
	with (thisFollower) {
		myIndex = other.arrayLength;
		spriteNormal = spritesArray[floor(random(array_length(spritesArray)))];
		spriteKickL = getKickSprite("L", spriteNormal);
		spriteKickR = getKickSprite("R", spriteNormal);
		sprite_index = spriteNormal;
		
		direction = global.FOLLOWERS[myIndex - 1].lastDirection;
		
		
	}
}