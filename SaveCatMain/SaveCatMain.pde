HP playerHP;
HP dragonHP;
HP hydraHP;
HP chihuahuaHP;

Player player;

Spells water;
Dragon dragon;
int timePassed = 0;
Spells bone;
Spells ice;

int waterTime = 0;
int boneTime = 0;
int iceTime = 0;
int atkTime = 0;

int playerHPCount = 100;
int dragonHPCount = 100;
int hydraHPCount = 100;
int chihuahuaHPCount = 100; 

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
  bone = new Spells();
  ice = new Spells();
}


void draw() {
  //updates playerHP bar location with the player position
  playerHP = new HP(player.position.x, player.position.y, playerHPCount);
  background(255);
  noFill();
  strokeWeight(1);
  stroke(#91959B);
  square(120, 20, 50);
  square(180, 20, 50);
  square(240, 20, 50);


  player.display();
  playerHP.display();
  
//water spell
  if (doWater == true) {
    water.makeWater();
    water.drawWater();
    if (millis() - waterTime >= 1000) {
      doWater = false;
    }
  }

  if (doBone == true) {
    bone.drawBone();
    bone.moveBone();
    if (millis() - boneTime >= 1000) {
      doBone = false;
    }
  }
  
  dragon.display();
  dragon.checkWater();

  if (doIce == true) {
    ice.drawIce();
    if (millis() - iceTime >= 1000) {
      doIce = false;
    }
  }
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

  if (!isAttacking) {
    isAttacking = true;
    atkTime = millis();
  }
  
  if (mouseX < 170 && mouseX> 120 && mouseY<70 && mouseY >20 && doWater == false) {
    doWater = true;
    waterTime = millis();
  }
  if (mouseX <230 && mouseX > 180 && mouseY<70 && mouseY > 20 && doBone == false) {
    doBone = true;
    boneTime = millis();
      bone.bonepos.x = player.position.x+10;
    bone.bonepos.y = player.position.y;
    bone.velocity.x = 9;
    bone.velocity.y= -12;
    bone.accel.x = 0;
    bone.accel.y = 0.5;
  }

  if (mouseX < 290 && mouseX > 240 && mouseY< 70 && mouseY  > 20 && doIce == false) {
    doIce = true;
    iceTime = millis();
  }
}
