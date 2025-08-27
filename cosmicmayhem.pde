PImage alienImage;
PImage topImage;
PFont gameplayFont; 
PFont digitaltechFont; 
float yoff = 0.0; //keep track of the vertical dimension of Perlin noise


String playerName = "";
int gameState = 0;  //0: Start Screen, 1: Gameplay, 2: Game Over
int countBAD = 0;
int countYOU = 0; 

float gunX = 350;
float gunY = 480; 
float bulletX = 350; 
float bulletY = 470;

float badX = 350; 
float badY = 0;

boolean moveDown = true;
boolean moveUp = false; 

void setup() {
  
 
  size(500, 500);
  background(255);
  alienImage = loadImage("alien.png"); //alien image loaded
  topImage = loadImage("top.png"); //startscreen image loaded
  
 gameplayFont = createFont("gameplay.ttf",1);
  textFont(gameplayFont);
  
 digitaltechFont = createFont("digitaltech.otf",1);
  textFont(digitaltechFont);
  
    displayStartScreen();
}
void background(){
  background(#702963); //background colour set

  fill(0); //fill colour = black

  // 
  beginShape();

  float xoff = 0; //keep track of the horizontal dimension of Perlin noise

  //iterate over horizontal pixels
  for (float x = 0; x <= width; x += 10) {
    //calculate the y value using Perlin noise, and map it to a range
    float y = map(noise(xoff, yoff), 0, 1, 200, 300); 
    
    //set the vertex for the wave
    vertex(x, y); 
    
    //increment the horizontal dimension for Perlin noise
    xoff += 0.05;
  }
  
  //increment the vertical dimension for Perlin noise
  yoff += 0.01;
  
  //close the shape by connecting the last and first vertices
  vertex(width, height);
  vertex(0, height);
  
  endShape(CLOSE); //end drawing the shape
}

void draw() {
  background(255); 

  if (gameState == 0) {
    displayStartScreen();
  } else if (gameState == 1) {
    playGame();
  } else if (gameState == 2) {
    displayGameOver();
  } else if (gameState == 3) {
    displayGameWin();
  } else if (gameState == 4) {
    displayInstructions();
  }
}

void displayStartScreen() { //the first screen user is presented with
  
  background(); 
  textFont(gameplayFont);
  fill(#FFFFFF);
  textSize(12);
  textAlign(500, 450);
  fill(#ECBAE8);
  String[] displayinfo = { 
    "Your planet is being attacked by aliens from another galaxy",
    "Don't let them destroy your planet",
    "lead your planet to victory!"
  };
   for (int i = 0; i < displayinfo.length; i++) {
    text(displayinfo[i], 20, 400 + i * 20);
  }
  
  fill(0);
  textSize(26);
  textAlign(CENTER, CENTER);
  text("Welcome to Alien Invaders!", width / 2, height / 5); //main title
  
  //drawbox where user enters name
  fill(255,255,255);
  textSize(20);
  text("Enter your name:", width / 2, 150); 
  rectMode(CENTER);
  fill(200);
  rect(250, 200, 300, 40);

  fill(0);
  textAlign(LEFT, CENTER); //align text to the left
  text(playerName, 250 - 140, 200); //position playerName relative to the left edge of the rectangle

  fill(0, 0, 255);
  rect(width / 2, height / 2 + 20, 200, 50);
  fill(255);

  textSize(16);
  text("START GAME", width / 2 - 50 , height / 2 + 20);
  
  //button for instructions
  fill(255, 0, 0); //red
  rect(width / 2, height / 2 + 100, 200, 50);
  fill(255);
  text("INSTRUCTIONS", width / 2 - 60, height / 2 + 100);
  
 image(topImage, 150, -30, 160, 160); //draw warrior and alien image
}

void displayInstructions() {
  background(0);
drawStarsBackground();

  fill(#f000ff);
  textSize(26);
  textAlign(CENTER, CENTER);
  text("Instructions", width / 2, height / 5);
  
  fill(#4deeea);
  textFont(digitaltechFont);
  textSize(14);
  textAlign(LEFT, CENTER);
  String[] instructions = {
    "- Use LEFT and RIGHT arrow keys to move the gun.",
    "- Press SPACEBAR to shoot.",
    "- hoot the aliens to increase your score by 1 point.",
    "- Avoid letting the aliens reach the bottom or they gain a point.",
    "- Reach 10 points to win the game.",
    " - You will lose if aliens reach 10 points."
  };
  
  for (int i = 0; i < instructions.length; i++) {
    text(instructions[i], 50, 150 + i * 30);
  }
  
  //back button
  textFont(gameplayFont);
  fill(0, 0, 255); //blue 
  rect(width / 2, height - 50, 100, 40);
  fill(255);
  textSize(16);
  text("BACK", width / 2 - 20, height - 53);
  
  
}


void mousePressed() {
  if (gameState == 0) {
    if (mouseX > width / 2 - 100 && mouseX < width / 2 + 100 && mouseY > height / 2 + 20 && mouseY < height / 2 + 70) {
      gameState = 1;  //start the game when mouse is clicked on the start screen button
    } else if (mouseX > width / 2 - 100 && mouseX < width / 2 + 100 && mouseY > height / 2 + 100 && mouseY < height / 2 + 150) {
      gameState = 4; //display instructions when instructions button is clicked
    }
  } else if (gameState == 2 || gameState == 3) {
    resetGame();    //restart the game when mouse is clicked after game over or winning screen
    gameState = 0;
  } else if (gameState == 4) {
    if (mouseX > width / 2 - 50 && mouseX < width / 2 + 50 && mouseY > height - 70 && mouseY < height - 30) {
      gameState = 0; //go back to start screen when back button is clicked
    }
  }
}
void keyTyped() {
  if (keyCode != BACKSPACE) { 
    playerName += key;
  } else if (playerName.length() > 0) {
    playerName = playerName.substring(0, playerName.length() - 1);
  }
}

void resetGame() {
  countBAD = 0;
  countYOU = 0;
}

void drawGun(float x, float y) {
  fill(0,255,0);
  bulletX = gunX + 2;
  ellipse(bulletX - 15, bulletY - 15, 10, 10);
  
  stroke(0); //black
  fill(0); //back
  
  //draw barrel (top)
  rect(x - 15, y - 65, 10, 30, 5); //draw barrel
  
  //draw gun body (middle)
  fill(255, 0, 0); //red
  rect(x - 15, y - 30, 20, 60, 30); //draw gun body
  
  //draw trigger (bottom)
  fill(255, 0, 0); //red
  rect(x-5, y, 40, 20, 4); //draw trigger
  
}


void playGame() {
  drawGradientBackground();//draw background gradient
  drawAsteroidBackground(); //draw asteriods
  drawStarsBackground(); //draw star background
  drawExitButton(); //draw exit button

  
  drawGun(gunX, gunY); //draw the gun at x,y
 
   
  fill(0,255,0); //green
  textAlign(0);
  text(playerName, 400, 50); //display playerName as part of the "YOU" score
  text("Score: " + countYOU, 300, 50); //display the score
  
  fill(255,0,0);//red
  text("ALIENS", 50, 50); //aliens score text
  text("Score:" + countBAD, 150, 50); //text for alien score
  
 
  image(alienImage, badX, badY, 50, 50); //draw green goblin image 
  if (countBAD >= 20) {
    gameState = 2 ; //if alien score is more than 20 = lose screen
  }
  if (countYOU >= 20) {
    gameState = 3; //if player score is more than 20 = win scren 
  }

  if (keyPressed == true && key == CODED && keyCode == LEFT) { 
    gunX = gunX - 10; 
  } //moving gun left arrow key

  if (keyPressed == true && key == CODED && keyCode == RIGHT) {
    gunX = gunX + 10; 
  } //moving gun right arrow key

  if (moveDown == true) {
    badY = badY + 4; 
  } //alien 

  if (badY <= 650) {
    moveDown = true;
  } //alien moving down

  if (badY > 650) { 
    badY = 0;
    badX = random(30, 670); 
    moveDown = true; //once alien reaches 650 - goes back to top but random x value
    countBAD++; //if alien reaches bottom then enemy score increases 
  } 

  if (keyPressed && key == ' ') {
    moveUp = true; 
  } //space bar pressed to move bullet 

  if (moveUp == true) { 
    bulletY = bulletY - 10; 
  } //bullet goes to y value 

  if (bulletY < 10) { 
    bulletY = 650; 
    moveUp = false;
  } //bullet will not move again until space bar is pressed (resets bullet) 

  if (bulletY < badY + 50 && bulletY > badY - 50 && bulletX < badX + 50 && bulletX > badX - 50) {
    badY = 0; 
    badX = random(30, 670); 
    moveDown = true; 
    countYOU++; //if alien hit = YOU count increases 
  }
}


void displayGameOver() { //when player loses 
 background(255, 0, 0);
  textSize(32);
  fill(255);
  textAlign(CENTER, CENTER);
  text("Game Over! Your Score: " + countYOU, width / 2, height / 2);
  textSize(20);
  text("CLICK again to play again", width / 2, height / 2 + 50);
}

void displayGameWin (){ //when player wins
  background(0, 255, 0);
  textSize(32);
  fill(255);
  textAlign(CENTER, CENTER);
  text("YOU WIN! Your Score: " + countYOU, width / 2, height / 2);
  textSize(20);
  text("CLICK anywhere to play again", width / 2, height / 2 + 50);
}
 
 void drawGradientBackground() { //main game background
  //define top and bottom colours for the gradient
  color topColor = color(0); //black
  color bottomColor = color(50, 0, 100); // Purple
  
  //draw the gradient background
  for (int y = 0; y < height; y++) {
    //put colour between top and bottom based on y-coordinate
    float gradientFactor = map(y, 0, height, 0, 1);
    color gradientColor = lerpColor(topColor, bottomColor, gradientFactor);
    stroke(gradientColor);
    line(0, y, width, y);
  }
}

void drawExitButton() {
  //position of the exit button
  float exitButtonX = 480;
  float exitButtonY = 75;
  float buttonSize = 35; //size of the exit button
  
  //draw the exit button as a small circular shape
  
  fill(#FFC0CB); //red
  ellipse(exitButtonX, exitButtonY, buttonSize, buttonSize);
  stroke(0); //white for the "x"
  strokeWeight(4); //weight of stroke
  line(exitButtonX - 10, exitButtonY - 10, exitButtonX + 10, exitButtonY + 10); //diagonal line: top-left to bottom-right
  line(exitButtonX + 10, exitButtonY - 10, exitButtonX - 10, exitButtonY + 10); //diagonal line: top-right to bottom-left
  strokeWeight(1);

}

void mouseClicked() {
  //check if the mouse is clicked inside the exit button
  float exitButtonX = 480;
  float exitButtonY = 75;
  float buttonSize = 35; //size of the exit button
  
  if (dist(mouseX, mouseY, exitButtonX, exitButtonY) < buttonSize / 2) {
    //if clicked inside the exit button, navigate back to the start screen
    gameState = 0;
  }
}


void drawStarsBackground() {  
  //draw multiple tiny dots randomly across the canvas
  for (int i = 0; i < 100; i++) {
    float x = random(width); //random x-coordinate
    float y = random(height); //random y-coordinate
    if (random(1) < 0.05) { //5% chance of drawing a purple dot
      fill(150, 0, 255); //purple 
    } else {
      fill(255); //White for stars
    }
    noStroke(); //no stroke for the stars
    ellipse(x, y, 1, 1); //draw a tiny dot (star) at the random position
  }
}

void drawAsteroidBackground() {
  //draw multiple mini asteroids to create a background
  
  //set stroke and fill colours for the asteroids
  stroke(150); //gray
  fill(100); //dark Gray
  
  //draw multiple mini asteroids using custom coordinates
  drawAsteroid(100, 200, 20, 0); //no rotation
  drawAsteroid(300, 132, 18, radians(45)); //rotate by 45 degrees
  drawAsteroid(70, 80, 18, radians(90)); //rotate by 90 degrees
  drawAsteroid(300, 400, 15, 0); //no rotation
  drawAsteroid(360, 245, 18, radians(-30)); //rotate by -30 degrees
  drawAsteroid(500, 100, 25, 0); //no rotation
  drawAsteroid(200, 500, 18, radians(60)); //rotate by 60 degrees
  drawAsteroid(100, 400, 18, 0); //no rotation
}

void drawAsteroid(float x, float y, float radius, float rotationAngle) {
  //custom function to draw a mini asteroid
  pushMatrix(); //save the current transformation matrix
  
  translate(x, y); //translate to the asteroid's position
  rotate(rotationAngle); //rotate the asteroid
  
  //draw irregular shape resembling an asteroid
  beginShape();
  vertex(20, 0);
  vertex(8, 5);
  vertex(13, 14);
  vertex(0, 20);
  vertex(-5, 10);
  vertex(-15, 11);
  vertex(-20, 0);
  vertex(-15, -10);
  vertex(-5, -13);
  vertex(0, -20);
  vertex(13, -15);
  vertex(8, -5);
  endShape(CLOSE);
  
  popMatrix(); //restore the previous transformation matrix
}
