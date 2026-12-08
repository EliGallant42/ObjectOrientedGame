class Hydra{
   color temp = #57CDF0;
  PVector position = new PVector(300, 150);
  Hydra() {
  }
  
  void display() {
    noStroke();
    fill(temp);
    rect(position.x, position.y, 80, 200);
  }
  
   void checkWater() {
    temp = #57CDF0;
    for (int i =0; i<water.water.size(); i++) {
      PVector droplet = water.water.get(i);
      float distance = dist(position.x, position.y, droplet.x, droplet.y);


      if (distance <50 && doWater == true && doIce == false && doBone == false) {
        temp = #DB6F76;
      } else if (doIce == false && doBone == false && doWater == false){
        temp = #57CDF0;
      }
    }
  }
  
  void checkBone() {
    float distance = dist(position.x, position.y, bone.bonepos.x, bone.bonepos.y);

    if (distance <120 && doIce == false && doWater == false) {
      temp = #DB6F76;
    } else if (doIce == false && doBone == false && doWater == false){
      temp = #57CDF0;
    }
  }
  
  void checkIce() {
    if (doIce == true && doBone == false && doWater == false) {
      temp = #DB6F76;
    } else if (doIce == false && doBone == false && doWater == false){
      temp = #57CDF0;
    }
  }
  
   void kill(){ 
    if(hydraHPCount <= 0){ 
      // do hydra dying animation 
      hydraBattle = false; 
      println("maybe Armand is up ahead!"); 
    }
  }
  
}
