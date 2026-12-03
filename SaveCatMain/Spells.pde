//water, bone, ice spells here
class Spells {
  PVector waterPos = new PVector(random(300,width),random(10,50));
  ArrayList<PVector> water;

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
        linepos.y = random(10,50);
        linepos.x = random(300, width);
      }
    }
  }
}
