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
  
  void checkCollision(Ball b) {
    float radius = b.size / 2.0;
    
    float left = position.x - w / 2.0;
    float right = position.x + w / 2.0;
    float top = position.y - h / 2.0;
    float bottom = position.y + h / 2.0;
    
    boolean hitX = b.position.x + radius > left && b.position.x - radius < right;
    boolean hitY = b.position.y + radius > top && b.position.y - radius < bottom;
    
    // Example target size range: between 30 and 50
    boolean validSize = b.size >= 30 && b.size <= 50;
    
    if (hitX && hitY && b.velocity.y > 0 && validSize) {
      b.position.y = top - radius;
      b.velocity.y = -abs(b.velocity.y) * 1.05 - 2.0; // Launch upward toward opponent
      
      // Shrink toward minSize on return
      b.sizeSpeed = -abs(b.sizeSpeed) * 1.5;
    }
  }
}
