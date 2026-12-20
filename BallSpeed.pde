void ballSpeed() {
  //Sets Speeds Accordingly (Normal/God Mode)
  if (pause == false) { //Do This If Game Isn't Paused
    if (GodMode == true) {
      if (pauseDirectX == false) ballSpeedX = -GXforward; 
      if (pauseDirectX == true) ballSpeedX = GXforward; 
      if (pauseDirectY == false) ballSpeedY = -GYdown;
      if (pauseDirectY == true) ballSpeedY = GYdown;

      if (Ldefencedone == true && Rdefencedone == true) { //Return To God Speed Once Speed Boost From Powerup Is Done
        padSpeedl = 30;
        padSpeedr = 30;
        padHl = 90;
        padHr = 90;
      }
    }
    if (GodMode == false) {
      if (pauseDirectX == false) ballSpeedX = -NXforward;
      if (pauseDirectX == true) ballSpeedX = NXforward; 
      if (pauseDirectY == false) ballSpeedY = -NYdown;
      if (pauseDirectY == true) ballSpeedY = NYdown;

      if (Ldefencedone == true && Rdefencedone == true) { //Return To Normal Speed Once Speed Boost From Powerup Is Done
        padSpeedl = 10;
        padSpeedr = 10;
        padHl = 100;
        padHr = 100;
      }
    }
  }
  //----------------------------------------------------------------------------------------------------------------------
  if (pause == true) { //Stops Ball Movement If Game Is Paused
    ballSpeedX = 0;
    ballSpeedY = 0;
  }
  if (gStart == true) { //Random Ball Direction At Start
    if (SX == 1) ballSpeedX = -ballSpeedX; //Left
    if (SX == 2) ballSpeedX = +ballSpeedX; //Right
    if (SY == 1) ballSpeedY = -ballSpeedY; //Up
    if (SY == 2) ballSpeedY = +ballSpeedY; //Down
    gStart = false;
    //Resets xJustWon Variable
    LeftJustWon = false;
    RightJustWon = false;
  }
  //To Ensure The Ball Moves
  ballX = ballX + ballSpeedX;
  ballY = ballY + ballSpeedY;
}
