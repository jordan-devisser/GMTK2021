// initialising las position variables, for use in
// bouncing player off collidable objects in opposite
// direction of approach
lastPosX = x;
lastPosY = y;

// during collisions, ticks down to 0 once per second and
// applies a score penalty
collideThreshold = 60;

speed = 5;
newDirection = 270;

myQueueXY = ds_queue_create();
myQueueDir = ds_queue_create();

spriteNormal = sprite_index;
spriteKickL = getKickSprite("L", spriteNormal);
spriteKickR = getKickSprite("R", spriteNormal);

spriteTimer = 40;
kickAnimationTime = 40;