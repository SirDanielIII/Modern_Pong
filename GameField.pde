void drawCourt(boolean resuming) {
  textAlign(CENTER, CENTER);
  redrawGameField();
  battleUI();
  // Keep the outgoing ball visible as it crosses the power bars.
  if (ballOnScreen()) castNewBall();
  textAlign(CENTER, CENTER);
  if (resuming) {
    fill(255);
    textSize(100);
    text("Get Ready", 800, 150);
  } else if (time > 0) {
    fill(255);
    textSize(150);
    text(time, 800, 200);
  }
  drawScore();
}

void redrawGameField() {
  clear();
  //Background Image
  if (CurrentSong != 4 && GodMode == false) image(Bback, 0, 0);
  if (GodMode == true && CurrentSong != 4) image(MasterRace, 0, 0);
  if (CurrentSong == 4) image(SovietUnion, 0, 0);

  //Paddles
  colorMode(RGB);
  stroke(255);
  strokeWeight(2 * padBorder);
  rectMode(CORNER);
  ////Player 1 (Left)
  fill(255, 50, 50);
  rect(padLeftX, padLeftY, padW, padHl);

  ////Player 2 (Right)
  fill(50, 50, 255);
  rect(padRightX, padRightY, padW, padHr);

  //Some Instructions
  textSize(20);
  fill(255, 50);
  text("Press 'Space Bar' To Pause The Game", 800, 880);

  if (GodMode == true && PowerUpsEnable == true) {
    text("Power Bar Consumption Decreased When Using Defending Powerup!", 800, 30);
  }
}
