void StartScreen() {  
  //Greeting Message
  fill(255);
  textAlign(CENTER, CENTER);
  textFont(RetroFont);
  textSize(75);
  text("Press Any Key To Continue", 800, height/2);

  //Fade In
  StartFade-=4;
  fill(0, StartFade);
  rect(0, 0, width, height);
  if (StartFade <= 0) {
    StartFade = 0;
  }
}
