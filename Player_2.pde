void player2() {
  if (keys[2]) padRightY -= padSpeedr;
  if (keys[3]) padRightY += padSpeedr;
  padRightY = constrain(padRightY, 0, height - padHr);
}
