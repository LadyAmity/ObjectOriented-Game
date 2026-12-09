class Player {
  //Variables for sprite, position, and size.
  PImage player;
  PVector position;
  PVector velocity;
  PVector acceleration;
  float w; //player width
  float h; //player height
  
  //Constructor
  Player(PImage img, float startX, float startY) {
    player = img;
    position = new PVector(startX, startY);
    velocity = new PVector(0, 0);
    acceleration = new PVector(0, 0);
    w = player.width;
    h = player.height;
  }
  
  // Follow mouse and keep bracket inside screen bounds.
  void update() {
    PVector prevPos = position.copy();
    PVector prevVel = velocity.copy();
    
    position.x = constrain(mouseX, w / 2.0, width - w / 2.0);
    position.y = constrain(mouseY - 50, h / 2.0, height - h / 2.0);
    
    //Chnage in position in frame
    //change in velocity
    velocity = PVector.sub(position, prevPos);
    acceleration = PVector.sub(velocity, prevVel);
  }
    
  // Draws the player
  void display() {
      image(player, position.x, position.y);
  }
  
  //Checks collision with ball.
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
