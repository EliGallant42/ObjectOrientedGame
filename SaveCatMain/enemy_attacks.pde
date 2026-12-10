class EnemyAttacks{ 
  PVector firePos = new PVector(dragon.position.x, dragon.position.y+100); 
  PVector heartPos = new PVector(350,325); 
  PVector velocity = new PVector(-2,-4); 
  PVector gravity = new PVector(0,0.2);
  //heart stuff
  float speed = -4; 
  float amp = 0.8; 
  float freq =  0.02;
  
  color colour;
  float random = 0.5;
  float roll;
  
  PImage fireball; 
  PImage heart; 
  EnemyAttacks(color tempC){ 
    colour = tempC;
    heart = loadImage("heart.png"); 
    fireball = loadImage("fireball.png"); 
  }
  
  void displayFireball(){
    fill(colour);
    image(fireball,firePos.x, firePos.y); 
  }
  
  void moveFireball(){ 
    firePos.add(velocity); 
    velocity.add(gravity);
  }
 
  void fiftyfifty(){ 
    roll  = random(0,1);
    println(roll);
    if(roll >= random){ 
      doDamage = true;
    } else{ 
      doDamage = false;
    }
  }
  
  void displayRay(){ 
    stroke(colour);
    strokeWeight(10);
    line(hydra.position.x+80,hydra.position.y+100,player.position.x+40,player.position.y+40);
    takingDamage = true;
  }
  
  void displayHeart(){ 
    noStroke(); 
    fill(colour);
    image(heart, heartPos.x,heartPos.y); 
  }
  
  void moveHeart(){ 
    heartPos.x += speed; 
    if(heartPos.x >= player.position.x + 20){ 
      //image.pixels
    }
    
    heartPos.y = heartPos.y + sin(heartPos.x * freq) * amp; 
  }
 
}
