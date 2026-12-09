/*
In this game you play tennis/batminton with an npc.
Move your bracket around with your mouse and hit the ball back.
Click to start game.
Press r to restart.
don't drop the ball.
music from: https://pixabay.com/music/rock-energetic-593044/
sound effect from: https://pixabay.com/sound-effects/film-special-effects-tennis-ball-hit-151257/
*/

//Importing sound library + declaration
import processing.sound.*;
SoundFile music;
SoundFile hit;


// Assigns the objects and arraylist.
Bee[] swarm = new Bee[3];
Ball gameBall;
Player player;

// PImages
PImage backGround;
PImage playerBracket;
PImage opponentBracket;
PImage opponent;
PImage ball;
PImage bee;
PImage start;

// Variables
int score = 0;
float swingTime = 0;
boolean gameOver = false;
boolean gameStarted = false;

// setup
void setup() {
  size(400, 500);
  imageMode(CENTER);

  //assigns files for Pimages
  backGround = loadImage("Background.png");
  opponent = loadImage("Opponent.png");
  opponentBracket = loadImage("Opponent-Bracket.png");
  ball = loadImage("Ball.png");
  playerBracket = loadImage("Player-Bracket.png");
  bee = loadImage("Bee.png");
  start = loadImage("start.png");
  
  //New objects
  gameBall = new Ball(100, 200);
  player = new Player(playerBracket, width / 2.0, height - 80);
  
  //Load the soundfile
  music = new SoundFile(this, "atlasaudio-energetic-593044.mp3");
  hit = new SoundFile(this, "soundreality-tennis-ball-hit-151257.mp3");
  music.play();
  music.amp(0.3);
  
  // loop for bees. 
  for (int i = 0; i < swarm.length; i++) {
    swarm[i] = new Bee();
  }
}

//Draw
void draw() {
  //Background image
  image(backGround, 200, 250);

  //Opponent, swings left and right
  pushMatrix();
  translate(100, 300);
  rotate(sin(swingTime) * 0.2);
  image(opponent, 0, 0);
  popMatrix();

  //Opponent bracket, follows the ball.
  image(opponentBracket, gameBall.position.x, gameBall.position.y + 30);

  // Cnce the game is running, show the start screen
  if (!gameStarted) {
      image(start, 200, 250);
      //After click, run game. Run game when not lost.
    } else if (!gameOver) {
      gameBall.update();
      player.update();
      //if the ball collides with the player, add a point to the score and 
      //play sound effect
      if (player.checkCollision(gameBall)) {
        hit.play();
        score++;
      }
      //draws the displayers for player and ball.
      gameBall.display();
      player.display();
      //Update and draw for each bee in the swarm/arraylist
      for (int i = 0; i < swarm.length; i++) {
      swarm[i].update();
      swarm[i].display();
      }
      
      //Opponent swing animation timer.
      swingTime += 0.05;
      
      //If the player misses a pass, game over.
    } else {
      fill(255, 0, 0);
      rect(0, 0, 400, 500);
      fill(0);
      textAlign(CENTER, CENTER);
      textSize(24);
      // "/n" inserts line break apparently
      text("GAME OVER\nScore: " + score + "\nPress R to restart", width / 2.0, height / 2.0);
    }
    
    //Displayes score on top left of screen
    fill(0);
    textAlign(LEFT, TOP);
    textSize(22);
    text("Score: " + score, 16, 16);
}

//If mouse clicked, start game
void mousePressed() {
  if (!gameStarted) {
    gameStarted = true;
  }
}

//If r pressed, restart game.
void keyPressed() {
  if (key == 'r' || key == 'R') {
    score = 0;
    swingTime = 0;
    gameOver = false;
    gameBall = new Ball(100, 200);
    player = new Player(playerBracket, width / 2.0, height - 80);
  }
}
