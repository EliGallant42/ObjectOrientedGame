HP playerHP;
Player player;
int playerHPCount = 100;
boolean dragonBattle;
boolean hydraBattle;
boolean chihuahuaBattle;


void setup() {
  player = new Player();
  size(400, 400);
}


void draw() {
  //updates playerHP bar location with the player position
  playerHP = new HP(player.position.x, player.position.y, playerHPCount);
  background(255);
  
  
  player.display();
  playerHP.display();
}

void keyPressed() {
  if (key == 'd') {
    isWalking = true;
  }
}

void keyReleased() {
  if (key== 'd') {
    isWalking = false;
  }
}
