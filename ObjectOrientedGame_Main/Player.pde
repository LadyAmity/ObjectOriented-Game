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
  
  boolean checkCollision(Ball b) {
    float radius = b.size / 2.0;
    
    float left = position.x - w / 2.0;
    float right = position.x + w / 2.0;
    float top = position.y - h / 2.0;
    float bottom = position.y + h / 2.0;
    
    boolean hitX = b.position.x + radius > left && b.position.x - radius < right;
    boolean hitY = b.position.y + radius > top && b.position.y - radius < bottom;
    
    if (hitX && hitY && b.comingToPlayer && b.size >= 45) {
      b.returnToOpponent(random(100, 300), random(100, 400));
      return true;
    }
    return false;
  }
}
