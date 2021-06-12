if (global.ROOM1_DOOR2_OPEN && y < 384) { // if door is opening, progress animation to 384
	global.ROOM1_DOOR2_TRIGGERABLE = false;
	y++;
} else if (!global.ROOM1_DOOR2_OPEN && y > 128) { // if door is closing, regress animation to 128
	global.ROOM1_DOOR2_TRIGGERABLE = false;
	y--;
}

if (global.ROOM1_DOOR2_OPEN && y >= 384) {
	global.ROOM1_DOOR2_TRIGGERABLE = true;
} else if (!global.ROOM1_DOOR2_OPEN && y <= 128) {
	global.ROOM1_DOOR2_TRIGGERABLE = true;
}