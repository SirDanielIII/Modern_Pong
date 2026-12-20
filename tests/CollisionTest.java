import ddf.minim.AudioMetaData;
import ddf.minim.AudioSample;
import ddf.minim.spi.AudioOut;
import java.lang.reflect.Proxy;
import javax.sound.sampled.AudioFormat;

// Compile against the Processing build, core.jar and Minim. No window or sound device required.
public class CollisionTest extends Modern_Pong {
  static class Sound extends AudioSample {
    int count;
    Sound() {
      super((AudioOut)Proxy.newProxyInstance(AudioOut.class.getClassLoader(),
          new Class[]{AudioOut.class}, (proxy, method, args) -> {
            switch (method.getName()) {
              case "getFormat": return new AudioFormat(44100, 16, 2, true, false);
              case "bufferSize": return 64;
              default: return null;
            }
          }));
    }
    public void trigger() { count++; }
    public void stop() {}
    public int length() { return 0; }
    public float[] getChannel(int c) { return null; }
    public AudioMetaData getMetaData() { return null; }
  }

  final Sound paddle = new Sound(), wall = new Sound(), point = new Sound();
  int checks;
  CollisionTest() {
    width = 1600;
    height = 900;
    keys = new boolean[10];
    Hit = paddle;
    HitSide = wall;
    ScoreSound = point;
    EnderPearl = new Sound();
    randomSeed(42);
  }

  // Draw the game loop without graphics or music.
  public void redrawGameField() {}
  public void drawInstructions() {}
  int ballDraws;
  public void castNewBall() { ballDraws++; }
  public void battleUI() {}
  public void soundtrack() {}
  public void pause() {}
  public void gameEnd(boolean clicked) {}
  public void clear() {}
  public void colorMode(int mode) {}
  public void fill(int c) {}
  public void fill(float r, float g, float b) {}
  public void textSize(float size) {}
  public void textAlign(int x, int y) {}
  public void text(int n, float x, float y) {}
  public void text(String s, float x, float y) {}

  void check(boolean ok, String message) {
    if (!ok) throw new AssertionError(message + " at " + ballX + "," + ballY
        + " v=" + ballSpeedX + "," + ballSpeedY + " fast=" + GodMode);
    checks++;
  }

  void setShot(float x, float y, float vx, float vy) {
    ballX = x; ballY = y; ballSpeedX = vx; ballSpeedY = vy;
    padHl = padHr = GodMode ? 90 : 100;
    padLeftY = padRightY = 400;
    paddle.count = wall.count = point.count = 0;
    keys = new boolean[10];
    time = 0; state = 5; pause = P1text = P2text = false;
    P1win = P2win = false;
    P1score = P2score = scoreFramesLeft = 0;
  }

  void contacts(int side) {
    int x = side == 1 ? 190 : 1410;
    int h = GodMode ? 90 : 100;
    int mid = 400 + h/2;
    float speed = GodMode ? mag(26,13) : mag(14,7);
    setShot(x + side*38, mid, -side, 0);
    updateRally();
    check(ballSpeedY == 0 && ballSpeedX*side > 0, "straight centre hit");

    for (int end : new int[]{-1,1}) {
      int edge = mid + end*(h/2 + 5);
      int face = x + side*35;
      // Both endpoints of the incoming path clear the corner. Only the arc
      // swept by the ball during the frame touches the paddle.
      float halfStep = speed / (2 * sqrt(2));
      setShot(x + side*(15 + 13.5f + halfStep), edge + end*(13.5f - halfStep), -side, end);
      updateRally();
      check(paddle.count == 1 && ballSpeedX*side > 0, "glancing hit between frames");

      // Front face, rounded corners, and a clean miss just outside the radius.
      float lastAngle = -1;
      for (int distance = 0; distance <= h/2+26; distance++) {
        setShot(face + side*2, mid + end*distance, -side, 0);
        for (int i = 0; i < 5; i++) updateRally();
        if (distance < h/2+25) {
          check(paddle.count == 1 && ballSpeedX*side > 0, "front return");
          check(ballSpeedY*end >= 0 && abs(ballSpeedY) >= lastAngle - 0.001, "aim");
          check(abs(mag(ballSpeedX,ballSpeedY) - speed) < 0.001, "constant speed");
          lastAngle = abs(ballSpeedY);
        } else {
          check(paddle.count == 0 && ballSpeedX*side < 0, "near miss");
        }
      }
      setShot(x + side*8, edge + end*22, -side, -end);
      updateRally();
      check(paddle.count == 1 && ballSpeedY*end > 0 && ballSpeedX*side < 0, "end bounce");
      setShot(face + side, end < 0 ? 21 : 879, -2*side, end);
      padLeftY = padRightY = end < 0 ? 0 : height - h;
      for (int i=0; i<8; i++) updateRally();
      check(paddle.count == 1 && wall.count == 1 && ballSpeedY*end < 0, "wall corner");
      setShot(x - side*38, mid, -side, 0);
      updateRally();
      check(paddle.count == 0 && ballSpeedX*side < 0, "behind paddle");
    }
  }

