// side points towards the court (+1 for the left paddle, -1 for the right).
boolean bounceOffPaddle(int x, float top, float bottom, int side) {
  float radius = BALLdiam / 2.0;
  float left = x - padBorder, right = x + padW + padBorder;
  top -= padBorder;
  bottom += padBorder;

  // The closest point on the visible rectangle also covers rounded ball contacts
  // at the corners, without counting the empty space around the circle as a hit.
  float dx = ballX - constrain(ballX, left, right);
  float dy = ballY - constrain(ballY, top, bottom);
  if (dx*dx + dy*dy > radius*radius) return false;

  // A hit directly above or below the paddle only changes vertical direction.
  if (dx == 0 && dy != 0) {
    float contactY = dy < 0 ? top - radius : bottom + radius;
    if (contactY > radius && contactY < height - radius) {
      ballY = contactY;
      if (ballSpeedY * dy < 0) {
        ballSpeedY = -ballSpeedY;
        return true;
      }
      return false;
    }
    // If a moving paddle closes the gap to a wall, let the ball escape sideways.
  }

  // Separate along X, including overlaps caused by a teleport. A ball already
  // behind the paddle continues towards the goal.
  float clearance = sqrt(max(0, radius*radius - dy*dy));
  boolean inFront = (ballX - (left + right)/2) * side >= 0;
  if (!inFront) {
    ballX = side > 0 ? left - clearance : right + clearance;
    return false;
  }
  ballX = side > 0 ? right + clearance : left - clearance;
  if (ballSpeedX * side >= 0) return false;

  // Aim with the paddle, keeping the same total speed and a playable X speed.
  float offset = (ballY - (top + bottom)/2) / ((bottom - top)/2);
  float angle = constrain(offset, -1, 1) * radians(60);
  float speed = mag(ballSpeedX, ballSpeedY);
  ballSpeedX = side * speed * cos(angle);
  ballSpeedY = speed * sin(angle);
  return true;
}
