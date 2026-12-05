class Ball {
  PVector position;
  PVector velocity;
  PVector acceleration;
  
  float size;
  float sizeSpeed;
  float minSize;
  float maxSize;
  float riseTargetY = -1;
  
  Ball(float startX, float startY) {
    position = new PVector(startX, startY);
    velocity = new PVector(random(-2.5, 2.5), random(-2,0));
    acceleration = new PVector(0, 0);
    
    minSize = 15;
    maxSize = 60;
    size = minSize;
    sizeSpeed = 0.5;
  }
  
  void applyforce(PVector force) {
    acceleration. add(new PVector(force.x, force.y));
  }
  
  void update() {
    velocity.add(acceleration);
    position.add(velocity);
    acceleration.set(0,0);
    
    size = size + sizeSpeed;
    if(size >= maxSize || size <+ minSize) {
      size = constrain(size, minSize, maxSize);
      sizeSpeed *= -1;
    }
    
    if (riseTargetY >= 0 && position.y <= riseTargetY && velocity.y < 0) {
      position.y = riseTargetY;
      velocity.y = 0;
      riseTargetY = -1;
    }
  }
  
  void setRiseDistance(float distance) {
    riseTargetY = position.y - distance;
  }
  
  void checkEdges() {
    float radius = size / 2.0;
    
    if (position.x + radius < 0 || position.x - radius > width ||
        position.y + radius < 0 || position.y - radius > height) {
      gameOver = true;
    }
  }
  
  void display() {
    image(ball, position.x, position.y, size, size);
  }
}
