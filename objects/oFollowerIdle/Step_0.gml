//if (place_meeting(x,y,oPlayer) || place_meeting(x,y,oFollower)) {
//	arrayLength = array_length(global.FOLLOWERS);
	
//	thisLeader = global.FOLLOWERS[arrayLength - 1];
//	leaderX = thisLeader.x;
//	leaderY = thisLeader.y;
	
//	if (thisLeader.direction == 0) {
//		newX = 	leaderX - thisLeader.speed;
//		newY = leaderY;
//	}
//	if (thisLeader.direction == 180) {
//		newX = leaderX + thisLeader.speed;
//		newY = leaderY;
//	}
//	if (thisLeader.direction == 90) {
//		newY = leaderY - thisLeader.speed;
//		newX = leaderX;
//	}
//	if (thisLeader.direction == 270) {
//		newY = leaderY + thisLeader.speed;
//		newX = leaderX;
//	}

//	thisFollower = instance_create_layer(
//										newX,
//										newY,
//										"Instances",
//										oFollower
//										);
//	global.FOLLOWERS[arrayLength] = thisFollower;
		
//	with (thisFollower) {
//		myIndex = other.arrayLength;
//		sprite_index = other.sprite_index;
//	}
	
//	instance_destroy();
//}
