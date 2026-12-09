class Cat{ 
  PVector position = new PVector(500, 340); 
  
  Cat(){ 
  } 
  
  void display(){ 
    noStroke(); 
    fill(#56565F);
    ellipse(position.x, position.y, 40,20); 
  }
  
  void move(){
    if(chihuahua.position.x >440){ 
      position.x-=1; 
    }
    if(position.x<=player.position.x +120){
      position.x = player.position.x+120;
      gameOver = true; 
      win = true;
    }
  }
  
}
