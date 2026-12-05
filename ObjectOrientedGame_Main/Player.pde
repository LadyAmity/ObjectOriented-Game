class Player {
  PImage player;
  PVector position;
  float w;
  float h;
  
  Player(PImage img, float startX, float startY) {
    player = img;
    position = new PVector(startX, startY);
    w = player.width;
    h = player.height;
  }
  
  void update() {
    position.x = mouseX;
    position.y = mouseY - 50;
  }
    
  void display() {
      image(player, position.x, position.y);
    }
}
