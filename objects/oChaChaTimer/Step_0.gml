countdown--;

trigger.sprite_index = trigger.spriteFlash;

left = keyboard_check_pressed(vk_left);
right = keyboard_check_pressed(vk_right);
up = keyboard_check_pressed(vk_up);
down = keyboard_check_pressed(vk_down);

if (inputsMade < 6 &&
	(left ||
	right ||
	up ||
	down)
	) {
		inputsMade++;
		
		if (inputsMade < 5) {
			thisCha = instance_create_layer(oPlayer.x+50,oPlayer.y-50,"Instances",oChaLetters);	
			with (thisCha) sprite_index = sChaLittle;
		} else if (inputsMade == 5) {
			thisCha = instance_create_layer(oPlayer.x+50,oPlayer.y-50,"Instances",oChaLetters);	
			with (thisCha) sprite_index = sChaLarge;	
		} else {
			thisCha = instance_create_layer(oPlayer.x+50,oPlayer.y-50,"Instances",oChaLetters);	
			with (thisCha) sprite_index = sChaLargeExcl;		
		}
		
		thisInput = -1;
		
		if (left) {
			thisInput = "left";		
		} else if (right) {
			thisInput = "right";	
		} else if (up) {
			thisInput = "up";
		} else if (down) {
			thisInput = "down";	
		}
		
		show_debug_message("Step made: " + thisInput);
		inputsArray[inputsMade - 1] = thisInput;
		
}
	
if (countdown <= 0) {
		
	for (i = 0; i < 6; i++) {
		if (chaChaArray[i] == inputsArray[i]) {
			chaChaScore++;	
		}
	}
	
	if (chaChaScore == 6) {
		show_debug_message("SUCCESSFUL CHA CHA!");
		
		for (i = 0; i < array_length(global.FOLLOWERS); i++) {
			thisPerson = global.FOLLOWERS[i];
			
			if (global.KICK_DIR == 0) {
				thisPerson.sprite_index = thisPerson.spriteKickL;
				global.KICK_DIR = 1;
			} else if (global.KICK_DIR == 1) {
				thisPerson.sprite_index = thisPerson.spriteKickL;
				global.KICK_DIR = 0;
			}
		}
		
		trigger.sprite_index = trigger.spriteSuccess;
	} else {
		show_debug_message("UNSUCCESSFUL CHA CHA...");
		trigger.sprite_index = trigger.spriteNormal;
	}
		
	instance_destroy();
		
}