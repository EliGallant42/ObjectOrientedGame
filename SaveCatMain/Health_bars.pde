class HP{
  PVector position = new PVector(0,0);
  int HPleft = 100;
  
  HP(float tempX, float tempY, int x){
    position.x = tempX;
    position.y = tempY;
    HPleft = x;
  }
 
  //show an hp bar above the heads of each enemy and the player. variable for changing the bar's length with the amount of remaining hp 
  void display(){ 
    strokeWeight(1);
    stroke(255,100,100);
    noFill();
    rect(position.x-10, position.y-20, 103,7);
    
    noStroke();
    fill(255,100,100);
    rect(position.x-8, position.y-18, HPleft,4);
  }
  
}
