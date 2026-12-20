// Update the score and prepare the next serve exactly once per goal.
void checkForPoint() {
  if (ballX + BALLdiam/2 >= 1500) {
    P1score++;
    P1text = true;
    P1message = int(random(24));
    ballX = padRightX - padBorder - BALLdiam/2;
    ballY = padRightY + padHr/2;
    serveBall(-1);
  } else if (ballX - BALLdiam/2 <= 100) {
    P2score++;
    P2text = true;
    P2message = int(random(24));
    ballX = padLeftX + padW + padBorder + BALLdiam/2;
    ballY = padLeftY + padHl/2;
    serveBall(1);
  } else {
    return;
  }

  if (CurrentSong == 3) Boom.trigger();
  else ScoreSound.trigger();
  scoreFramesLeft = 90;
  P1win = P1score == 7;
  P2win = P2score == 7;
  if (P1win || P2win) state = 6;
}

void drawScore() {
  if (scoreFramesLeft > 0) {
    if (P1text) fill(255, 50, 50);
    else fill(50, 50, 255);
    scoreMessages();
  }

  fill(0);
  textSize(100);
  text(P1score, 80, 100);
  text(P2score, 1525, 100);
}
