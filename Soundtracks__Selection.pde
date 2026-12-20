void selection() {
  textAlign(LEFT, LEFT);
  ////Button UI
  fill(255);
  stroke(255);
  strokeWeight(5);
  textSize(60);
  text("Music", 180, 247);
  textSize(55);
  text("_____", 180, 260);

  textSize(35);
  text("Modern Pong", 280, 337);
  text("Epic Soundtrack", 280, 437);
  text("Meme Soundtrack", 280, 537);
  text("Communism Mode", 280, 637);
  //----------------------------------------------------------------------------------------------------------------------
  noFill();
  rect(200, 300, 250, 350);
  rect(200, 400, 250, 450);
  rect(200, 500, 250, 550);
  rect(200, 600, 250, 650);

  ////////Modern Pong
  if (mouseX >= 200 && mouseX <= 250 && mouseY >= 300 && mouseY <= 350) {
    stroke(100, 255, 255);
    rect(200, 300, 250, 350);
    noStroke();
    if (mousePressed == true) {
      CurrentSong = 1;
    }
  }
  ////////Epic Music
  if (mouseX >= 200 && mouseX <= 250 && mouseY >= 400 && mouseY <= 450) {
    stroke(100, 255, 255);
    rect(200, 400, 250, 450);
    noStroke();
    if (mousePressed == true) {
      CurrentSong = 2;
    }
  }
  ////////Meme Music
  if (mouseX >= 200 && mouseX <= 250 && mouseY >= 500 && mouseY <= 550) {
    stroke(100, 255, 255);
    rect(200, 500, 250, 550);
    noStroke();
    if (mousePressed == true) {
      CurrentSong = 3;
    }
  }
  ////////Communism
  if (mouseX >= 200 && mouseX <= 250 && mouseY >= 600 && mouseY <= 650) {
    stroke(255, 225, 0);
    rect(200, 600, 250, 650);
    noStroke();
    if (mousePressed == true) {
      CurrentSong = 4;
    }
  }
  //----------------------------------------------------------------------------------------------------------------------
  if (CurrentSong == 1) {
    fill(255, 100);
    stroke(100, 255, 255);
    rect(200, 300, 250, 350);
  }
  if (CurrentSong == 2) {
    fill(255, 100);
    stroke(100, 255, 255);
    rect(200, 400, 250, 450);
  }
  if (CurrentSong == 3) {
    fill(255, 100);
    stroke(100, 255, 255);
    rect(200, 500, 250, 550);
  }
  if (CurrentSong == 4) {
    fill(255, 0, 0, 150);
    stroke(255, 225, 0);
    rect(200, 600, 250, 650);
  }
}
