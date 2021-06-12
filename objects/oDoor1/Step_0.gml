if (global.ROOM1_DOOR1_OPEN && y < 896) { // if door is opening, progress animation to 384
	global.ROOM1_DOOR1_TRIGGERABLE = false;
	y++;
} else if (!global.ROOM1_DOOR1_OPEN && y > 1016) { // if door is closing, regress animation to 128
	global.ROOM1_DOOR1_TRIGGERABLE = false;
	y--;
}

if (global.ROOM1_DOOR1_OPEN && y >= 896) {
	global.ROOM1_DOOR1_TRIGGERABLE = true;
} else if (!global.ROOM1_DOOR1_OPEN && y <= 1016) {
	global.ROOM1_DOOR1_TRIGGERABLE = true;
}