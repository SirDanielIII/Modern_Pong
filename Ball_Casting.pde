void castNewBall() {
  noStroke();
  fill(255);
  circle(ballX, ballY, BALLdiam);
  //Ball Image (Depending On Current Song)
  if (CurrentSong == 1) fill(255);
  if (CurrentSong == 2) image(Kratos, ballX-BALLdiam/2, ballY-BALLdiam/2);
  if (CurrentSong == 3) image(BigShaq, ballX-BALLdiam/2, ballY-BALLdiam/2);
  if (CurrentSong == 4) image(CommunistBall, ballX-BALLdiam/2, ballY-BALLdiam/2);
}

void serveBall(int direction) {
  ballSpeedX = direction * (GodMode ? GXforward : NXforward);
  ballSpeedY = (random(1) < 0.5 ? -1 : 1) * (GodMode ? GYdown : NYdown);
}
