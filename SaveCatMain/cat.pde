class Cat{ 
  boolean catWalking;
  PVector position = new PVector(500, 340); 
  
  PImage cat; 
  PImage[] catWalk = new PImage[2];
  int catFrame = 0;
  
  Cat(){ 
    cat = loadImage("catStand.png");
    catWalk[0] = loadImage("catWalk1.png");
    catWalk[1] = loadImage("catWalk2.png"); 
  } 
  
  //display the cat after the chihuahua (except that it doesnt look like a chihuahua) is defeated. 
  void display(){ 
    if(catWalking){ 
      if (frameCount % 15 == 0) {
        catFrame = (catFrame + 1) % catWalk.length;
      }
      image(catWalk[catFrame], position.x, position.y);
    } else {
      image(cat, position.x, position.y);
    }
  }
  
  //show the cat slowly walking in 
  void move(){
    if(chihuahua.position.x >440){ 
      position.x-=1;
      catWalking = true; 
    }
    if(position.x<=player.position.x +120){
      position.x = player.position.x+120;
      catWalking = false;
      gameOver = true; 
      win = true;
    }
  }
  
}
