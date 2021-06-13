if (
	place_meeting(x,y,oPlayer) ||
	place_meeting(x,y,oFollower)) {
	
	with(doorID) {
		
		if (status == "open") {
			status = "closed";
		} else if (status == "closed") {
			status = "open";
		}
		
	}
	
}