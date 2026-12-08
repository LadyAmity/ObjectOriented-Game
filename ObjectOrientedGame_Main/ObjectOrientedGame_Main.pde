Bee[] swarm = new Bee[3];
Ball gameBall;
Player player;

PImage backGround;
PImage playerBracket;
PImage opponentBracket;
PImage opponent;
PImage ball;
PImage bee;
PImage start;

int score = 0;
float swingTime = 0;
boolean gameOver = false;
boolean gameStarted = false;

void setup() {
  size(400, 500);
  imageMode(CENTER);

  backGround = loadImage("Background.png");
  opponent = loadImage("Opponent.png");
  opponentBracket = loadImage("Opponent-Bracket.png");
  ball = loadImage("Ball.png");
  playerBracket = loadImage("Player-Bracket.png");
  bee = loadImage("Bee.png");
  start = loadImage("start.png");

  gameBall = new Ball(100, 200);
  player = new Player(playerBracket, width / 2.0, height - 80);
  
  for (int i = 0; i < swarm.length; i++) {
    swarm[i] = new Bee();
  }
}

void draw() {
  image(backGround, 200, 250);

  pushMatrix();
  translate(100, 300);
  rotate(sin(swingTime) * 0.2);
  image(opponent, 0, 0);
  popMatrix();

  image(opponentBracket, gameBall.position.x, gameBall.position.y + 30);

if (!gameStarted) {
    image(start, 200, 250);
  } else if (!gameOver) {

    gameBall.update();
    player.update();
    if (player.checkCollision(gameBall)) {
      score++;
    }
    gameBall.display();
    player.display();
    for (int i = 0; i < swarm.length; i++) {
    swarm[i].update();
    swarm[i].display();
    }
    
    swingTime += 0.05;

    fill(0);
    textAlign(LEFT, TOP);
    textSize(22);
    text("Score: " + score, 16, 16);
  } else {
    fill(255, 0, 0);
    rect(0, 0, 400, 500);
    fill(0);
    textAlign(CENTER, CENTER);
    textSize(24);
    text("GAME OVER\nScore: " + score + "\nPress R to restart", width / 2.0, height / 2.0);
  }

  fill(0);
  textAlign(LEFT, TOP);
  textSize(22);
  text("Score: " + score, 16, 16);
}

void mousePressed() {
  if (!gameStarted) {
    gameStarted = true;
  }
}

void keyPressed() {
  if (key == 'r' || key == 'R') {
    score = 0;
    swingTime = 0;
    gameOver = false;
    gameBall = new Ball(100, 200);
    player = new Player(playerBracket, width / 2.0, height - 80);
  }
}
