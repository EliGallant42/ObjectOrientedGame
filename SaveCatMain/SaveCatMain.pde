HP playerHP;
Player player;
Spells water;
Dragon dragon;
int timePassed = 0;
int playerHPCount = 100;
boolean doWater = false;
boolean doIce = false;
boolean doBone = false;
boolean dragonBattle = true;
boolean hydraBattle = false;
boolean chihuahuaBattle = false;


void setup() {
  size(400, 400);
  player = new Player();
  water = new Spells();
  dragon = new Dragon();
}


void draw() {
  //updates playerHP bar location with the player position
  playerHP = new HP(player.position.x, player.position.y, playerHPCount);
  background(255);
  noFill();
  stroke(#91959B);
  square(120, 20, 50);
  square(180, 20, 50);
  square(240, 20, 50);


  player.display();
  playerHP.display();

  if (doWater == true) {
    water.drawWater();
    if (millis() - timePassed >= 2500) {
      doWater = false;
      //timePassed=0;
    }
  }
  
  dragon.display();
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

void mousePressed() {
  if (mouseX < 170 && mouseX> 120 && mouseY<70 && mouseY >20) {
    doWater = true;
    timePassed = millis();
  }
}