  void match(int side) {
    setShot(side > 0 ? 130 : 1470, 200, -2*side, 1);
    ballDraws = 0;
    draw();
    check(point.count == 1 && P1score + P2score == 1 && ballSpeedX*side < 0, "score without reversing");
    check(ballDraws == 1, "scored ball still visible");
    float x = ballX, y = ballY, vx = ballSpeedX, vy = ballSpeedY;
    for (int i=1; i<=89; i++) {
      int previousDraws = ballDraws;
      draw();
      float expectedX = x + i*vx;
      boolean visible = expectedX > -20 && expectedX < width + 20;
      check(ballDraws == previousDraws + (visible ? 1 : 0), "exit visibility and hidden next serve");
      if (visible) {
        check(abs(ballX - expectedX) < 0.01 && abs(ballY - (y + i*vy)) < 0.01, "exit trajectory");
      }
    }
    float start = ballX;
    check(point.count == 1 && P1score + P2score == 1 && ballSpeedX*side > 0, "one goal and one serve");
    check(start == (side > 0 ? 225 : 1375), "serve position");
    int exitDraws = ballDraws;
    draw();
    check(ballDraws == exitDraws + 1, "ball visible on the first frame after scoring");
    check((ballX-start)*side > 0 && paddle.count == 0, "serve leaves paddle");

    pause = true;
    keys[0] = true;
    float frozen = ballX, slope = ballSpeedY / ballSpeedX;
    draw();
    check(ballX == frozen && padLeftY == 400, "pause");
    GodMode = !GodMode;
    pause = false;
    draw();
    check(abs(ballSpeedY / ballSpeedX - slope) < 0.001 && ballX != frozen, "resume");
    GodMode = !GodMode;
    P1score = P2score = 6;
    ballSpeedX = -side * abs(ballSpeedX);
    ballX = side == 1 ? 120 : 1480;
    draw();
    check(state == 5 && (side == 1 ? P2win : P1win), "winning shot exits before Game Over");
    for (int i = 0; i < 20 && state == 5; i++) draw();
    check(state == 6 && !ballOnScreen() && point.count == 2, "Game Over after exit");
  }

  void powerUps() {
    setShot(800, 450, 2, 1);
    time = 3;
    timer = millis();
    keys[0] = true;
    draw();
    check(ballX == 800 && padLeftY == 400, "countdown");
    time = 0;
    PowerBarL = 500;
    keys[8] = true;
    draw();
    check(padHl == (GodMode ? 180 : 150) && padLeftY == (GodMode ? 360 : 380), "defence");
    check(padHr == (GodMode ? 90 : 100) && PowerBarL > 500, "defence cost");
    PowerUpsEnable = false;
    draw();
    check(padHl == padHr, "disabled defence");
    PowerUpsEnable = true;
    // Draining either full bar must cancel attack until that bar recharges.
    for (int player = 0; player < 2; player++) {
      setShot(800, 450, 2, 1);
      Sound teleport = (Sound)EnderPearl;
      int count = teleport.count;
      PowerBarL = PowerBarR = FULL_POWER;
      keys[8 + player] = true;
      draw();
      keys[8 + player] = false;
      keys[6 + player] = true;
      draw();
      check(teleport.count == count, "attack after defence");
      check(attackReady(player == 0 ? PowerBarR : PowerBarL), "other player still charged");
      for (int i = 0; i < 16; i++) draw();
      check(teleport.count == count + 1 && ballY >= 20 && ballY <= 880, "attack on recharge");
      check(!attackReady(player == 0 ? PowerBarL : PowerBarR), "spent attack");
    }
    setShot(203, 450, -2, 1);
    updateRally();
    check(ballX >= 225 && ballSpeedX > 0, "teleport inside front");
  }

  // Exercise moving paddles and changing heights, especially near the walls.
  void stress() {
    java.util.Random random = new java.util.Random(42);
    for (int trial = 0; trial < 50000; trial++) {
      int side = random.nextBoolean() ? 1 : -1;
      int x = side == 1 ? 190 : 1410;
      int maxTop = height - (GodMode ? 90 : 100);
      int top = random.nextInt(maxTop);
      if (trial%3==0) top = random.nextInt(56);
      if (trial%3==1) top = maxTop - random.nextInt(56);
      setShot(x + side*(36 + random.nextInt(80)), constrain(top + random.nextInt(230)-65,20,880),
        -side, random.nextFloat()*3.4f-1.7f);
      padLeftY = padRightY = top;
      PowerBarL = PowerBarR = 460;
      for (int frame=0; frame<10; frame++) {
        keys[0] = keys[2] = random.nextBoolean();
        keys[1] = keys[3] = !keys[0];
        keys[8] = keys[9] = random.nextBoolean();
        int previousWall = wall.count, previousPaddle = paddle.count;
        updateRally();
        float dx = max(0, abs(ballX-x)-15);
        float dy = max(0, padLeftY-5-ballY, ballY-padLeftY-padHl-5);
        check(dx*dx + dy*dy >= 399.98f, "paddle overlap");
        check(ballY >= 20 && ballY <= 880, "wall escape");
        check(abs(ballSpeedX) > 7, "stuck");
        check(wall.count - previousWall <= 1 && paddle.count - previousPaddle <= 1, "duplicate audio");
      }
    }
  }

  public static void main(String[] args) {
    CollisionTest game = new CollisionTest();
    for (boolean fast : new boolean[]{false,true}) {
      game.GodMode = fast;
      game.powerUps();
      game.stress();
      for (int side : new int[]{1,-1}) {
        game.contacts(side);
        game.match(side);
      }
    }
    System.out.println("Passed " + game.checks + " checks");
  }
}
