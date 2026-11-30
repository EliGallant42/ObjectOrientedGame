class Player{
  PVector position = new PVector(30,300);
  
  void drawPlayer(){
    
    
  }
  
  
  
  void keyPressed(){
    if(key == 'd'){
      position.x ++;
    }
    
    if(key == 'a'){
      position.x --;
    }
  }
}
