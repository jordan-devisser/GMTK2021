clickTimer--;

if ((place_meeting(x,y,oPlayer) || place_meeting(x,y,oFollower))
	&& clickTimer <= 0) {
		
	clickTimer = 120;
	
	with(doorID) {
		
		if (y == closedPos) {
			y = openPos;
		} else if (y == openPos) {
			y = closedPos;
		}
		
	}
	
}