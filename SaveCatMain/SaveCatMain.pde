Player player;

void setup() {
  player = new Player();
  size(400, 400);
}

void draw() {
  background(255);
  player.display();
}

void keyPressed() {
  if (key == 'd') {
    player.isWalking = true;
  }
}

void keyReleased() {
  if (key== 'd') {
    player.isWalking = false;
  }
}
