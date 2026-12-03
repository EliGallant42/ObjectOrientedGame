class Dragon{
  color temp = #74D174;
  PVector position = new PVector(350,250);
  Dragon(){
  }
  
  void display(){ 
    noStroke();
    fill(temp);
    ellipse(position.x,position.y, 80,250);
  }
  
  void checkDist(){
    float distance = dist(position.x,position.y,water.waterPos.x,water.waterPos.y);
    
    if(distance <50){
      temp = #D18A72;
    }
  }
}
