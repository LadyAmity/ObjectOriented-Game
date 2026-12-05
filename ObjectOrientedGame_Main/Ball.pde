class Ball {
  PVector position;
  PVector velocity;
  PVector acceleration;
  
  float size;
  float sizeSpeed;
  float minSize;
  float maxSize;
  
  Ball(float startX, float startY) {
    position = new PVector(startX, startY);
    velocity = new PVector(0, 0);
    acceleration = new PVector(0, 0);
    
    minSize = 15;
    maxSize = 60;
    size = minSize;
    sizeSpeed = 0.5;
  }
}
