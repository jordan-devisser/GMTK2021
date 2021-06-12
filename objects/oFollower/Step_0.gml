// a given follower object will always follow the object at
// array position n-1 in the master conga line array
followDirection = point_direction(
							x,y,
							global.FOLLOWERS[myIndex - 1].x,
							global.FOLLOWERS[myIndex - 1].y
							);
							
direction = followDirection;
							
// continue to coast in player's last direction, or bounce opposite direction in
// the case of a collision with oBoundary (parent object of oFurniture)
if (lastPosX > x && !place_meeting(x-speed,y,oBoundary)) {
	direction = followDirection;
} else if (place_meeting(x-speed,y,oBoundary)) {
	direction = 0;
}

if (lastPosX < x && !place_meeting(x+speed,y,oBoundary)) {
	direction = followDirection;
} else if (place_meeting(x+speed,y,oBoundary)) {
	direction = 180;	
}

if (lastPosY > y && !place_meeting(x,y-speed,oBoundary)) {
	direction = followDirection;
} else if (place_meeting(x,y-speed,oBoundary)) {
	direction = 270;
}

if (lastPosY < y && !place_meeting(x,y+speed,oBoundary)) {
	direction = followDirection;
} else if (place_meeting(x,y+speed,oBoundary)) {
	direction = 90;
}
							
// check for collision, if threshold is met, deduct points and restart
// threshold counter. increment counter each step (threshold 60 = 1
// deduction per second colliding)
if ((place_meeting(x+speed,y,oFurniture)) ||
	(place_meeting(x-speed,y,oFurniture)) ||
	(place_meeting(x,y+speed,oFurniture)) ||
	(place_meeting(x,y-speed,oFurniture))) && 
	( collideThreshold >= 60 ) {
		global.POINTS -= 100;
		collideThreshold = 0;
}