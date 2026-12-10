boolean isWalking = false;
boolean isAttacking = false;
boolean takingDamage = false;
class Player {
  PImage playerStand;
  PImage playerAtk;
  PImage playerDmg;
  PImage playerDead;
  PImage[] playerRun = new PImage[2];
  int playerFrame = 0;

  PVector position = new PVector(30, 310);

  Player() {
    playerStand = loadImage("Player-stand.png");
    playerRun[0] = loadImage("Player-run1.png");
    playerRun[1] = loadImage("Player-run2.png");
    playerAtk = loadImage("Player-Atk.png");
    playerDmg = loadImage("Player-dmg.png");
    playerDead = loadImage("player-dead.png");
  }
  
//more comments on this because its the first swapping image thing that I did and i kept losing track of what I was doing lol. For the other creatures i mostly copied this template. 
//draw the player!
  void display() {
    //check if the player is dead first
    if (playerHPCount<=0) {
      image(playerDead, position.x, position.y, 75, 75);
      return;
    }
//check if the player is taking damage from an enemy
    if (takingDamage) {
      dmgTime++;
      if (dmgTime >= timeLength) {
        takingDamage = false;
        dmgTime = 0;
      }
    } 
//check if the player is attacking the enemy
    if (isAttacking) {
      atkTime++;
      if (atkTime>=timeLength) {
        isAttacking = false;
        atkTime = 0;
      }
    }
//check if the player is moving 
    if (isWalking) {
      position.x += 4;
    }
//draw all actions seperately so there is no blinking (there was a lot of blinking before :(  
    if(takingDamage){ 
      image(playerDmg, position.x, position.y, 75, 75);
    } else if(isAttacking){ 
      image(playerAtk, position.x, position.y, 75, 75);
    } else if(isWalking){ 
      if (frameCount % 15 == 0) {
        playerFrame = (playerFrame + 1) % playerRun.length;
      }
      image(playerRun[playerFrame], position.x, position.y, 75, 75);
    } else {
      image(playerStand, position.x, position.y, 75, 75);
    }
//wrap the player if they leave the screen 
    if (position.x >= width+40) {
      position.x =-80;
    }
  }

//when the player defeats an enemy and moves off the screen, switch the battle they are in so the next enemy appears/win lose screen
  void enemyDefeated() {
    if (dragonBattle == false && position.x >= width + 30 && hydraHPCount > 0) {
      hydraBattle = true;
      doEnemyAtk = false;
      dragonStage = false;
      hydraStage = true;
    } else if (hydraHPCount <= 0 && position.x >= width + 30 && chihuahuaHPCount > 0) {
      chihuahuaBattle = true;
      doEnemyAtk = false;
      hydraStage = false; 
      chihuahuaStage = true; 
    }
  }

//if the player dies
  void die() {
    if (!gameOver && playerHPCount <= 0) {
      gameOver = true;
      lose = true;
    }
  }
}
