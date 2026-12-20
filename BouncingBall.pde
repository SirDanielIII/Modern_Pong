void bounceBall() {
  if (pause) return;

  int radius = BALLdiam / 2;
  int bottom = height - radius;
  ballY = Math.max(radius, Math.min(ballY, bottom));

  // Only return a ball crossing the front of a paddle from the playing field.
  int previousX = ballX - ballSpeedX;
  int leftContact = padLeftX + padW + radius;
  int rightContact = padRightX - radius;
  if (ballSpeedX < 0 && previousX >= leftContact && ballX <= leftContact &&
      ballY >= padLeftY && ballY <= padLeftY + padHl) {
    bounceOffPaddle(leftContact, padLeftY + padHl / 2);
  } else if (ballSpeedX > 0 && previousX <= rightContact && ballX >= rightContact &&
             ballY >= padRightY && ballY <= padRightY + padHr) {
    bounceOffPaddle(rightContact, padRightY + padHr / 2);
  }

  // Resolve walls last so a corner hit always sends the ball back into play.
  if ((ballY == radius && ballSpeedY < 0) || (ballY == bottom && ballSpeedY > 0)) {
    ballSpeedY = -ballSpeedY;
    HitSide.trigger();
  }

  // ballSpeed() uses these directions on the next frame and after a pause.
  pauseDirectX = ballSpeedX > 0;
  pauseDirectY = ballSpeedY > 0;
}

void bounceOffPaddle(int contactX, int paddleCenterY) {
  ballX = contactX;
  ballSpeedX = -ballSpeedX;
  int speedY = GodMode ? GYdown : NYdown;
  ballSpeedY = ballY < paddleCenterY ? -speedY : speedY;
  Hit.trigger();
}
