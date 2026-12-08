//Bee class
class Bee {
  //Variables
  float x;
  float baseY;
  float currentY;
  float angle;
  float speed;
  float beeScale;
  float wingOffset;

  // Constructor
  Bee() {
    reset();
  }

  // Spawns the bee off-screen to the left after it completes a lap and resets randomizes it's variables.
  void reset() {
    x = random(-600, -150);
    baseY = random(100, height - 100);
    angle = random(TWO_PI);
    speed = random(2.5, 5.5);
    beeScale = random(2.5, 4.0);
    wingOffset = random(TWO_PI);
  }

  // Handles math, movement, and edge checking.
  void update() {
    x += speed;
    currentY = baseY + sin(angle) * 50;
    angle += 0.05;
    //if it's position is past the width, reset.
    if (x > width + 150) {
      reset();
    }
  }

  // Draws the bee
  void display() {
    pushMatrix();
    translate(x, currentY);
    scale(beeScale);

    // Animated Wings beind the bee.
    fill(255, 255, 255, 190);
    noStroke();
    float wingY = sin(frameCount * 0.8 + wingOffset) * 5;
    ellipse(0, -10 + wingY, 15, 20);

    // Draws the Bee with the wings in front of bee.
    image(bee, 0, 0, 40, 25);
    ellipse(-3, -10 + wingY, 15, 20);
    popMatrix();
  }
}
