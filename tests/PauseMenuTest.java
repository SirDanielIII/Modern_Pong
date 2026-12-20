import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.File;
import java.io.FileInputStream;
import javax.imageio.ImageIO;
import processing.awt.PGraphicsJava2D;
import processing.core.PFont;
import processing.core.PImage;

// Exercise the real pause menu and HUD without a window or audio device.
public class PauseMenuTest extends Modern_Pong {
  public void soundtrack() {}
  public void delay(int ms) {}

  void frame(int x, int y, boolean pressed) {
    mouseX = x;
    mouseY = y;
    mousePressed = pressed;
    g.beginDraw();
    draw();
    g.endDraw();
  }

  void checkResume(boolean disable) {
    keys[4] = true;
    frame(0, 0, false);
    keys[4] = false;
    float x = ballX, y = ballY, vx = ballSpeedX, vy = ballSpeedY;
    frame(785, 610, true); // Settings
    frame(785, 610, true); // Same press over Disable Power Ups
    frame(785, 610, false);
    if (state != 4 || !PowerUpsEnable) throw new AssertionError("Settings click leaked");
    if (disable) {
      frame(785, 610, true);
      frame(785, 610, false);
    }
    frame(50, 50, true); // Back
    frame(50, 50, false);
    frame(800, 400, true); // Return To Game
    if (pause || state != 5 || ballX != x || ballY != y || ballSpeedX != vx || ballSpeedY != vy)
      throw new AssertionError("Rally changed during pause");
    frame(800, 400, false);
    if (PowerUpsEnable == disable) throw new AssertionError("Wrong power-up setting");
    for (int barX : new int[]{80, 1520}) {
      boolean redBar = g.get(barX, 800) == 0xffff0000;
      if (redBar == disable) throw new AssertionError("Incorrect power bar at " + barX);
    }
  }

  void checkAttackIndicators() {
    PowerBarL = PowerBarR = FULL_POWER;
    frame(0, 0, false);
    int leftReady = g.get(40, 195), rightReady = g.get(1480, 195);
    keys[8] = keys[9] = true;
    frame(0, 0, false);
    keys[8] = keys[9] = false;
    if (g.get(40, 195) == leftReady || g.get(1480, 195) == rightReady)
      throw new AssertionError("Attack light stayed on after defence");
    keys[6] = keys[7] = true;
    frame(0, 0, false);
    keys[6] = keys[7] = false;
    if (((CollisionTest.Sound)EnderPearl).count != 0)
      throw new AssertionError("Attack fired with the lights off");
  }

  void checkPointPause() {
    ballX = 1479;
    ballY = 700;
    ballSpeedX = 14;
    ballSpeedY = 0;
    frame(0, 0, false);
    int remaining = scoreFramesLeft, message = P1message;
    if (remaining != 89 || P1score != 1) throw new AssertionError("Expected a point");
    int serveX = padRightX - padBorder - BALLdiam/2, serveY = padRightY + padHr/2;
    float goalX = ballX, goalY = ballY;
    int behindPanel = g.get(Math.round(goalX), Math.round(goalY));
    if (behindPanel == 0xffffffff || behindPanel == g.get(Math.round(goalX), 750))
      throw new AssertionError("Outgoing ball should show through the translucent panel");
    int background = g.get(serveX, serveY);
    if (background == 0xffffffff) throw new AssertionError("Next serve visible during score message");
    keys[4] = true;
    frame(0, 0, false);
    keys[4] = false;
    int paddle = g.get(190, 480);
    for (int i = 0; i < 10; i++) frame(0, 0, false);
    if (!pause || g.get(190, 480) != paddle || (paddle & 0xffffff) == 0)
      throw new AssertionError("Court faded during the score pause");
    frame(800, 500, true); // Controls
    frame(800, 500, false);
    frame(50, 50, true); // Back
    frame(50, 50, false);
    if (g.get(190, 480) != paddle || scoreFramesLeft != remaining || P1message != message)
      throw new AssertionError("Court or point changed while paused");
    frame(800, 400, true);
    if (ballX != goalX || ballY != goalY) throw new AssertionError("Scored ball moved while paused");
    if (g.get(serveX, serveY) != background) throw new AssertionError("Serve flashed on resume");
    frame(800, 400, false);
    if (ballX <= goalX) throw new AssertionError("Scored ball did not continue on resume");
    if (g.get(Math.round(ballX), Math.round(ballY)) != 0xffffff00)
      throw new AssertionError("Outgoing ball covered the yellow power bar");
    if (pause || scoreFramesLeft != remaining - 1 || P1score != 1 ||
        ((CollisionTest.Sound)ScoreSound).count != 1)
      throw new AssertionError("Point repeated or timer failed to resume");
  }

  void checkGameOver() {
    for (int x : new int[]{550, 575, 800, 980, 1050}) {
      state = 6;
      frame(1051, 725, true);
      frame(1051, 725, false);
      if (state != 6) throw new AssertionError("Click outside menu button accepted");
      frame(x, 725, true);
      frame(x, 725, true); // Held over the main menu's Settings button at x=575
      frame(x, 725, false);
      if (state != 2) throw new AssertionError("Failed to return to main menu at " + x);
    }
    frame(350, 350, true);
    frame(350, 350, false);
    if (state != 5 || pause || scoreFramesLeft != 0 || P1score != 0 || P2score != 0)
      throw new AssertionError("Rematch failed to reset");
  }

  void runTest(File data) throws Exception {
    width = 1600;
    height = 900;
    g = new PGraphicsJava2D() {
      public Graphics2D checkImage() {
        if (image == null) image = new BufferedImage(width, height, BufferedImage.TYPE_INT_ARGB);
        return (Graphics2D)image.getGraphics();
      }
    };
    g.setParent(this);
    g.setSize(width, height);
    g.beginDraw();
    try (FileInputStream font = new FileInputStream(new File(data, "Arcadepix-48.vlw"))) {
      RetroFont = new PFont(font);
      textFont(RetroFont);
    }
    g.endDraw();
    Mback = new PImage(ImageIO.read(new File(data, "Pong Menu Background.png")));
    MMback = new PImage(ImageIO.read(new File(data, "Pong Title Page.png")));
    Cback = new PImage(ImageIO.read(new File(data, "Controls Menu.png")));
    GameOver = new PImage(ImageIO.read(new File(data, "GameOver.png")));
    Bback = new PImage(ImageIO.read(new File(data, "Battle Background.png")));
    BattleUI = new PImage(ImageIO.read(new File(data, "BattleUI.png")));
    keys = new boolean[10];
    click = new CollisionTest.Sound();
    ScoreSound = new CollisionTest.Sound();
    EnderPearl = new CollisionTest.Sound();
    state = 5;
    time = 0;
    checkResume(false);
    checkAttackIndicators();
    checkResume(true);
    PowerUpsEnable = true;
    checkPointPause();
    checkGameOver();
    System.out.println("Passed pause, power bar, scoring, Game Over and rematch checks");
  }

  public static void main(String[] args) {
    try {
      new PauseMenuTest().runTest(new File(args[0]));
    } catch (Exception e) {
      throw new AssertionError(e);
    }
  }
}
