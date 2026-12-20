// Award the point once, keeping the shot's position and velocity for its exit.
void checkForPoint() {
  if (ballX + BALLdiam/2 >= 1500) {
    P1score++;
    P1text = true;
    P1message = int(random(24));
  } else if (ballX - BALLdiam/2 <= 100) {
    P2score++;
    P2text = true;
    P2message = int(random(24));
  } else {
    return;
  }

  if (CurrentSong == 3) Boom.trigger();
  else ScoreSound.trigger();
  scoreFramesLeft = 90;
  P1win = P1score == 7;
  P2win = P2score == 7;
}

boolean ballOnScreen() {
  float radius = BALLdiam / 2.0;
  return ballX > -radius && ballX < width + radius &&
         ballY > -radius && ballY < height + radius;
}

void finishShot() {
  // After a goal the ball travels freely, without collisions or another score.
  ballX += ballSpeedX;
  ballY += ballSpeedY;
  if (!ballOnScreen() && (P1win || P2win)) state = 6;
}

void prepareNextServe() {
  if (P1text) {
    ballX = padRightX - padBorder - BALLdiam/2;
    ballY = padRightY + padHr/2;
    serveBall(-1);
  } else {
    ballX = padLeftX + padW + padBorder + BALLdiam/2;
    ballY = padLeftY + padHl/2;
    serveBall(1);
  }
  P1text = false;
  P2text = false;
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
