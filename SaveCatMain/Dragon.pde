class Dragon {
  color temp = #74D174;
  PVector position = new PVector(350, 250);
  Dragon() {
  }

  void display() {
    noStroke();
    fill(temp);
    ellipse(position.x, position.y, 80, 250);
  }

  void checkWater() {
    for (int i =0; i<water.water.size(); i++) {
      PVector droplet = water.water.get(i);
      float distance = dist(position.x, position.y, droplet.x, droplet.y);


      if (distance <50) {
        temp = #D18A72;
      } else if(doWater == false){
        temp =#74D174;
      }
    }
  }
  
  void checkBone(){
  }
  
  void checkIce(){
  }
}
