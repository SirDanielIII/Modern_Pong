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
      ballX = padRightX - padBorder - BALLdiam/2;
      ballY = padRightY + padHr/2;
      serveBall(-1);
      //Random Messages (Player 1)
      P1message = int(random(0, 23));
    }
  }
  //----------------------------------------------------------------------------------------------------------------------
  //Right Side Score
  if (ballX - BALLdiam/2<= 100) {
    if (CurrentSong != 3) ScoreSound.trigger();
    if (CurrentSong == 3) Boom.trigger();
    P2score+=1;
    P2text = true;
    if (P2text == true) {
      fill(50, 50, 255);
      scoreMessages();
      fill(0);
      ballX = padLeftX + padW + padBorder + BALLdiam/2;
      ballY = padLeftY + padHl/2;
      serveBall(1);
      //Random Messages (Player 2)
      P2message = int(random(0, 23));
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
