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
      textFont(new PFont(font));
    }
    g.endDraw();
    Mback = new PImage(ImageIO.read(new File(data, "Pong Menu Background.png")));
    Bback = new PImage(ImageIO.read(new File(data, "Battle Background.png")));
    BattleUI = new PImage(ImageIO.read(new File(data, "BattleUI.png")));
    keys = new boolean[10];
    click = new CollisionTest.Sound();
    state = 5;
    time = 0;
    checkResume(false);
    checkResume(true);
    System.out.println("Passed pause menu and power bar checks");
  }

  public static void main(String[] args) {
    try {
      new PauseMenuTest().runTest(new File(args[0]));
    } catch (Exception e) {
      throw new AssertionError(e);
    }
  }
}
