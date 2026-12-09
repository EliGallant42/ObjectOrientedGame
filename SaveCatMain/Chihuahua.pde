class Chihuahua {
  color temp = #F0D48F;
  PVector position = new PVector(350, 325);

  Chihuahua() {
  }

  void display() {
    noStroke();
    fill(temp);
    ellipse(position.x, position.y, 20, 40);
  }

  void checkWater() {
    temp =#F0D48F;
    for (int i =0; i<water.water.size(); i++) {
      PVector droplet = water.water.get(i);
      float distance = dist(position.x, position.y, droplet.x, droplet.y);


      if (distance <50 && doWater == true && doIce == false && doBone == false) {
        temp = #EA794C;
      } else if (doIce == false && doBone == false && doWater == false) {
        temp =#F0D48F;
      }
    }
  }

  void checkIce() {
    if (doIce == true && doBone == false && doWater == false) {
      temp = #EA794C;
    } else if (doIce == false && doBone == false && doWater == false) {
      temp =#F0D48F;
    }
  }

  void run() {
    
      position.x += 3;
      //running animation
      if (position.x > width +50) {
      }
    }
  }
