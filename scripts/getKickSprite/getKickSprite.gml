function getKickSprite(dir, sprite){

	if (dir == "L") {
		
		switch (sprite) {
			case sFollowAinsley:
				return sFollowAinsleyKickL;
				break;
			case sFollowBoots:
				return sFollowBootsKickL;
				break;
			case sFollowCheeks:
				return sFollowCheeksKickL;
				break;
			case sFollowHat:
				return sFollowHatKickL;
				break;
			case sFollowHoops:
				return sFollowHoopsKickL;
				break;
			case sFollowLegs:
				return sFollowLegsKickL;
				break;
			case sFollowNose:
				return sFollowNoseKickL;
				break;
			case sFollowOld:
				return sFollowOldKickL;
				break;
			case sFollowPants:
				return sFollowPantsKickL;
				break;
		}
		
	}
	
	else if (dir == "R") {
		
		switch (sprite) {
			case sFollowAinsley:
				return sFollowAinsleyKickR;
				break;
			case sFollowBoots:
				return sFollowBootsKickR;
				break;
			case sFollowCheeks:
				return sFollowCheeksKickR;
				break;
			case sFollowHat:
				return sFollowHatKickR;
				break;
			case sFollowHoops:
				return sFollowHoopsKickR;
				break;
			case sFollowLegs:
				return sFollowLegsKickR;
				break;
			case sFollowNose:
				return sFollowNoseKickR;
				break;
			case sFollowOld:
				return sFollowOldKickR;
				break;
			case sFollowPants:
				return sFollowPantsKickR;
				break;
		}
		
	}

}