//////////////////////////////////////////////////////////////////////////
////Programmer: Daniel Zhuo (A.K.A. Sir Daniel III)                    ////
/////Game Title: Modern Pong                                            ////
//////Description: Just your ordinary game of Pong, but modernized with  ////
///////many great features found in modern games such as a pause menu,    ////
////////four different soundtrack options, powerups, and a Communist Mode! ////
/////////Due Date: Friday, November 21 @11:59pm                             ////
/////////////////////////////////////////////////////////////////////////////////

//Audio Setup
import ddf.minim.*;
import ddf.minim.analysis.*;
import ddf.minim.effects.*;
import ddf.minim.signals.*;
import ddf.minim.spi.*;
import ddf.minim.ugens.*;
Minim minim;

//Main Menu Songs
AudioPlayer UTshop;
AudioPlayer GodOfWar1;
AudioPlayer RickRoll;
AudioPlayer USSR;

//Battle Music
AudioPlayer Megalovania;
AudioPlayer GodOfWar2;
AudioPlayer MansNotHot;

//Sound Effects
AudioSample click;
AudioSample ScoreSound;
AudioSample Startup;
AudioSample HitSide;
AudioSample Hit;
AudioSample Communism;
AudioSample Boom;
AudioSample EnderPearl;

///Soundtrack Choices
int CurrentSong = 1;

//Images
PImage MMback; //Main Menu
PImage Mback; //Menu Background (Settings)
PImage Cback; //Controls Background
PImage Bback; //Battle Background
PImage BattleUI; //UI Template During Battle
PImage SovietUnion; //Communism Mode
PImage MasterRace; //God Mode Battle Background
PImage GameOver; //Display Game Over Background Image
////Ball Images Depending On Soundtrack
PImage BigShaq; // Meme Soundtrack
PImage CommunistBall; //Communism Mode
PImage Kratos;
//Buttons Setup
boolean[] keys;

//Custom Font
PFont RetroFont;

//Screen Changes
int state = 1;

//Fade In
int StartFade = 255; //Start Menu Fade In

//Timer To Begin Game
int timer;
int duration = 3; //3 Second Timer
int time = 3;

////Pausing
boolean pause = false;
boolean pauseDirectX; //This Boolean Is Used To Dictate Direction Of The Ball,
boolean pauseDirectY; //And To Remember The Direction The Ball Was Heading Before I Pause The Game
boolean Ppause = false; //Starting Timer After I Return To The Game From Pause
int Pp = 0; //This Is The Timer Used For Returning Into The Game After Pause

//Scoring
int P1score = 0;
int P2score = 0;

////Score Messages
int P1message = 0; //For Picking Score Messages - Player 1
int P2message = 0; //For Picking Score Messages - Player 2
boolean P1text = false; //Does The Player 1 Message Show Up?
boolean P2text = false; //Does The Player 2 Message Show Up?
////2 Second Loop Timer --> +1 x 60 = 1 Second
int P1i = 0;
int P2i = 0;
//////To Put The Ball In The Right Place After A Point
boolean LeftJustWon = false;
boolean RightJustWon = false;

////Deciding Which Player Wins
boolean P1win = false;
boolean P2win = false;

//Paddles Coordinates/Setup
int padLeftX = 180;
int padLeftY = 450;
int padRightX = 1400;
int padRightY = 450;
int padW = 20;
int padHl = 100;
int padHr = 100;
int padSpeedl = 10;
int padSpeedr = 10;

//Ball Setup
int ballX = 800;
int ballY = 450;
int BALLdiam = 40;
//////Normal Ball Speed
int NXforward = 14;
int NYdown = 7; 
////God Mode Ball Speed
int GXforward = 26;
int GYdown = 13;
//////Ball Speed Control (To Make Sure It's Always Moving)
int ballSpeedX;
int ballSpeedY;
//////Game Start Ball Speed
boolean gStart = true; //Dictates Whether or Not Ball Casting Is Random
int SX = int(random(1, 2)); //Positive/Negative X Speed
int SY = int(random(1, 2)); //Positive/Negative Y Speed

