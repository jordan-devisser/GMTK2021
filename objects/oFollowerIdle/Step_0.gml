if (place_meeting(x,y,oPlayer) || place_meeting(x,y,oFollower)) {
	arrayLength = array_length(global.FOLLOWERS);
	
		thisFollower = instance_create_layer(
											global.FOLLOWERS[arrayLength-1].x+30,
											global.FOLLOWERS[arrayLength-1].y+30,
											"Instances",
											oFollower
											);
		global.FOLLOWERS[arrayLength] = thisFollower;
		
	with (thisFollower) {
		myIndex = other.arrayLength;
		sprite_index = other.sprite_index;
	}
	
	instance_destroy();
}