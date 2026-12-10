//water, bone, ice spells here
class Spells {
  int easyRandom = 80;
  int hardRandom = 20;
  int impossibleRandom = 1;
  
  PImage bone; 
  PImage rain; 
  PImage ice; 
  
  PImage waterData; 
  PImage boneData; 
  PImage iceData; 
  
  ArrayList<PVector> water;
  PVector bonepos = new PVector(player.position.x+10, player.position.y);
  PVector velocity = new PVector(9, -12);
  PVector accel = new PVector(0, 0.5);
  float angle = 0;
  PVector linepos;
  PVector endOfIce = new PVector(350,350);

  Spells() {
    water = new ArrayList<PVector>();
    bone = loadImage("bone.png");
    rain = loadImage("Rainy.png"); 
    ice = loadImage("IceCube.png");
    
    waterData = loadImage("rainstorm.png");
    boneData = loadImage("boneAtk.png");
    iceData = loadImage("ice-ray.png");
  }

//arraylist for the water droplets. 
  void makeWater() {
    if (doWater == true) {
      PVector waterPos = new PVector(random(300, width), random(10, 50));
      for ( int i= 0; i <15; i++) {
        water.add(new PVector(waterPos.x, waterPos.y));
      }
    }
  }
  void drawWater() {
    if (doWater == true) {
      strokeWeight(3);
      stroke(#6CA3FF);
      
      for (int i=0; i<water.size(); i++) {
        linepos = water.get(i);
        strokeWeight(3);
        stroke(#6CA3FF);
        line(linepos.x, linepos.y, linepos.x, linepos.y + 10);
        linepos.y +=5;
        
        //remove water when it reaches 300
        if(linepos.y > 300){
          water.remove(i);
        }
       //remove all water when the spell stops so it starts at the top again... This isn't working but ill fix it later if I remember. 
        if(doWater == false){
          water.remove(water.size());
        }

      }
    }
  }

  void moveBone() {

    bonepos.add(velocity);
    velocity.add(accel);
  }
//tried out the push and pop matrix thing for a spinning while flying animation on the bone. 
  void drawBone() {
    noStroke();
    fill(#F0EEDC);
    if (doBone == true) {

      if (boneTime >timeLength) {
        doBone = false;
      }

      angle+=0.5;

      pushMatrix();
      translate(bonepos.x, bonepos.y);
      rotate(angle);
      image(bone,-25,-25);

      popMatrix();
    } else {
      bonepos.x = 0;
      bonepos.y =0;
    }
  }

  void drawIce() {
    noStroke(); 
    fill(#AFE7F5);
    quad(player.position.x+80, 310+10, endOfIce.x, 290+10, endOfIce.y, 340+10, player.position.x+80, 320+10);
  }
  
  // made a different function for each level of difficulty so they could be reusable
  void easy(){ 
    if(random(100) < easyRandom){ 
      doDamage = true;
    }
  }
  
  void hard(){ 
    if(random(100) < hardRandom){ 
      doDamage = true;
    }
  }
  
  void impossible(){ 
    if(random(100) < impossibleRandom){ 
      doDamage = true;
    }
  }
  
  //show all the spell icons and display an image with probability information of a spell working on that enemy 
  void spellStats(){ 
    image(bone,183,20);
    image(rain, 120,20); 
    image(ice, 240,20); 
    
    if(mouseX < 170 && mouseX> 120 && mouseY<70 && mouseY >20){
      image(waterData, 100,75,200,100);
    } else if( mouseX <230 && mouseX > 180 && mouseY<70 && mouseY>20){ 
      image(boneData, 100,75,200,100);
    } else if(mouseX < 290 && mouseX > 240 && mouseY< 70 && mouseY>20) {
      image(iceData, 100,75,200,100);
    }
  }
  
}
