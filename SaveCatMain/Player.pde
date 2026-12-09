boolean isWalking = false;
boolean isAttacking = false;
boolean takingDamage = false;
class Player {
  PImage playerStand;
  PImage playerAtk;
  PImage[] playerRun = new PImage[2];
  int playerFrame = 0;

  PVector position = new PVector(30, 275);

  Player() {
    playerStand = loadImage("Player-stand.png");
    playerRun[0] = loadImage("Player-run1.png");
    playerRun[1] = loadImage("Player-run2.png");
    playerAtk = loadImage("Player-Atk.png");
  }

  void display() {
    if (isWalking) {
      position.x += 4;
    }

    if (isAttacking) {
      atkTime++;
      if (atkTime<=timeLength) {
        image(playerAtk, position.x, position.y, 75, 75);
      } else {
        isAttacking = false;
        atkTime = 0;
      }
    }

    if (!isAttacking) {
      if (isWalking) {
        if (frameCount % 15 == 0) {
          playerFrame = (playerFrame + 1) % playerRun.length;
        }
        image(playerRun[playerFrame], position.x, position.y, 75, 75);
      } else {
        image(playerStand, position.x, position.y, 75, 75);
      }
    }


    if (position.x >= width+40) {
      position.x =-80;
    }
  }
  
  void enemyDefeated(){ 
    if(dragonBattle == false && position.x >= width + 30 && hydraHPCount > 0){ 
      hydraBattle = true;
    } else if (hydraHPCount < 0 && position.x >= width + 30 && hydraHPCount > 0){ 
      chihuahuaBattle = true;
    }
  }
  
  void die(){
    if(playerHP.position.x <= 0){
      gameOver = true; 
      lose = true; 
    }
  }
  
  
}
