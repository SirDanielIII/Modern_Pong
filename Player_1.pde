void player1() {
  if (keys[0]) padLeftY -= padSpeedl;
  if (keys[1]) padLeftY += padSpeedl;
  padLeftY = constrain(padLeftY, 0, height - padHl);
}
