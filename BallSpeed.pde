void resetPaddleStats() {
  padSpeedl = padSpeedr = GodMode ? 30 : 10;
  padHl = padHr = GodMode ? 90 : 100;
}

void updateRally() {
  int oldLeft = padLeftY, oldRight = padRightY;
  int oldLeftEnd = padLeftY + padHl, oldRightEnd = padRightY + padHr;

  // Apply defence before movement so the visible paddles match their hitboxes.
  resetPaddleStats();
  CheatsPowerUps();
  player1();
  player2();
  if (PowerUpsEnable) {
    PowerBarL = max(FULL_POWER, PowerBarL - 0.25);
    PowerBarR = max(FULL_POWER, PowerBarR - 0.25);
  }

  // Preserve the aim of the last shot even when changing modes while paused.
  float speed = GodMode ? mag(GXforward, GYdown) : mag(NXforward, NYdown);
  float scale = speed / mag(ballSpeedX, ballSpeedY);
  ballSpeedX *= scale;
  ballSpeedY *= scale;

  // Move the ball and both paddle ends together. Limit relative travel to
  // one pixel per step, including frames when defence changes paddle height.
  int travel = max(abs(padLeftY - oldLeft), abs(padRightY - oldRight));
  travel = max(travel, abs(padLeftY + padHl - oldLeftEnd), abs(padRightY + padHr - oldRightEnd));
  int steps = ceil(speed) + travel;
  boolean paddleHit = false, wallHit = false;
  float radius = BALLdiam / 2.0;
  for (int i = 1; i <= steps; i++) {
    float t = (float)i / steps;
    ballX += ballSpeedX / steps;
    ballY = constrain(ballY + ballSpeedY / steps, radius, height - radius);
    paddleHit |= bounceOffPaddle(padLeftX, lerp(oldLeft, padLeftY, t),
      lerp(oldLeftEnd, padLeftY + padHl, t), 1);
    paddleHit |= bounceOffPaddle(padRightX, lerp(oldRight, padRightY, t),
      lerp(oldRightEnd, padRightY + padHr, t), -1);
    // Resolve walls last so a paddle cannot aim a corner shot out of bounds.
    if ((ballY == radius && ballSpeedY < 0) || (ballY == height - radius && ballSpeedY > 0)) {
      ballSpeedY = -ballSpeedY;
      wallHit = true;
    }
  }
  if (paddleHit) Hit.trigger();
  if (wallHit) HitSide.trigger();
}
