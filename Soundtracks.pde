void soundtrack() { //Controls The Background Music
  rectMode(CORNERS);
  textAlign(LEFT, LEFT);
  //----------------------------------------------------------------------------------------------------------------------
  ////Actually Playing The Music
  if (pause == false) {
    if (state == 2 || state == 3 || state == 4) { //Plays Main Menu Music Only
      if (CurrentSong == 1) { //Modern Pong
        GodOfWar1.pause();
        RickRoll.pause();
        USSR.pause();
        Megalovania.pause();
        GodOfWar2.pause();
        if (!UTshop.isPlaying()) {
          UTshop.rewind();
          UTshop.play();
        }
      }
      if (CurrentSong == 2) { //Epic Soundtrack
        UTshop.pause();
        RickRoll.pause();
        USSR.pause();
        Megalovania.pause();
        GodOfWar2.pause();
        if (!GodOfWar1.isPlaying()) {
          GodOfWar1.rewind();
          GodOfWar1.play();
        }
      }
      if (CurrentSong == 3) { //Meme Soundtrack
        UTshop.pause();
        GodOfWar1.pause();
        USSR.pause();
        Megalovania.pause();
        GodOfWar2.pause();
        MansNotHot.pause();
        if (!RickRoll.isPlaying()) {
          RickRoll.rewind();
          RickRoll.play();
        }
      }
      if (CurrentSong == 4) { //Communism Mode
        UTshop.pause();
        GodOfWar1.pause();
        RickRoll.pause();
        Megalovania.pause();
        GodOfWar2.pause();
        if (!USSR.isPlaying()) {
          USSR.rewind();
          USSR.play();
        }
      }
    }
  }
  //----------------------------------------------------------------------------------------------------------------------
  if (state == 5 || pause == true && state == 4) {
    if (CurrentSong == 1) { //Modern Pong
      UTshop.pause();
      GodOfWar1.pause();
      RickRoll.pause();
      USSR.pause();
      GodOfWar2.pause();
      MansNotHot.pause();
      if (!Megalovania.isPlaying()) {
        Megalovania.rewind();
        Megalovania.play();
      }
    } 
    if (CurrentSong == 2) { //Epic Soundtrack
      UTshop.pause();
      GodOfWar1.pause();
      RickRoll.pause();
      USSR.pause();
      Megalovania.pause();
      MansNotHot.pause();
      if (!GodOfWar2.isPlaying()) {
        GodOfWar2.rewind();
        GodOfWar2.play();
      }
    }
    if (CurrentSong == 3) { //Meme Soundtrack
      UTshop.pause();
      GodOfWar1.pause();
      USSR.pause();
      Megalovania.pause();
      GodOfWar2.pause();
      RickRoll.pause();
      if (!MansNotHot.isPlaying()) {
        MansNotHot.rewind();
        MansNotHot.play();
      }
    }
    if (CurrentSong == 4) { //Communism Mode
      UTshop.pause();
      GodOfWar1.pause();
      RickRoll.pause();
      Megalovania.pause();
      GodOfWar2.pause();
      MansNotHot.pause();
      if (!USSR.isPlaying()) {
        USSR.rewind();
        USSR.play();
      }
    }
  }
  //----------------------------------------------------------------------------------------------------------------------
  if (state == 6) {
    Megalovania.pause();
    GodOfWar2.pause();
    RickRoll.pause();
    USSR.pause();
    MansNotHot.pause();
  }
}
