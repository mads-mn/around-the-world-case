void loadVisuals() {
  
  //Opretter svg filerne som shapes
  background = loadImage("savannaBackground.png");
  deathScreen = loadImage("savannaBackgroundSH.png");
  africa = loadShape("africa.svg");
  africaOutline = loadShape("africaOutline.svg");
  
  //Resizer og skalerer shapes & images
  background.resize(width, height);
  deathScreen.resize(width, height);
  africa.scale(0.5);
  africaOutline.scale(0.5);
  africaOutline.disableStyle();
  loadCountryOutlines();
}
