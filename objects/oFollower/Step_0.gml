direction = global.FOLLOWERS[myIndex - 1].lastDirection;
		
		
show_debug_message("FOLLOWER DIRECTION: " + string(direction));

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