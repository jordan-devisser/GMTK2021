lastPosX = x;
lastPosY = y;

speed = 30;

show_debug_message("FOLLOWER.X: " + string(x));

collideThreshold = 60;

spritesArray = [sFollowAinsley, 
				sFollowBoots, 
				sFollowLegs, 
				sFollowOld, 
				sFollowPants, 
				sFollowHoops, 
				sFollowCheeks,
				sFollowNose,
				sFollowHat];

// on instantiation, oFollower objects are given an
// instance variable 'myIndex' which stores the index
// they occupy in the conga line array.