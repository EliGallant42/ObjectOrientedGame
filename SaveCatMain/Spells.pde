//water, bone, ice spells here
class Spells {
  PVector waterPos = new PVector(random(300,width),random(10,50));
  ArrayList<PVector> water;
  PVector bonepos = new PVector(player.position.x+10, player.position.y);
  PVector velocity = new PVector(9, -12);
  PVector accel = new PVector(0, 0.5);
  float angle = 0;

  Spells() {
    water = new ArrayList<PVector>();

    for ( int i= 0; i <15; i++) {
      
      water.add(new PVector(waterPos.x, waterPos.y));
    }
  }


  void drawWater() {

    for (int i=0; i<water.size(); i++) {
      PVector linepos = water.get(i);

      strokeWeight(3);
      stroke(#6CA3FF);
      line(linepos.x, linepos.y, linepos.x, linepos.y + 10);
      linepos.y +=5;

      //go back to top when reach ground
      if (linepos.y >300) {
        linepos.y = random(10, 50);
        linepos.x = random(300, width);
      }
    }
  }

  void moveBone() {

    bonepos.add(velocity);
    velocity.add(accel);
  }

  void drawBone() {
    fill(#F0EEDC);
    if (doBone == true) {

      angle+=0.5;

      pushMatrix();
      translate(bonepos.x, bonepos.y);
      rotate(angle);
      ellipse(0, 0, 20, 10);

      popMatrix();
    } else {
      bonepos.x = 0;
      bonepos.y =0;
    }
  }

  void drawIce() {
    fill(#AFE7F5);
    quad(100, 310, 350, 290, 350, 340, 100, 320);
  }
}
