#include <emscripten.h>
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <string>

// Processing operations used by the sketch. The browser owns textures, fonts and audio.
using String = std::string;
using boolean = bool;
using PFont = int;
using Color = uint32_t;
enum { LEFT, CENTER, RIGHT, CORNER, CORNERS, RGB, UP, DOWN };

EM_JS(int, asset, (const char* name), { return Module.host.id(UTF8ToString(name)); });
EM_JS(int, imageWidth, (int id), { return Module.host.images[id].width; });
EM_JS(int, imageHeight, (int id), { return Module.host.images[id].height; });
EM_JS(void, sprite, (int id, float x, float y, int w, int h), {
    Module.host.sprite(id, x, y, w, h);
});
EM_JS(void, box, (int x, int y, int w, int h, Color fill, Color stroke, int weight), {
    Module.host.box(x, y, w, h, fill, stroke, weight);
});
EM_JS(void, label, (const char* value, int x, int y, int font, int pixels,
                    int horizontal, int vertical, Color color), {
    Module.host.label(UTF8ToString(value), x, y, font, pixels, horizontal, vertical, color);
});
EM_JS(int, sound, (int id, const char* action), {
    return Module.host.sound(id, UTF8ToString(action));
});

struct AudioPlayer {
    int id;
    void play() { sound(id, "play"); }
    void pause() { sound(id, "pause"); }
    void rewind() { sound(id, "rewind"); }
    void trigger() { sound(id, "trigger"); }
    bool isPlaying() { return sound(id, "playing"); }
};
using AudioSample = AudioPlayer;
struct Minim {
    AudioPlayer loadFile(const String& name) { return {asset(name.c_str())}; }
    AudioSample loadSample(const String& name, int = 0) { return loadFile(name); }
};

struct PImage {
    int id, width, height;
    void resize(int w, int h) {
        width = w ? w : width * h / height;
        height = h;
    }
};

struct Processing {
    int width, height, mouseX, mouseY, now, resumeAt;
    int key, keyCode;
    bool mousePressed;
    int rectOrigin, weight, font, pixels, horizontal, vertical;
    Color ink = 0xffffffff, outline = 0;

    void size(int w, int h) { width = w; height = h; }
    void frameRate(int) {}
    void colorMode(int) {}
    int millis() { return now; }
    void delay(int duration) { resumeAt = now + duration; }
    float random(float low, float high) { return low + emscripten_random() * (high - low); }
    float random(float high) { return random(0, high); }
    float radians(float degrees) { return degrees * 0.01745329252f; }
    float mag(float x, float y) { return std::sqrt(x*x + y*y); }
    float lerp(float a, float b, float t) { return a + (b-a)*t; }
    template<typename T> T constrain(T x, float lo, float hi) {
        return static_cast<T>(std::clamp(float(x), lo, hi));
    }
    int max(int a, int b, int c) { return std::max(a, std::max(b, c)); }
    float max(float a, float b) { return std::max(a, b); }

    PImage loadImage(const String& name) {
        int id = asset(name.c_str());
        return {id, imageWidth(id), imageHeight(id)};
    }
    void image(PImage img, float x, float y) { sprite(img.id, x, y, img.width, img.height); }
    void circle(float x, float y, float diameter) {
        EM_ASM({ Module.host.circle($0, $1, $2, $3); }, x, y, diameter, ink);
    }
    void line(int x, int y, int u, int v) {
        EM_ASM({ Module.host.line($0, $1, $2, $3, $4, $5); }, x, y, u, v, outline, weight);
    }
    Color rgba(int r, int g, int b, int a) {
        return (Color(r) << 24) | (g << 16) | (b << 8) | std::clamp(a, 0, 255);
    }
    void fill(int gray, int a = 255) { ink = rgba(gray, gray, gray, a); }
    void fill(int r, int g, int b, int a = 255) { ink = rgba(r, g, b, a); }
    void stroke(int gray, int a = 255) { outline = rgba(gray, gray, gray, a); }
    void stroke(int r, int g, int b, int a = 255) { outline = rgba(r, g, b, a); }
    void noFill() { ink = 0; }
    void noStroke() { outline = 0; }
    void strokeWeight(int n) { weight = n; }
    void rectMode(int mode) { rectOrigin = mode; }
    void rect(int x, int y, int w, int h) {
        if (rectOrigin == CORNERS) { w -= x; h -= y; }
        if (rectOrigin == CENTER) { x -= w / 2; y -= h / 2; }
        box(x, y, w, h, ink, outline, weight);
    }
    void background(int gray) { box(0, 0, width, height, rgba(gray,gray,gray,255), 0, 0); }
    void clear() { background(0); }
    PFont loadFont(const String& name) { return asset(name.c_str()); }
    void textFont(PFont f) { font = f; pixels = 48; }
    void textSize(int n) { pixels = n; }
    void textAlign(int h, int v = LEFT) { horizontal = h; vertical = v; }
    void text(const String& s, int x, int y) {
        label(s.c_str(), x, y, font, pixels, horizontal, vertical, ink);
    }
    void text(int n, int x, int y) { text(std::to_string(n), x, y); }
};

struct Pong : Processing {
    #include "sketch.inc"
};
static Pong game;

extern "C" {
EMSCRIPTEN_KEEPALIVE void setupGame() {
    game.setup();
    game.textFont(game.RetroFont); // The desktop start screen normally sets this.
    game.state = 2; // Main menu
}
EMSCRIPTEN_KEEPALIVE void keyboard(int key, bool down) {
    game.key = key;
    switch (key) {
        case 37: game.keyCode = LEFT; break;
        case 38: game.keyCode = UP; break;
        case 39: game.keyCode = RIGHT; break;
        case 40: game.keyCode = DOWN; break;
        default: game.keyCode = key;
    }
    if (down) game.on_keyPressed();
    else game.keyReleased();
}
EMSCRIPTEN_KEEPALIVE void unfocus() {
    std::fill_n(game.keys, 10, false);
    game.mousePressed = false;
    if (game.state == 5 && game.time <= 0) game.pause = true;
}
EMSCRIPTEN_KEEPALIVE int frame(int now, int x, int y, bool click) {
    game.now = now;
    if (now >= game.resumeAt) {
        game.mouseX = x;
        game.mouseY = y;
        game.mousePressed = click;
        game.draw();
    }
    return game.pause && game.state == 5 ? 7 : game.state;
}
}
