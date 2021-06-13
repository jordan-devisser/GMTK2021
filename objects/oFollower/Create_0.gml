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

myQueueXY = ds_queue_create();
myQueueDir = ds_queue_create();