void CheatsPowerUps() {
  ////Cheat - COMMUNISM - Makes Both Team's Points The Same (Can Be Used To Your Advantage)
  if (cheat == true) {
    if (P1score != P2score) { //You Can't Use This Cheat If Both Teams Have The Same Score
      if (keys[5]) {
        Communism.trigger();
        delay(2000); //Pauses Whole Game For 2 Seconds

        if (P1score < P2score) {
          P1score = P2score;
        }
        if (P2score < P1score) {
          P2score = P1score;
        }
        cheat = false; //Can't Use Cheat Again If Used
      }
    }
  }
  //----------------------------------------------------------------------------------------------------------------------
  if (PowerUpsEnable == true) { //Enables Powerups (On By Default)
    //Attacking Powerup
    ////Left Side (d/D)
    if (Lpowerup == true) {
      if (keys[6]) {
        ballY = int(random(20, 880)); //Teleports Ball At A Random Y Coordinate
        Lattackdone = false;
        EnderPearl.trigger();
        if (Lattackdone == false) {
          PowerBarL = 894; //Reset Power Bar
          Lpowerup = false; //Powerup Disabled
          Lattackdone = true; //Attack Is Finished
        }
      }
    }
    ////Right Side (Left Arrow)
    if (Rpowerup == true) {
      if (keys[7]) {
        ballY = int(random(20, 880)); //Teleports Ball At A Random Y Coordinate
        Rattackdone = false;
        EnderPearl.trigger();
        if (Rattackdone == false) {
          PowerBarR = 894; //Reset Power Bar
          Rpowerup = false; //Powerup Disabled
          Rattackdone = true; //Attack Is Finished
        }
      }
    }
    //----------------------------------------------------------------------------------------------------------------------
    //Defence Powerup
    ////Left Side (a/A)
    if (PowerBarL < 600) {
      if (keys[8]) {
        Ldefencedone = false;
        if (Ldefencedone == false) {
          if (GodMode == false) {
            PowerBarL+=4; //Bad Efficiency For Normal Mode
            padHl = 150; //Extended Bottom Paddle Height
            padSpeedl = 20; //Increased Paddle Speed
          }
          if (GodMode == true) {
            PowerBarL+=2; //Good Efficiency For God Mode
            padHl = 180;
            padSpeedl = 40;
          }
        }
        Ldefencedone = true; //Defence Is Finished
      }
    }
    ////Right Side (Right Arrow)
    if (PowerBarR < 600) {
      if (keys[9]) {
        Rdefencedone = false;
        if (Rdefencedone == false) {
          if (GodMode == false) {
            PowerBarR+=4; //Bad Efficiency For Normal Mode
            padHr = 150; //Extended Bottom Paddle Height
            padSpeedr = 20; //Increased Paddle Speed
          }
          if (GodMode == true) {
            PowerBarR+=2; //Good Efficiency For God Mode
            padHr = 180; //Extended Bottom Paddle Height
            padSpeedr = 40; //Increased Paddle Speed
          }
        }
        Rdefencedone = true; //Defence Is Finished
      }
    }
  }
}
