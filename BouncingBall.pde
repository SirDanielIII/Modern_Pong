void bounceBall() {
  //Keeping Ball In Box (Top/Bottom)
  if (ballY - BALLdiam/2 <= 0) { //Top
    if (ballY - BALLdiam/2 < 0) ballY = BALLdiam; //Prevents Ball From Glitching Outside
    HitSide.trigger();
    pauseDirectY = true;
    ballSpeedY*=-1;
  }
  if (ballY + BALLdiam/2 >= height) { //Bottom
    if (ballY - BALLdiam/2 > height) ballY = 1600 - BALLdiam; //Prevents Ball From Glitching Outside
    HitSide.trigger();
    pauseDirectY = false;
    ballSpeedY*=-1;
  }
  //----------------------------------------------------------------------------------------------------------------------
  //Paddle Hitboxes/Contact
  ////Left Paddle
  if (ballX - BALLdiam/2 <= padLeftX + padW && ballY >= padLeftY && ballY <= padLeftY + padHl) { //Basic Hitbox
    if (ballX - BALLdiam/2 <= padLeftX + padHl) {
      ballX = ballX + BALLdiam/2;
    }
    if (ballY >= padLeftY && ballY < padLeftY + padHl/2) { //Moves Ball Up If it Hits Halfway
      if (GodMode == false) ballSpeedY = -NYdown;
      if (GodMode == true) ballSpeedY = -GYdown;
    }
    if (ballY >= padLeftY + padHl/2 && ballY <= padLeftY +padHl) {
      if (GodMode == false) ballSpeedY = NYdown;
      if (GodMode == true) ballSpeedY = GYdown;
    }
    ballSpeedX*=-1;
    if (pause == false) Hit.trigger(); //Prevents Repeated Sound Effects When Pausing After A Player Scores
  }
  //----------------------------------------------------------------------------------------------------------------------
  ////Right Paddle
  if (ballX + BALLdiam/2 >= padRightX && ballY >= padRightY && ballY <= padRightY + padHr) {
    if (ballX + BALLdiam/2 >= padRightX) {
      ballX = padRightX - BALLdiam/2;
    }
    if (ballY >= padRightY && ballY < padRightY + padHr/2) {
      if (GodMode == false) ballSpeedY = -NYdown;
      if (GodMode == true) ballSpeedY = -GYdown;
    }
    if (ballY >= padRightY + padHr/2 && ballY <= padRightY + padHr) {
      if (GodMode == false) ballSpeedY = NYdown;
      if (GodMode == true) ballSpeedY = GYdown;
    }
    ballSpeedX*=-1;
    if (pause == false) Hit.trigger(); //Prevents Repeated Sound Effects When Pausing After A Player Scores
  }
  //----------------------------------------------------------------------------------------------------------------------
  //For Direction Of Ball Direction For When You Pause
  if (ballSpeedX == NXforward || ballSpeedX == GXforward) pauseDirectX = true;
  if (ballSpeedX == -NXforward || ballSpeedX == -GXforward) pauseDirectX = false;
  if (ballSpeedY == NYdown || ballSpeedY == GYdown) pauseDirectY = true;
  if (ballSpeedY == -NYdown || ballSpeedY == -GYdown) pauseDirectY = false;
}
