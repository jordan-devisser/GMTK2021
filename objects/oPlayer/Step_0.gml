inputLeft = keyboard_check(ord("A"));
inputRight = keyboard_check(ord("D"));
inputUp = keyboard_check(ord("W"));
inputDown = keyboard_check(ord("S"));

// if key is pressed and there is no collision at desired destination, move player
if (inputLeft && !place_meeting(x-playerSpeed,y,oBoundary)) x -= playerSpeed;
if (inputRight && !place_meeting(x+playerSpeed,y,oBoundary)) x += playerSpeed;
if (inputUp && !place_meeting(x,y-playerSpeed,oBoundary)) y -= playerSpeed;
if (inputDown && !place_meeting(x,y+playerSpeed,oBoundary)) y += playerSpeed;

// continue to coast in player's last direction, or bounce opposite direction in
// the case of a collision with oBoundary (parent object of oFurniture)
if (lastPosX > x && !place_meeting(x-playerSpeed,y,oBoundary)) {
	direction = 180;
} else if (place_meeting(x-playerSpeed,y,oBoundary)) {
	direction = 0;
}

if (lastPosX < x && !place_meeting(x+playerSpeed,y,oBoundary)) {
	direction = 0;
} else if (place_meeting(x+playerSpeed,y,oBoundary)) {
	direction = 180;	
}

if (lastPosY > y && !place_meeting(x,y-playerSpeed,oBoundary)) {
	direction = 90;
} else if (place_meeting(x,y-playerSpeed,oBoundary)) {
	direction = 270;
}

if (lastPosY < y && !place_meeting(x,y+playerSpeed,oBoundary)) {
	direction = 270;
} else if (place_meeting(x,y+playerSpeed,oBoundary)) {
	direction = 90;
}

// check for collision with furniture, deduct points if one-second timer
// is complete
if ((place_meeting(x+playerSpeed,y,oFurniture)) ||
	(place_meeting(x-playerSpeed,y,oFurniture)) ||
	(place_meeting(x,y+playerSpeed,oFurniture)) ||
	(place_meeting(x,y-playerSpeed,oFurniture))) && 
	( collideThreshold >= 60 ) {
		global.POINTS -= 100;
		collideThreshold = 0;
}

collideThreshold++;

