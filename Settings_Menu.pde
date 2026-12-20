void Settings() {
  clear();
  //Setup
  image(Mback, 0, 0);
  textSize(125);
  textAlign(CENTER, CENTER);
  //----------------------------------------------------------------------------------------------------------------------
  //Subtext Setup-Up
  textSize(50);
  noStroke();
  rectMode(CORNERS);
  //----------------------------------------------------------------------------------------------------------------------
  //Back Button
  noFill();
  stroke(255);
  rect(20, 20, 75, 75);
  fill(255);
  textSize(45);
  text("<-", 50, 50);
  noFill();
  if (mouseX >= 20 && mouseX <= 95 && mouseY <= 75 && mouseY >= 20) {
    stroke(100, 255, 255);
    if (mousePressed == true) {
      click.trigger();
      if (pause == false) {
        state = 2;
      } else state = 5;
    }
    text("<-", 50, 50);
    rect(20, 20, 75, 75);
    noStroke();
  }
  //----------------------------------------------------------------------------------------------------------------------
  selection(); //For Music Options
  //----------------------------------------------------------------------------------------------------------------------
  fill(255);
  textSize(60);
  text("Extra Options", 730, 247);
  textSize(55);
  text("_____________", 730, 260);
  //----------------------------------------------------------------------------------------------------------------------
  //Option For Normal Game Speed (On By Default)
  textSize(35);
  text("Normal Mode", 830, 337);
  stroke(255);
  noFill();
  rect(750, 300, 800, 350);
  if (mouseX >= 750 && mouseX <= 800 && mouseY >= 300 && mouseY <= 350) {
    stroke(0, 255, 100);
    rect(750, 300, 800, 350);
    noStroke();
    if (mousePressed == true) {
      GodMode = false;
    }
  }
  if (GodMode == false) {
    stroke(0, 255, 100);
    fill(255, 100);
    rect(750, 300, 800, 350);
  }
  fill(255);
  textSize(35);
  text("God Mode (It Just Works)", 830, 437);
  stroke(255);
  noFill();
  rect(750, 400, 800, 450);
  //----------------------------------------------------------------------------------------------------------------------
  //Option For God Mode (Increased Speed)
  if (mouseX >= 750 && mouseX <= 800 && mouseY >= 400 && mouseY <= 450) {
    stroke(255, 0, 0);
    rect(750, 400, 800, 450);
    noStroke();
    if (mousePressed == true) {
      GodMode = true;
    }
  }
  if (GodMode == true) {
    stroke(255, 0, 0);
    fill(255, 100);
    rect(750, 400, 800, 450);
  }
  //----------------------------------------------------------------------------------------------------------------------
  //Option For Enabling Powerups (On By Default)
  fill(255);
  text("Enable Power Ups", 830, 537);
  stroke(255);
  noFill();
  rect(750, 500, 800, 550);
  if (mouseX >= 750 && mouseX <= 800 && mouseY >= 500 && mouseY <= 550) {
    stroke(0, 255, 255);
    rect(750, 500, 800, 550);
    noStroke();
    if (mousePressed == true) {
      PowerUpsEnable = true;
    }
  }
  if (PowerUpsEnable == true) {
    stroke(0, 255, 255);
    fill(255, 50, 180, 180);
    rect(750, 500, 800, 550);
  }
  //Option For Disabling Powerups
  fill(255);
  text("Disable Power Ups", 830, 637);
  stroke(255);
  noFill();
  rect(750, 600, 800, 650);
  if (mouseX >= 750 && mouseX <= 800 && mouseY >= 600 && mouseY <= 650) {
    stroke(0, 255, 255);
    rect(750, 600, 800, 650);
    noStroke();
    if (mousePressed == true) {
      PowerUpsEnable = false;
    }
  }
  if (PowerUpsEnable == false) {
    stroke(0, 255, 255);
    fill(255, 50, 180, 180);
    rect(750, 600, 800, 650);
  }
  //----------------------------------------------------------------------------------------------------------------------
  //Credits
  textAlign(RIGHT);
  textSize(20);
  fill(255, 50);
  text("ICS2O1-01", 1580, 820);
  text("Programmed By Daniel Zhuo", 1580, 850);
  text("MODERN PONG v1.01 FULL RELEASE", 1580, 880);
}
