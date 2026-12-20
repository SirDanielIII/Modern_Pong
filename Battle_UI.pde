void battleUI() { //Player Control Panel UI
  image(BattleUI, 0, 0);
  rectMode(CORNERS);
  noStroke();
  //----------------------------------------------------------------------------------------------------------------------
  if (PowerUpsEnable == true) { //Enable Powerups
    //Left Power Bar
    fill(255, 0, 0); //Fills Red Initially
    if (PowerBarL <= 600 && PowerBarL > 450) fill(255, 255, 0); //Fill Yellow When Past This Mark
    if (PowerBarL == 450) {
      fill(0, 255, 0); //Fills Green To Indicate Full Power Bar
      Lpowerup = true; //Enables Powerup To be Used
    }
    rect(60, 895, 100, PowerBarL);
    stroke(255, 255, 0);
    line(50, 600, 110, 600); //Yellow Power Marker
    stroke(0, 255, 0);
    line(50, 450, 110, 450); //Green Power Marker
    noStroke();
    //----------------------------------------------------------------------------------------------------------------------
    //Right Power Bar
    fill(255, 0, 0); //Fills Red Initially
    if (PowerBarR <= 600 && PowerBarR > 450) fill(255, 255, 0); //Fill Yellow When Past This Mark
    if (PowerBarR == 450) {
      fill(0, 255, 0); //Fills Green To Indicate Full Power Bar
      Rpowerup = true; //Enables Powerup To be Used
    }
    rect(1500, 895, 1540, PowerBarR);
    stroke(255, 255, 0);
    line(1490, 600, 1550, 600); //Yellow Power Marker
    stroke(0, 255, 0);
    line(1490, 450, 1550, 450); //Green Power Marker
    noStroke();
    //----------------------------------------------------------------------------------------------------------------------
    //Power Up Indicators
    ////Left Side
    textAlign(LEFT);
    textSize(20);
    noFill();
    strokeWeight(2);
    stroke(255);
    fill(255, 0, 0, 100);
    if (PowerBarL == 450) fill(0, 255, 0, 100); //Turns On Light For Attack
    rect(20, 180, 140, 250);
    if (PowerBarL <= 600) fill(0, 255, 0, 100); //Turns On Light For Defend
    rect(20, 310, 140, 380);
    fill(255);
    text("ATTACK", 35, 225);
    text("DEFEND", 35, 355);

    ////Right Side
    noFill();
    fill(255, 0, 0, 100);
    if (PowerBarR == 450) fill(0, 255, 0, 100); //Turns On Light For Attack
    rect(1460, 180, 1580, 250);
    if (PowerBarR <= 600) fill(0, 255, 0, 100); //Turns On Light For Defend
    rect(1460, 310, 1580, 380);
    fill(255);
    text("ATTACK", 1475, 225);
    text("DEFEND", 1475, 355);
  }
}
