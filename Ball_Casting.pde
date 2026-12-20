void castNewBall() {
  noStroke();
  fill(255);
  circle(ballX, ballY, BALLdiam);
  //Ball Image (Depending On Current Song)
  if (CurrentSong == 1) fill(255);
  if (CurrentSong == 2) image(Kratos, ballX-BALLdiam/2, ballY-BALLdiam/2);
  if (CurrentSong == 3) image(BigShaq, ballX-BALLdiam/2, ballY-BALLdiam/2);
  if (CurrentSong == 4) image(CommunistBall, ballX-BALLdiam/2, ballY-BALLdiam/2);
  //----------------------------------------------------------------------------------------------------------------------
  //Sets Random Cast (Up/Down) After Scoring
  if (LeftJustWon == true) {
    SX = 2; //Ball Moves Right
    SY = int(random(1, 2)); //Random Y Direction
  }
  if (RightJustWon == true) {
    SX = 1; //Ball Moves Left
    SY = int(random(1, 2)); //Random Y Direction
  }
}
