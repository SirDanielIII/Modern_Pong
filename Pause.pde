void pause() {
  rectMode(CORNERS);
  colorMode(RGB);
  noStroke();
  //Outer Rectangle
  fill(0, 150);
  rect(0, 0, 1600, 900);
  //Inner Rectangle
  stroke(255);
  strokeWeight(2);
  fill(0, 200);
  rect(550, 250, 1050, 760);

  fill(255);
  textSize(70);
  text("Paused", 800, 310);
  //Stops Paddles From Moving
  padSpeedl = 0;
  padSpeedr = 0;
  //----------------------------------------------------------------------------------------------------------------------
  //Pause Menu Options  
  ////Return To Game
  fill(0);  
  stroke(255);
  if (mouseX >= 625 && mouseX <= 975 && mouseY >= 370 && mouseY <=430) {
    fill(50);
    if (mousePressed == true) {
      pause = false;
      clear();
      click.trigger();
      state = 5;
      redrawGameField();
      battleUI();
      castNewBall();
      Scoring();
      fill(255);
      text("Get Ready", 800, 150);
      Ppause = true; //For The Delay After Returning To The Game
    }
  }
  if (pause == true) { //Displays Pause Menu Options
    rect(625, 370, 975, 430);
    textSize(30);
    fill(255);
    text("Return To Game", 800, 400);
    //----------------------------------------------------------------------------------------------------------------------
    //Controls
    fill(0);
    stroke(255);
    if (mouseX >= 625 && mouseX <= 975 && mouseY >= 470 && mouseY <=530) {
      fill(50);
      if (mousePressed == true) {
        click.trigger();
        state = 3;
        if (GodMode == false) {
          if (pauseDirectX == false) ballSpeedX = -NXforward;
          if (pauseDirectX == true) ballSpeedX = NXforward; 
          if (pauseDirectY == false) ballSpeedY = -NYdown;
          if (pauseDirectY == true) ballSpeedY = NYdown;
          padSpeedl = 10;
          padSpeedr = 10;
        }
        if (GodMode == true) {
          if (pauseDirectX == false) ballSpeedX = -GXforward; 
          if (pauseDirectX == true) ballSpeedX = GXforward; 
          if (pauseDirectY == false) ballSpeedY = -GYdown;
          if (pauseDirectY == true) ballSpeedY = GYdown;
          padSpeedl = 25;
          padSpeedr = 25;
        }
      }
    }
    rect(625, 470, 975, 530);
    textSize(30);
    fill(255);
    text("Controls", 800, 500);
    //----------------------------------------------------------------------------------------------------------------------
    //Settings
    fill(0);
    stroke(255);
    if (mouseX >= 625 && mouseX <= 975 && mouseY >= 570 && mouseY <=630) {
      fill(50);
      if (mousePressed == true) {
        click.trigger();
        clear();
        state = 4;
      }
    }
    rect(625, 570, 975, 630);
    textSize(30);
    fill(255);
    text("Settings", 800, 600);
    //----------------------------------------------------------------------------------------------------------------------
    //Quit Game
    fill(0);
    stroke(255);
    if (mouseX >= 625 && mouseX <= 975 && mouseY >= 670 && mouseY <=730) {
      fill(50);
      if (mousePressed == true) {
        click.trigger();
        ballX = width/2;
        ballY = height/2;
        duration = 3;
        time = 3;
        pause = false;
        state = 2;
        clear();
      }
    }
    rect(625, 670, 975, 730);
    textSize(30);
    fill(255);
    text("Quit Game", 800, 700);
  }
}
