PImage backGround;
PImage playerBracket;
PImage opponentBracket;
PImage opponent;
PImage ball;

float swingTime = 0;
Ball gameBall;
PVector gravity;
boolean gameOver = false;

void setup() {
  size(400, 500);
  backGround = loadImage("Background.png");
  opponent = loadImage("Opponent.png");
  opponentBracket = loadImage("Opponent-Bracket.png");
  ball = loadImage("Ball.png");
  playerBracket = loadImage("Player-Bracket.png");
  
  gravity = new PVector(0, 0.25);
  gameBall = new Ball(width / 2.0, 120);
}

void draw() {
  imageMode(CENTER);
  image(backGround, 200, 250);
  
  pushMatrix();
  translate(100, 300);
  rotate(sin(swingTime) * 0.2);
  image(opponent, 0, 0);
  popMatrix();
  
  image(opponentBracket, 100, 200);
  image(playerBracket, mouseX, mouseY - 50);
  
  gameBall.applyforce(gravity);
  gameBall.update();
  gameBall.checkEdges();
  gameBall.display();
  swingTime += 0.05;
  
  swingTime += 0.05;
}
