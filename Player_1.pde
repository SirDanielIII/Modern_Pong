void player1 () { 
  rectMode(CORNER);
  //Key Controls For P1
  if ( keys[0] && padLeftY > 0) {
    padLeftY=padLeftY-padSpeedl; //P1 Move Up
  }
  if ( keys[1] && padLeftY + padHl < 900) {
    padLeftY=padLeftY+padSpeedl; //P1 Move Down
  }
}
