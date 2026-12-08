class Hydra{
   color temp = #57CDF0;
  PVector position = new PVector(300, 150);
  Hydra() {
  }
  
  void display() {
    noStroke();
    fill(temp);
    rect(position.x, position.y, 80, 200);
  }
  
}
