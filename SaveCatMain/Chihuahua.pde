class Chihuahua {
  color temp = #F0D48F;
  boolean ouchie = false; 
  PVector position = new PVector(280, 325);
  
  boolean dogWalking = false;
  
  PImage [] dogWalk = new PImage[2]; 
  PImage dogR; 
  PImage dogL;
  PImage strong; 
  int dogFrame = 0;

  Chihuahua() {
    dogR = loadImage("chihuahuaRstand.png");
    dogL = loadImage("chihuahuaLstand.png"); 
    strong = loadImage("DogStrong.png"); 
    dogWalk[0] = loadImage("chihuahuaRun1.png");
    dogWalk[1] = loadImage("chihuahuaRun2.png");
  }

//display the dog image... atacking, running, (not) taking damage
  void display() {
    if (ouchie) {
      image(strong, position.x, position.y);
    } else if(dogWalking){ 
      if (frameCount % 15 == 0) {
        dogFrame = (dogFrame + 1) % dogWalk.length;
      }
      image(dogWalk[dogFrame], position.x, position.y);
    }
      else{
      image(dogL, position.x, position.y);
    }
  }

//check for collision with the following attacks for "taking damage" animation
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

  void checkIce() {
    if (doIce == true && doBone == false && doWater == false) {
      ouchie = true;
    } else if (doIce == false && doBone == false && doWater == false) {
      ouchie = false;
    }
  }

//make the dog chase the bone
  void run() {
   
      position.x += 3;
      dogWalking = true;
      //running animation
      if (position.x > width +50) {
        dogWalking = false;
      }
    }
  }
