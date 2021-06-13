counter--;

if ((place_meeting(x,y,oPlayer) || place_meeting(x,y,oFollower)) && created == 1) {
	created--;
	thisChaCha = instance_create_layer(x,y,"Instances",oChaChaTimer);
	
	with (thisChaCha) {
		trigger = other.id;	
	}
	
}

if (counter = 0) {
	created = 1;
	sprite_index = spriteNormal;
}