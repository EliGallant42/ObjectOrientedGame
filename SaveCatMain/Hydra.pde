class Hydra {
  color temp = #57CDF0;
  PVector position = new PVector(150, 150);

  boolean deadState = false;
  boolean ouchie = false;
  boolean print = false;

  int hydraDead = 0;
  int deadTime = 100;

  PImage dead;
  PImage hydra;
  PImage atk;
  PImage ouch;

  Hydra() {
    dead = loadImage("HydraDead.png");
    hydra = loadImage("Hydra.png");
    atk = loadImage("HydraAtk.png");
    ouch = loadImage("HydraOuch.png");
  }

//same thing as the dragon... attacks, taking damage... 
  void display() {
    if (deadState) {
      image(dead, position.x, position.y);
      if (hydraDead>deadTime) {
        deadState = false;
        hydraBattle = false;
      }
    } else if (hydraAtk) {
      image(atk, position.x, position.y);
    } else if (ouchie) {
      image(ouch, position.x, position.y);
    } else {
      image(hydra, position.x, position.y);
    }
  }

//same checking for collision with player attacks 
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

//what happens if the hydra runs out of hp 
  void kill() {
    if (hydraHPCount <= 0) {
      deadState = true;
      hydraDead++;
      if (!print) {
        println("maybe Armand is up ahead!");
        print = true;
      }
    }
  }
}
