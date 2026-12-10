//Ball class
class Ball {
  //Vectors 
  PVector position;
  PVector velocity;
  PVector acceleration;
  PVector startPos;
  PVector targetPos;
  
  //Variables
  float t = 0; //Progress timer
  float shotSpeed = 0.03;
  float arcHeight = 90;
  float size;
  float minSize = 18;
  float maxSize = 60;
  boolean comingToPlayer = true;
  
  //Constructor
  Ball(float oppX, float oppY) {
    position = new PVector(oppX, oppY);
    velocity = new PVector(0, 0);
    acceleration = new PVector(0, 0);
    startPos = new PVector(oppX, oppY);
    targetPos = new PVector(random(80, width - 80), height - 90);
    size = minSize;
  }
  
  // Sends the ball to opponent
  void returnToOpponent(float oppX, float oppY) {
    comingToPlayer = false;
    t = 0;
    startPos.set(position.x, position.y);
    targetPos.set(oppX, oppY);
  }
  
  // Sends the ball to player
  void serveToPlayer() {
    comingToPlayer = true;
    t = 0;
    startPos.set(position.x, position.y);
    targetPos.set(random(70, width - 70), height - 80);
  }
  
  //Updates the arc, size, amd miss check
  void update() {
    PVector prevPos = position.copy();
    PVector prevVel = velocity.copy();
    
    t += shotSpeed;
    float clampedT = constrain(t, 0, 1);
    float lobOffset = sin(clampedT * PI) * arcHeight;

    position.x = startPos.x + (targetPos.x - startPos.x) * t;
    position.y = (startPos.y + (targetPos.y - startPos.y) * t) - lobOffset;
    
    //Chnage in position in frame
    //change in velocity
    velocity = PVector.sub(position, prevPos);
    acceleration = PVector.sub(velocity, prevVel);
    
    if (comingToPlayer) {
      // When the ball is sent back the the play, it grows in size.
      size = minSize + (maxSize - minSize) * clampedT;
      if (t >= 1.15 || position.y - size / 2.0 > height) {
        gameOver = true;
      }
    } else {
      // When the ball is sent back the the opponent, it shrinks in size.
      size = maxSize + (minSize - maxSize) * clampedT;
      if (t >= 1.0) {
        serveToPlayer();
      }
    }
  }
  
  //Draws the ball
  void display() {
    image(ball, position.x, position.y, size, size);
  }
}
