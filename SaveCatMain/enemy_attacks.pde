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
  
  //used acceleration(gravity) with velocity for this. worked much better than in the last assignment. Also used the same for the bone flying 
  void moveFireball(){ 
    firePos.add(velocity); 
    velocity.add(gravity);
  }
 
 //function for generating a new roll each time the enemy attacks. Same as the player probability but each one has the same chance of hitting the player.
  void fiftyfifty(){ 
    roll  = random(0,1);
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

  //tried out using sin to create a floating effect. 
  //my naming definityly took inspiration from that sound video from the slides last week. Super cool how music is math. 
  //I looked at the processing references page but did not copy the code. (I can't remember if this code is even on there now... ) 
  //I wanted the heart to do that cool pixel explosion thing you showed in class but I couldnt figure it out :( 
  //Next time for sure if they have that in unity!
  void moveHeart(){ 
    heartPos.x += speed; 
    if(heartPos.x >= player.position.x + 20){ 
 
    }
    
    heartPos.y = heartPos.y + sin(heartPos.x * freq) * amp; 
  }
 
}
