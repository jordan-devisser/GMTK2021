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

myLeader = global.FOLLOWERS[myIndex - 1];
waypoint = ds_queue_head(myLeader.myQueueXY);


if (waypoint != undefined) {
	waypointX = waypoint[0];
	waypointY = waypoint[1];

	show_debug_message("follower X: " + string(x) + " follower Y: " + string(y));
	show_debug_message("waypoint this ^ time: " + string(waypoint));
	if (waypointX == x && waypointY == y) {
	
		show_debug_message("hit waypoints!");
	
		nextWaypoint = ds_queue_dequeue(myLeader.myQueueXY)
		direction = ds_queue_dequeue(myLeader.myQueueDir);
	
		if (array_length(global.FOLLOWERS) > myIndex + 1) {
			ds_queue_enqueue(myQueueXY, nextWaypoint);
			ds_queue_enqueue(myQueueDir, direction);
		}
	}
}