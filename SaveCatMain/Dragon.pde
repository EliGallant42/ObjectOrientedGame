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
      } else if (doWater == false) {
        temp =#74D174;
      }
    }
  }

  void checkBone() {
    float distance = dist(position.x, position.y, bone.bonepos.x, bone.bonepos.y);

    if (distance <50) {
      temp = #D18A72;
    } else if (doBone == false) {
      temp =#74D174;
    }
  }

  void checkIce() {
    if (doIce == true) {
      temp = #D18A72;
    } else if (doIce == false) {
      temp =#74D174;
    }
  }
}
