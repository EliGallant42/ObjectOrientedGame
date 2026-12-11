//background Images sourced from pinterest:
//dragonCave: https://pin.it/2TpSTFgM4 - from unity asset store
//hydraCave: https://pin.it/jx0Bsebab - uploader profile: https://pin.it/2ThMtOZAg
//dogForest: https://pin.it/6UJ66rsfX - uploaded from steam overlay library
//begining of citation{ 
PImage forest;
PImage caveD;
PImage caveH;
//}end of citation 
PImage winner;
PImage youLose;

boolean printGameOver = false;
boolean gameOver = false;
boolean win;
boolean lose;
boolean beginGame = false ;

HP playerHP;
HP dragonHP;
HP hydraHP;
HP chihuahuaHP;

Player player;

Spells water;
Spells bone;
Spells ice;
EnemyAttacks fireball;
EnemyAttacks waterRay;
EnemyAttacks cuteness;

Dragon dragon;
Hydra hydra;
Chihuahua chihuahua;
Cat armand;

int timePassed = 0;
int timeLength = 65;
int enemyTimeLength = 100;
int enemyDmgAmt = 20;

int waterTime = 0;
int boneTime = 0;
int iceTime = 0;
int atkTime = 0;
int dmgTime = 0;
int enemyAtkTime = 0;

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
boolean doDamage = false;

boolean dragonStage = true;
boolean hydraStage = false;
boolean chihuahuaStage = false;

boolean dragonAtk = false;
boolean hydraAtk = false;
boolean chihuahuaAtk = false;
boolean doEnemyAtk = false;


