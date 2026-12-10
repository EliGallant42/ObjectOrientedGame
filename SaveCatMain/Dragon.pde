class Dragon {
  color temp = #74D174;
  PVector position = new PVector(150, 120);

  boolean deadState = false;
  boolean ouchie = false;
  boolean print = false;

  int dragonDead = 0;
  int deadTime = 100;

  PImage dead;
  PImage dragon;
  PImage atk;
  PImage ouch;

  Dragon() {
    dead = loadImage("DragonDead.png");
    dragon = loadImage("Dragon.png");
    atk = loadImage("DragonAtk.png");
    ouch = loadImage("DragonOuch.png");
  }

  void display() {
    if (deadState) {
      image(dead, position.x, position.y);
      if (dragonDead>deadTime) {
        deadState = false;
        dragonBattle = false;
      }
    } else if (dragonAtk) {
      image(atk, position.x, position.y);
    } else if (ouchie) {
      image(ouch, position.x, position.y);
    } else {
      image(dragon, position.x, position.y);
    }
  }


  void checkWater() {
    temp =#74D174;
    for (int i =0; i<water.water.size(); i++) {
      PVector droplet = water.water.get(i);
      float distance = dist(position.x+150, position.y, droplet.x, droplet.y);


      if (distance <50 && doWater == true && doIce == false && doBone == false) {
        ouchie = true;
      } else if (doIce == false && doBone == false && doWater == false) {
        ouchie = false;
      }
    }
  }


  void checkBone() {
    float distance = dist(position.x, position.y, bone.bonepos.x, bone.bonepos.y);

    if (distance <120 && doIce == false && doWater == false) {
      ouchie = true;
    } else if (doIce == false && doBone == false && doWater == false) {
      ouchie = false;
    }
  }

  void checkIce() {
    if (doIce == true && doBone == false && doWater == false) {
      ouchie = true;
    } else if (doIce == false && doBone == false && doWater == false) {
      ouchie = false;
    }
  }

  void kill() {
    if (dragonHPCount <= 0) {
      // do dragon dying animation
      deadState = true;
      dragonDead++;
      if (!print) {
        println("maybe Armand is up ahead!");
        print = true;
      }
    }
  }
}
