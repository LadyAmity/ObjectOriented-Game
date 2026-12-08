PImage backGround;
PImage playerBracket;
PImage opponentBracket;
PImage opponent;
PImage ball;

int score = 0;
float swingTime = 0;
Ball gameBall;
Player player;
boolean gameOver = false;

void setup() {
  size(400, 500);
  imageMode(CENTER);

  backGround = loadImage("Background.png");
  opponent = loadImage("Opponent.png");
  opponentBracket = loadImage("Opponent-Bracket.png");
  ball = loadImage("Ball.png");
  playerBracket = loadImage("Player-Bracket.png");

  gameBall = new Ball(100, 200);
  player = new Player(playerBracket, width / 2.0, height - 80);
}

void draw() {
  image(backGround, 200, 250);

  pushMatrix();
  translate(100, 300);
  rotate(sin(swingTime) * 0.2);
  image(opponent, 0, 0);
  popMatrix();

  image(opponentBracket, gameBall.position.x, gameBall.position.y + 30);

  if (!gameOver) {
    gameBall.update();
    if (player.checkCollision(gameBall)) {
      score++;
    }
    gameBall.display();
    swingTime += 0.05;
  }

  player.update();
  player.display();

  fill(0);
  textAlign(LEFT, TOP);
  textSize(22);
  text("Score: " + score, 16, 16);
}
