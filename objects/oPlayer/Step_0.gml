inputLeft = keyboard_check(ord("A"));
inputRight = keyboard_check(ord("D"));
inputUp = keyboard_check(ord("W"));
inputDown = keyboard_check(ord("S"));

// if key is pressed and there is no collision at desired destination, move player
if (inputLeft && !place_meeting(x-speed,y,oBoundary)) direction = 180;
if (inputRight && !place_meeting(x+speed,y,oBoundary)) direction = 0;
if (inputUp && !place_meeting(x,y-speed,oBoundary)) direction = 90;
if (inputDown && !place_meeting(x,y+speed,oBoundary)) direction = 270;

show_debug_message("PLAYER DIRECTION: " + string(direction));

// continue to coast in player's last direction, or bounce opposite direction in
// the case of a collision with oBoundary (parent object of oFurniture)
//if (lastPosX > x && !place_meeting(x-speed,y,oBoundary)) {
//	direction = 180;
//} else if (place_meeting(x-speed,y,oBoundary)) {
//	direction = 0;
//}

//if (lastPosX < x && !place_meeting(x+speed,y,oBoundary)) {
//	direction = 0;
//} else if (place_meeting(x+speed,y,oBoundary)) {
//	direction = 180;	
//}

//if (lastPosY > y && !place_meeting(x,y-speed,oBoundary)) {
//	direction = 90;
//} else if (place_meeting(x,y-speed,oBoundary)) {
//	direction = 270;
//}

//if (lastPosY < y && !place_meeting(x,y+speed,oBoundary)) {
//	direction = 270;
//} else if (place_meeting(x,y+speed,oBoundary)) {
//	direction = 90;
//}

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

