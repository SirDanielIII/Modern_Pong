void Scoring () {
  colorMode(RGB);
  //Text Setup
  fill(0);
  textSize(100);
  textAlign(CENTER, CENTER);
  //----------------------------------------------------------------------------------------------------------------------
  //Left Side Score
  if (ballX + BALLdiam/2 >= 1500) {
    if (CurrentSong != 3) ScoreSound.trigger();
    if (CurrentSong == 3) Boom.trigger();
    P1score+=1;
    P1text = true;
    if (P1text == true) {
      fill(255, 50, 50);
      scoreMessages();
      fill(0);
      ballX = 1380;
      ballY = padRightY + padHl/2;
      ballSpeedX = 0;
      ballSpeedY = 0;
      padSpeedl = 0;
      padSpeedr = 0;
      //Random Messages (Player 1)
      P1message = int(random(0, 23));
      LeftJustWon = true;
      if (LeftJustWon == true) {
        gStart = true;
      }
    }
  }
  //----------------------------------------------------------------------------------------------------------------------
  //Right Side Score
  if (ballX - BALLdiam/2<= 100) {
    if (CurrentSong != 3) ScoreSound.trigger();
    if (CurrentSong == 3) Boom.trigger();
    P2score+=1;
    P2text = true;
    SX = 1;
    SY = int(random(1, 2));
    if (P2text == true) {
      fill(50, 50, 255);
      scoreMessages();
      fill(0);
      ballX = 220;
      ballY = padLeftY + padHr/2;
      ballSpeedX = 0;
      ballSpeedY = 0;
      padSpeedl = 0;
      padSpeedr = 0;
      //Random Messages (Player 2)
      P2message = int(random(0, 23));
      RightJustWon = true;
      if (RightJustWon == true) {
        gStart = true;
      }
    }
  }
  //----------------------------------------------------------------------------------------------------------------------
  //Showing Points
  text(P1score, 80, 100);
  text(P2score, 1525, 100);

  if (P1score == 7) {
    P1win = true;
    state = 6;
  }
  if (P2score == 7) {
    P2win = true;
    state = 6;
  }
}