//Cheats/Power Ups/God Mode
boolean cheat = true; //Allows A Cheat To Be Used Once In A Game
boolean GodMode = false; //God Mode Is Off By Default
////Power Up Bars
float PowerBarL = 650; //This Is Used To Grow The Power Bar
float PowerBarR = 650;
////Powerups
boolean Lpowerup = false; //Used To Activate Left Powerup
boolean Rpowerup = false; //Used To Activate Right Powerup
boolean Lattackdone = true; //Used To Deactivate Left Attack Powerup
boolean Rattackdone = true; //Used To Deactivate Right Attack Powerup
boolean Ldefencedone = true; //Used To Deactivate Left Defence Powerup
boolean Rdefencedone = true; //Used To Deactivate Right Attack Powerup
////Deactivating Powerups
boolean PowerUpsEnable = true;

//---------------------------------------------------------------------------------------------------------------------
void setup() {
  size(1600, 900); //900p Resolution
  background(0);
  frameRate(60);

  //Loading Custom Font
  RetroFont = loadFont("Arcadepix-48.vlw");

  //Audio
  minim = new Minim(this);
  ////Loading Songs
  UTshop = minim.loadFile("Undertale OST - Shop.wav");  
  GodOfWar1 = minim.loadFile("Epic1.mp3");
  USSR = minim.loadFile("National Anthem of USSR (Soviet Union).wav");
  RickRoll = minim.loadFile("Rick Roll.mp3");
  Megalovania = minim.loadFile("Megalovania.mp3");
  GodOfWar2 = minim.loadFile("Epic2.mp3");
  MansNotHot = minim.loadFile("Big Shaq  - Man's Not Hot.mp3");
  ////Loading Sound Effects
  Startup = minim.loadSample("Windows XP - Startup.wav", 512);
  Startup.trigger(); //Triggers Windows Startup Sound When Game Starts (Only Runs Once; It's In Setup)
  click = minim.loadSample("ding.mp3", 512); //Menu Click Sounds
  HitSide = minim.loadSample("Pong Hit Side.mp3", 512); //Hit Sound Effects
  Hit = minim.loadSample("Pong Hit.mp3", 512); //Hit Sound Effects
  ScoreSound = minim.loadSample("Stick Fight Death Sound.wav", 512); //Score Sound Effect
  Boom = minim.loadSample("Big Shaq - Boom.wav", 512); //Score Sound Effect --> Current Song 3
  Communism = minim.loadSample("Communism Cheat.mp3", 512); //Cheat Sound
  EnderPearl = minim.loadSample("Ender Pearl.mp3", 512);

  //Images
  MMback = loadImage("Pong Title Page.png");
  Mback = loadImage("Pong Menu Background.png");
  Cback = loadImage("Controls Menu.png");
  Bback = loadImage("Battle Background.png");
  BattleUI = loadImage("BattleUI.png"); //UI Template That Lies On Top Of The Battle Background
  MasterRace = loadImage("PC Master Race.png");
  GameOver = loadImage("GameOver.png");
  SovietUnion = loadImage("Soviet Union.png"); //For Communism Mode
  ////Ball Images
  Kratos = loadImage("Kratos.png"); //Current Song 2
  Kratos.resize(BALLdiam, BALLdiam);
  BigShaq = loadImage("Big Shaq Ball.png"); //Current Song 3
  BigShaq.resize(BALLdiam, BALLdiam);
  CommunistBall = loadImage("Communism Ball.png"); //Current Song 4
  CommunistBall.resize(BALLdiam, BALLdiam);

  //Array Button Setup
  keys=new boolean[10];
  keys[0]=false; //Left Up
  keys[1]=false; //Left Down
  keys[2]=false; //Right Up
  keys[3]=false; //Right Down
  keys[4]=false; //Pausing The Game
  keys[5]=false; // Communism Cheat
  keys[6]=false; //Attack Powerup Left
  keys[7]=false; //Attack Powerup Right
  keys[8]=false; //Defence Powerup Left
  keys[9]=false; //Defence Powerup Right
}
//----------------------------------------------------------------------------------------------------------------------
void draw() {
  //Paddle Movement
  player1();
  player2();

  //Screen States
  ////Start Screen
  if (state == 1) {
    StartScreen ();
    if (keyPressed == true) {
      clear();
      state = 2;
    }
  }
  ////Main Menu
  if (state == 2) { 
    timer = millis(); //Activate Timer For When You Start The Game
    MainMenu();
    soundtrack();
  }
  ////How To Play
  if (state == 3) {
    clear();
    HowToPlay();
    soundtrack();
  }
  ////Settings
  if (state == 4) { 
    clear();
    Settings();
    soundtrack();
  }
  //---------------------------------------------------------------------------------------------------------------------
  ////Playing The Game
  if (state == 5) {
    if (P1text == false && P2text == false) { //If There's No Score Message Do This
      redrawGameField(); //Drawing The Field
      castNewBall(); //Cast The Ball
      battleUI(); //Battle UI Template Overlay

      //Timer To Start Game
      if (time > 0) { //Doesn't Let Anything Run When Timer Is Still Counting Down
        time = duration - (millis() - timer)/1000; //3 Second Timer
        fill(255);
        textSize(150);
        textAlign(CENTER, CENTER);
        text(time, 800, 200); //Shows Countdown On Screen
        //To Make Sure You Can't Move
        padSpeedl = 0;
        padSpeedr = 0;
      }
      if (time <= 0) { //Do This After 3 Second Timer
        ballSpeed();
        //Cheat Section
        if (pause == false) {
          CheatsPowerUps();
          ////Power Bar Gradually Increases
          if (PowerUpsEnable == true) { //Disables Powerup Bar Charging When Powerups Are Disabled
            if (PowerBarL != 450) PowerBarL-=0.25;
            if (PowerBarR != 450) PowerBarR-=0.25;
          }
        }
        bounceBall();
      }
      soundtrack();
    }

    //Scoring + Messages
    Scoring();
    ////Timer After Scoring
    if (P1text == true) {
      if (P1i < 90) P1i++;
      if (P1i == 90) {
        P1text = false; 
        P1i = 0;
      }
    }
    if (P2text == true) {
      if (P2i < 90) P2i++;    
      if (P2i == 90) {
        P2text = false; 
        P2i = 0;
      }
    } 
    //For Returning Back Into The Game
    if (Ppause == true) {
      delay(1000); //The Delay (1 Second)
      Ppause = false; //Resets It
    }
    if (keys[4]) pause = true; //Brings Up Pause Menu
    if (pause == true) {
      pause();
    }
  }
  //---------------------------------------------------------------------------------------------------------------------
  if (state == 6) { //End Screen
    clear();
    soundtrack();
    gameEnd();
  }
}
//---------------------------------------------------------------------------------------------------------------------
void keyPressed() { //This Array Allows Mutiple Keys To Be Registered Into Processing At Once
  ////Movement
  if (key == 'w' || key == 'W')  keys[0] = true;
  if (key == 's' || key == 'S')  keys[1] = true;
  if (keyCode == UP)  keys[2] = true;
  if (keyCode == DOWN)  keys[3] = true;
  ////Pausing
  if (key == ' ') keys[4] = true;
  ////Communist Cheat
  if (keyCode == 'c' || keyCode == 'C' || keyCode == '/') keys[5] = true;
  ////Powerups
  if (keyCode == 'd' || keyCode == 'D') keys[6]=true; //Attack Powerup Left
  if (keyCode == LEFT) keys[7]=true; //Attack Powerup Right
  if (keyCode == 'a' || keyCode == 'A') keys[8] = true; //Defence Powerup Left
  if (keyCode == RIGHT) keys[9] = true; //Defence Powerup Right
}
void keyReleased() { //This Statement Resets The Execution Of The Above Commands, Allowing Mutiple Presses Of A Single Button Possible.
  if (key =='w' || key == 'W') keys[0]=false;
  if (key =='s' || key == 'S') keys[1]=false;
  if (keyCode == UP) keys[2]=false;
  if (keyCode == DOWN) keys[3]=false;
  if (key == ' ') keys[4] = false;
  if (keyCode == 'c' || keyCode == 'C' || keyCode == '/') keys[5] = false;
  if (keyCode == 'd' || keyCode == 'D') keys[6]=false;
  if (keyCode == LEFT) keys[7]=false;
  if (keyCode == 'a' || keyCode == 'A') keys[8] = false;
  if (keyCode == RIGHT) keys[9] = false;
} 
