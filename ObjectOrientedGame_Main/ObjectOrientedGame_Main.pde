Bee[] swarm = new Bee[3];

PImage backGround;
PImage playerBracket;
PImage opponentBracket;
PImage opponent;
PImage ball;
PImage bee;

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
  bee = loadImage("Bee.png");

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

  if (!gameOver) {
    gameBall.update();
    if (player.checkCollision(gameBall)) {
      score++;
    }
    gameBall.display();
    player.update();
    player.display();
    swingTime += 0.05;
    for (int i = 0; i < swarm.length; i++) {
      swarm[i].update();
      swarm[i].display();
    }
  } else {
    fill(255, 0, 0);
    
    rect(0, 0, 400, 500);
    fill(0);
    textAlign(CENTER, CENTER);
    textSize(28);
    text("GAME OVER\nPress R to restart", width / 2.0, height / 2.0);
  }

  fill(0);
  textAlign(LEFT, TOP);
  textSize(22);
  text("Score: " + score, 16, 16);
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
