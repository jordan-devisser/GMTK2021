if (place_meeting(x,y,oPlayer) || place_meeting(x,y,oFollower)) {
	arrayLength = array_length(global.FOLLOWERS);
	spawnDistance = global.MANAGER.spawnDistance;
	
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

		spriteNormal = other.sprite_index;
		sprite_index = spriteNormal;
		spriteKickL = getKickSprite("L", spriteNormal);
		spriteKickR = getKickSprite("R", spriteNormal);

		direction = global.FOLLOWERS[myIndex - 1].lastDirection;
	}
	
	instance_destroy();
}
