class Player {
  boolean isWalking = false;
  PImage playerStand;
  PImage[] playerRun = new PImage[2];
  int playerFrame = 0;

  PVector position = new PVector(30, 300);

  Player() {
    playerStand = loadImage("Player-stand.png");
    playerRun[0] = loadImage("Player-run1.png");
    playerRun[1] = loadImage("Player-run2.png");
  }

  void display() {
    if (isWalking) {
      position.x += 4;

      if (frameCount % 15 == 0) {
        playerFrame = (playerFrame + 1) % playerRun.length;
      }
      image(playerRun[playerFrame], position.x, position.y, 75, 75);
    } else {
      image(playerStand, position.x, position.y, 75, 75);
    }
  }
}
