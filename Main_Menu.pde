void MainMenu () {
  //Resetting Cheats
  PowerBarL = 650;
  PowerBarR = 650;
  Lpowerup = false;
  Rpowerup = false;
  Lattackdone = true;
  Rattackdone = true;
  Ldefencedone = true;
  Rdefencedone = true;
  P1win = false;
  P2win = false;
  //----------------------------------------------------------------------------------------------------------------------
  //Setup
  cheat = true;
  textAlign(CENTER, CENTER);
  image(MMback, 0, 0);
  textSize(125);
  rectMode(CORNERS);
  stroke(255);
  strokeWeight(5);
  noFill();
  rect(100, 300, 600, 400); //Play Game
  rect(100, 500, 600, 600); //How To Play
  rect(100, 700, 600, 800); //Settings
  //----------------------------------------------------------------------------------------------------------------------
  if (mouseX >= 100 && mouseX <= 600 && mouseY >= 500 && mouseY <=600) { //Button For How To Play
    fill(150, 100);
    rect(100, 500, 600, 600);
    if (mousePressed == true) {
      click.trigger();
      clear();
      state = 3;
    }
  }
  //----------------------------------------------------------------------------------------------------------------------
  if (mouseX >= 100 && mouseX <= 600 && mouseY >= 700 && mouseY <=800) { //Button For Options
    fill(150, 100);
    rect(100, 700, 600, 800);
    if (mousePressed == true) {
      click.trigger();
      clear();
      state = 4;
    }
  }
  //----------------------------------------------------------------------------------------------------------------------
  if (mouseX >= 100 && mouseX <= 600 && mouseY >= 300 && mouseY <=400) { //Button For Play Game
    fill(150, 100);
    rect(100, 300, 600, 400);
    if (mousePressed == true) {
      //Resets Everything When You Start A Game
      P1score = 0;
      P2score = 0;
      click.trigger();
      resetPaddleStats();
      padLeftY = height/2;
      padRightY = height/2;
      ballX = width/2;
      ballY = height/2;
      serveBall(random(1) < 0.5 ? -1 : 1);
      duration = 3;
      time = 3;
      P1text = false;
      P2text = false;
      state = 5;
    }
  }
  //----------------------------------------------------------------------------------------------------------------------
  //Options Setup-Up
  textSize(50);

  //Play Game
  fill(255);
  text("Play Game", 350, 350);

  //How To Play
  text("Controls", 350, 550);

  //Options
  text("Settings", 350, 750);

  if (state == 5) clear();
}
