// coasting speed when no inputs from player


// initialising las position variables, for use in
// bouncing player off collidable objects in opposite
// direction of approach
lastPosX = x;
lastPosY = y;

// during collisions, ticks down to 0 once per second and
// applies a score penalty
collideThreshold = 60;

speed = 30;