class Dragon {
  color temp = #74D174;
  PVector position = new PVector(350, 250);
  
  Dragon() {
  }

  void display() {
    noStroke();
    fill(temp);
    ellipse(position.x, position.y, 80, 250);
    if(dragonAtk){ 
      //switch to other sprite skin
      enemyAtkTime ++; 
    }
  }

  void checkWater() {
    temp =#74D174;
    for (int i =0; i<water.water.size(); i++) {
      PVector droplet = water.water.get(i);
      float distance = dist(position.x, position.y, droplet.x, droplet.y);


      if (distance <50 && doWater == true && doIce == false && doBone == false) {
        temp = #D18A72;
      } else if (doIce == false && doBone == false && doWater == false){
        temp =#74D174;
      }
    }
  }


  void checkBone() {
    float distance = dist(position.x, position.y, bone.bonepos.x, bone.bonepos.y);

    if (distance <120 && doIce == false && doWater == false) {
      temp = #D18A72;
    } else if (doIce == false && doBone == false && doWater == false){
      temp =#74D174;
    }
  }

  void checkIce() {
    if (doIce == true && doBone == false && doWater == false) {
      temp = #D18A72;
    } else if (doIce == false && doBone == false && doWater == false){
      temp =#74D174;
    }
  }
  
  void kill(){ 
    if(dragonHPCount <= 0){ 
      // do dragon dying animation 
      dragonBattle = false; 
      println("maybe Armand is up ahead!"); 
    }
  }
  
  
}
