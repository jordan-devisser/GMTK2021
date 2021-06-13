inputLeft = keyboard_check(ord("A"));
inputRight = keyboard_check(ord("D"));
inputUp = keyboard_check(ord("W"));
inputDown = keyboard_check(ord("S"));

// continue to coast in player's last direction, or bounce opposite direction in
// the case of a collision with oBoundary (parent object of oFurniture)
if (lastPosX > x && !place_meeting(x-speed,y,oBoundary)) {
	newDirection = 180;
} else if (place_meeting(x-speed,y,oBoundary)) {
	newDirection = 0;
}

if (lastPosX < x && !place_meeting(x+speed,y,oBoundary)) {
	newDirection = 0;
} else if (place_meeting(x+speed,y,oBoundary)) {
	newDirection = 180;	
}

if (lastPosY > y && !place_meeting(x,y-speed,oBoundary)) {
	newDirection = 90;
} else if (place_meeting(x,y-speed,oBoundary)) {
	newDirection = 270;
}

if (lastPosY < y && !place_meeting(x,y+speed,oBoundary)) {
	newDirection = 270;
} else if (place_meeting(x,y+speed,oBoundary)) {
	newDirection = 90;
}

// if key is pressed and there is no collision at desired destination, move player
if (inputLeft && !place_meeting(x-speed,y,oBoundary)) {
	newDirection = 180;
}
else if (inputRight && !place_meeting(x+speed,y,oBoundary)) {
	newDirection = 0;
}
else if (inputUp && !place_meeting(x,y-speed,oBoundary)) {
	newDirection = 90;
}
else if (inputDown && !place_meeting(x,y+speed,oBoundary)) {
	newDirection = 270;
}

if (newDirection != direction) {
	if (array_length(global.FOLLOWERS) > 1) {
		ds_queue_enqueue(myQueueXY, [x, y]);
		ds_queue_enqueue(myQueueDir, newDirection);
		show_debug_message("waypoint x and y set by player: " + string(x) + " " + string(y));
	}
	
	direction = newDirection;
}

// check for collision with furniture, deduct points if one-second timer
// is complete
if ((place_meeting(x+speed,y,oFurniture)) ||
	(place_meeting(x-speed,y,oFurniture)) ||
	(place_meeting(x,y+speed,oFurniture)) ||
	(place_meeting(x,y-speed,oFurniture))) && 
	( collideThreshold >= 60 ) {
		global.POINTS -= 100;
		collideThreshold = 0;
}

collideThreshold++;

if (sprite_index != spriteNormal) {
	spriteTimer--;
	
	if (spriteTimer <= 0) {
		sprite_index = spriteNormal;
		spriteTimer = kickAnimationTime;
	}
}