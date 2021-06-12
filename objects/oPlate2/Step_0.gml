if (global.ROOM1_DOOR2_TRIGGERABLE) {
	// on collision with player or follower, flip door between open/closed
	if (place_meeting(x,y,oPlayer) || place_meeting(x,y,oFollower)) {
		global.ROOM1_DOOR2_OPEN = !global.ROOM1_DOOR2_OPEN;	
	}
}