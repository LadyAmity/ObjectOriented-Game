PImage backGround;
PImage playerBracket;
PImage opponentBracket;
PImage opponent;
PImage ball;

float swingTime = 0;
Ball gameBall;
Player player;
PVector gravity;
boolean gameOver = false;

void setup() {
  size(400, 500);
  backGround = loadImage("Background.png");
  opponent = loadImage("Opponent.png");
  opponentBracket = loadImage("Opponent-Bracket.png");
  ball = loadImage("Ball.png");
  playerBracket = loadImage("Player-Bracket.png");
  
  gravity = new PVector(0, 0.2);
  gameBall = new Ball(width / 2.0, 120);
  player = new Player(playerBracket, width / 2.0, height - 80);
}

void draw() {
  imageMode(CENTER);
  image(backGround, 200, 250);
  
  pushMatrix();
  translate(100, 300);
  rotate(sin(swingTime) * 0.2);
  image(opponent, 0, 0);
  popMatrix();
  
  image(playerBracket, mouseX, mouseY - 50);
  opponentBracket();
  
  gameBall.update();
  player.checkCollision(gameBall);
  gameBall.display();
  
  player.update();
  player.display();
  
  swingTime += 0.05;
}

void opponentBracket() {
  image(opponentBracket, gameBall.position.x, gameBall.position.y + 30);
}
