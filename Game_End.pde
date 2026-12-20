void gameEnd(boolean clicked) {
  textFont(RetroFont);
  clear();
  image(GameOver, 0, 0); //Background Image
  textAlign(CENTER, CENTER);
  fill(255);
  textSize(150);
  text("GAME OVER", 800, 225);

  //Final Score
  textSize(125);
  fill(255, 50, 50);
  text(P1score, 700, 400);
  fill(255);
  text("-", 800, 400);
  fill(50, 50, 255);
  text(P2score, 900, 400);

  //Who Wins
  fill(255);
  textSize(100);
  if (P1win == true) text("Player 1 Wins!", 800, 550);
  if (P2win == true) text("Player 2 Wins!", 800, 550);

  //To Main Menu
  rectMode(CORNERS);
  stroke(255);
  strokeWeight(5);
  noFill();
  int left = 550, right = 1050, top = 675, bottom = 775;
  rect(left, top, right, bottom);
  if (mouseX >= left && mouseX <= right && mouseY >= top && mouseY <= bottom) {
    fill(150, 100);
    rect(left, top, right, bottom);
    if (clicked) {
      click.trigger();
      state = 2;   
      clear();
    }
  }
  fill(255);
  textSize(50);
  text("To Main Menu", 800, 725);
}