void setup() {
  //size and initialize
  size(400, 400);
  player = new Player();
  water = new Spells();
  dragon = new Dragon();
  bone = new Spells();
  ice = new Spells();
  hydra = new Hydra();
  chihuahua = new Chihuahua();
  armand = new Cat();
  fireball = new EnemyAttacks(#FA7E1E);
  waterRay = new EnemyAttacks(#1EB6FA);
  cuteness = new EnemyAttacks(#FF62EA);

  forest = loadImage("dogForest.jpeg");
  caveD = loadImage("dragonCave.jpeg");
  caveH = loadImage("hydraCave.jpeg");

  winner = loadImage("win.png");
  youLose = loadImage("lose.png");
  //tells the player what the goal is
  println("oh no! My cat Armand has been kidnapped!! ('d' to go forward)");
}


void draw() {



  //updates playerHP bar location with the player position
  playerHP = new HP(player.position.x, player.position.y, playerHPCount);
  dragonHP = new HP(dragon.position.x+100, dragon.position.y+50, dragonHPCount);
  hydraHP = new HP(hydra.position.x+75, hydra.position.y+20, hydraHPCount);
  chihuahuaHP = new HP(chihuahua.position.x - 50, chihuahua.position.y- 10, chihuahuaHPCount);
  background(255);
  //change the background for each battle
  if (dragonStage) {
    image(caveD, 0, -10);
  } else if (hydraStage) {
    image(caveH, -100, 0);
  } else if (chihuahuaStage) {
    image(forest, 0, 40);
  }


  noFill();
  strokeWeight(1);
  stroke(#91959B);
  fill(0, 80);
  square(120, 20, 50);
  square(180, 20, 50);
  square(240, 20, 50);
  noFill();

  //show stats for spells when hover over them
  water.spellStats();

  //player stuff
  player.display();
  playerHP.display();
  player.enemyDefeated();
  player.die();

  //dragon stuff. Controlling the dragon display, behaviour, and attacks.
  if (dragonBattle) {
    dragon.display();
    dragon.checkWater();
    dragon.checkIce();
    dragon.checkBone();
    dragonHP.display();
    dragon.kill();
    //dragon attacks after player attacks dragon
    if (doEnemyAtk && !dragon.deadState) {
      fireball.displayFireball();
      fireball.moveFireball();
      dragonAtk = true;
      enemyAtkTime ++;

      if (enemyAtkTime>=enemyTimeLength-50) {
        fireball.fiftyfifty();

        if (doDamage) {
          playerHPCount = playerHPCount - enemyDmgAmt;
          doDamage = false;
          takingDamage = true;
        } else {
          println("no damage done to player");
          dragonAtk = false;
        }
        dragonAtk = false;
        doEnemyAtk = false;
        enemyAtkTime = 0;

        fireball.firePos.x =dragon.position.x;
        fireball.firePos.y = dragon.position.y+100;
        fireball.velocity.x = -2;
        fireball.velocity.y = -4;
        fireball.gravity.x = 0;
        fireball.gravity.y = 0.2;
      }
    }
  }
  //hydra stuff... same as the dragon but for the hydra
  if (hydraBattle) {
    hydra.display();
    hydra.checkWater();
    hydra.checkIce();
    hydra.checkBone();
    hydraHP.display();
    hydra.kill();

    if (doEnemyAtk && !hydra.deadState) {
      waterRay.displayRay();
      hydraAtk = true;
      enemyAtkTime ++;

      if (enemyAtkTime>=enemyTimeLength-60) {
        waterRay.fiftyfifty();


        if (doDamage) {
          playerHPCount = playerHPCount - enemyDmgAmt;
          doDamage = false;
        } else {
          println("no damage done to player");
        }
        hydraAtk = false;
        doEnemyAtk = false;
        enemyAtkTime = 0;
      }
    }
  }

  // same stuff but for the chihuahua!!
  //chihuahua stuff
  if (chihuahuaBattle) {
    chihuahua.display();
    chihuahuaHP.display();
    chihuahua.checkWater();
    chihuahua.checkIce();

    if (doEnemyAtk) {
      cuteness.displayHeart();
      cuteness.moveHeart();
      chihuahuaAtk = true;
      enemyAtkTime ++;
      if (enemyAtkTime>=70) {
        cuteness.fiftyfifty();

        if (doDamage) {
          playerHPCount = playerHPCount - enemyDmgAmt;
          doDamage = false;
          takingDamage = true;
        } else {
          println("no damage done to player");
        }
        chihuahuaAtk = false;
        doEnemyAtk = false;
        enemyAtkTime = 0;
        chihuahuaAtk = false;
        cuteness.heartPos.x = 350;
        cuteness.heartPos.y = 325;
        cuteness.speed = -4;
        cuteness.amp = 0.8;
        cuteness.freq = 0.02;
      }
    }
  }

  if (chihuahua.position.x >440) {
    armand.display();
    armand.move();
  }


//each probability control for the spell depending which battle the player is in ALL PLAYER SPELLS BELOW: 
  //water spell
  if (doWater == true) {
    water.makeWater();
    water.drawWater();

    waterTime ++;

    if (waterTime >= timeLength) {
      doWater = false;
      waterTime =0;
      if (dragonBattle) {
        water.easy();
        if (doDamage) {
          dragonHPCount = dragonHPCount - 40;
          doDamage = false;
          doEnemyAtk = true;
        } else {
          println("no damage done");
          doEnemyAtk = true;
        }
      }
      if (hydraBattle) {
        water.hard();
        if (doDamage) {
          hydraHPCount = hydraHPCount - 40;
          doDamage = false;
          doEnemyAtk = true;
        } else {
          println("no damage done");
          doEnemyAtk = true;
        }
      }
      if (chihuahuaBattle) {
        water.impossible();
        if (doDamage) {
          chihuahuaHPCount = chihuahuaHPCount - 40;
          doDamage = false;
          doEnemyAtk = true;
        } else {
          println("no damage done");
          doEnemyAtk = true;
        }
      }
    }
  }

  //bone spell
  if (doBone) {
    bone.drawBone();
    bone.moveBone();

    boneTime ++;

    if (boneTime >= timeLength) {
      doBone = false;
      boneTime = 0;

      if (dragonBattle) {
        bone.impossible();
      }
      if (doDamage) {
        dragonHPCount = dragonHPCount - 1;
        doDamage = false;
        doEnemyAtk = true;
      } else {
        println("no damage done");
        doEnemyAtk = true;
      }
      if (hydraBattle) {
        bone.impossible();
        if (doDamage) {
          hydraHPCount = hydraHPCount - 1;
          doDamage = false;
          doEnemyAtk = true;
        } else {
          println("no damage done");
          doEnemyAtk = true;
        }
      }
    }
    if (chihuahuaBattle) {
      chihuahua.run();
      doEnemyAtk = false;
    }
  }




  //ice spell
  if (doIce) {
    ice.drawIce();
    iceTime ++;
    if (iceTime>timeLength) {
      doIce = false;
      iceTime = 0;

      if (dragonBattle) {
        ice.hard();
        if (doDamage) {
          dragonHPCount = dragonHPCount - 40;
          doDamage = false;
          doEnemyAtk = true;
        } else {
          println("no damage done");
          doEnemyAtk = true;
        }
      }

      if (hydraBattle) {
        ice.easy();
        if (doDamage) {
          hydraHPCount = hydraHPCount - 40;
          doDamage = false;
          doEnemyAtk = true;
        } else {
          println("no damage done");
          doEnemyAtk = true;
        }
      }
      if (chihuahuaBattle) {
        ice.impossible();
        if (doDamage) {
          chihuahuaHPCount = chihuahuaHPCount - 40;
          doDamage = false;
          doEnemyAtk = true;
        } else {
          println("no damage done");
          doEnemyAtk = true;
        }
      }
    }
  }

//replayability: When space is pressed after the game is over, reset all booleans and starting positions 
  if (beginGame) {
    playerHPCount = 100;
    gameOver = false;
    dragonHPCount = 100;
    hydraHPCount = 100;
    chihuahuaHPCount = 100;
    win = false;
    lose = false;
    printGameOver = false;

    timePassed = 0;
    timeLength = 65;
    enemyTimeLength = 100;
    enemyDmgAmt = 20;

    boneTime = 0;
    iceTime = 0;
    dmgTime = 0;
    enemyAtkTime = 0;



    doWater = false;
    doIce = false;
    doBone = false;
    dragonBattle = true;
    hydraBattle = false;
    chihuahuaBattle = false;
    doDamage = false;

    dragonAtk = false;
    hydraAtk = false;
    chihuahuaAtk = false;
    doEnemyAtk = false;

    beginGame = false;
    chihuahua.position.x = 280;
    chihuahua.position.y = 325;
    armand.position.x = 500;
    armand.position.x = 340;
    player.position.x = 30;
    player.position.y = 310;

    dragon.deadState = false;
    hydra.deadState = false;

    dragonStage = true;
    hydraStage = false;
    chihuahuaStage = false;
//restate the objective
    println("oh no! My cat Armand has been kidnapped!!");
  }
  
//show the win/lose image
  if (gameOver) {
    fill(0, 60);
    square(0, 0, width);
    if (win) {
      image(winner, 50, 150);
    } else if (lose) {
      image(youLose, 50, 150);
    }
  }
}
//player movement with keypressed and released
void keyPressed() {
  if (key == 'd' || key == 'D') {
    isWalking = true;
  }

  if ( gameOver && key ==' ') {
    gameOver = false;
    beginGame = true;
    println("game reestarting...");
  }
}

void keyReleased() {
  if (key== 'd' || key == 'D') {
    isWalking = false;
  }
}

void mousePressed() {

  //clicking the abilities to activate them
  if (!isAttacking) {
    isAttacking = true;
  }

  if (mouseX < 170 && mouseX> 120 && mouseY<70 && mouseY >20 && doWater == false && doIce == false && doBone == false) {
    doWater = true;
  }
  if (mouseX <230 && mouseX > 180 && mouseY<70 && mouseY > 20 && doBone == false && doWater == false && doIce == false) {
    doBone = true;
    bone.bonepos.x = player.position.x+10;
    bone.bonepos.y = player.position.y;
    bone.velocity.x = 9;
    bone.velocity.y= -12;
    bone.accel.x = 0;
    bone.accel.y = 0.5;
  }

  if (mouseX < 290 && mouseX > 240 && mouseY< 70 && mouseY  > 20 && doIce == false && doBone == false && doWater == false) {
    doIce = true;
  }
}
