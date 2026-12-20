void player2() {
  rectMode(CORNER);
  //Key Controls For P2
  if ( keys[2] && padRightY > 0) {
    padRightY=padRightY-padSpeedr; //P2 Move Up
  }
  if ( keys[3] && padRightY + padHr < 900) {
    padRightY=padRightY+padSpeedr; //P2 Move Down
  }
}
