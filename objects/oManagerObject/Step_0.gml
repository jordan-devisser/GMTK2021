arrayLength = array_length(global.FOLLOWERS);

if (keyboard_check_released(vk_space)) {
		thisFollower = instance_create_layer(
											global.FOLLOWERS[arrayLength-1].x+30,
											global.FOLLOWERS[arrayLength-1].y+30,
											"Instances",
											oFollower
											);
		global.FOLLOWERS[arrayLength] = thisFollower;
		
		with (thisFollower) {
			myIndex = other.arrayLength;
			sprite_index = spritesArray[floor(random(array_length(spritesArray)))];
		}
}