class EnemyAttacks{ 
  PVector firePos = new PVector(dragon.position.x, dragon.position.y); 
  PVector velocity = new PVector(-6,-4); 
  PVector gravity = new PVector(0,0.2);
  color colour;
  int random = 60;
  
  EnemyAttacks(color tempC){ 
    colour = tempC;
  }
  
  void displayFireball(){
    fill(colour);
    circle(firePos.x, firePos.y,20); 
  }
  
  void moveFireball(){ 
    firePos.add(velocity); 
    velocity.add(gravity);
  }
 
  void fiftyfifty(){ 
    if(random(100) < random){ 
      doDamage = true;
    }
  }
  
  void displayRay(){ 
    stroke(colour);
    strokeWeight(10);
    line(hydra.position.x,hydra.position.y,player.position.x+40,player.position.y+40);
  }
 
}
