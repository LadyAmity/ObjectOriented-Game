class Ball {
  PVector position;
  PVector startPos;
  PVector targetPos;
  
  float t = 0;
  float shotSpeed = 0.04;
  float arcHeight = 90;
  float size;
  float minSize = 18;
  float maxSize = 60;
  
  boolean comingToPlayer = true;
  
  Ball(float oppX, float oppY) {
    position = new PVector(oppX, oppY);
    startPos = new PVector(oppX, oppY);
    targetPos = new PVector(random(80, width - 80), height - 90);
    size = minSize;
  }
  
  void returnToOpponent(float oppX, float oppY) {
    comingToPlayer = false;
    t = 0;
    startPos.set(position.x, position.y);
    targetPos.set(oppX, oppY);
  }
  
  void serveToPlayer() {
    comingToPlayer = true;
    t = 0;
    startPos.set(position.x, position.y);
    targetPos.set(random(70, width - 70), height - 80);
  }
  
  void update() {
    t += shotSpeed;
    float clampedT = constrain(t, 0, 1);
    float lobOffset = sin(clampedT * PI) * arcHeight;

    position.x = startPos.x + (targetPos.x - startPos.x) * t;
    position.y = (startPos.y + (targetPos.y - startPos.y) * t) - lobOffset;

    if (comingToPlayer) {
      size = minSize + (maxSize - minSize) * clampedT;
      if (t >= 1.15 || position.y - size / 2.0 > height) {
        gameOver = true;
      }
    } else {
      size = maxSize + (minSize - maxSize) * clampedT;
      if (t >= 1.0) {
        serveToPlayer();
      }
    }
  }
  
  void display() {
    image(ball, position.x, position.y, size, size);
  }
}
