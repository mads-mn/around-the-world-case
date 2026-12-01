import java.util.*;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.io.BufferedReader;
import java.io.InputStreamReader;

final String API_KEY = "5TXeHNoQY0b24TR8JQcdR2KIXO6vHwuZqUXudfg9";

PImage background;
PImage deathScreen;

PShape africa;
PShape africaOutline;
PShape[] countryOutlines = new PShape[48];

PFont deathFont;

// Afrikas koordinater
int x = 200;
int y = 50;

// Landenes ID'er og navne
ArrayList<String> countryIDs = new ArrayList<String>();

// Hvert lands naboer gemmes som integers
ArrayList<Integer>[] countryInts;

// Søgte lande
ArrayList<Integer> searchedCountryIndexes = new ArrayList<Integer>();

// Start- og målland
int startCountry;
int goalCountry;

// Antal grænser
int borderAmount;
int minBorders = 4;
int maxBorders = 8;

// JSON
JSONObject data;
JSONObject countries;
JSONObject neighbors;

// Alle mulige landekombinationer fordelt efter afstand
ArrayList<int[]>[] pairsPerDistance;

// Afstande, der rent faktisk har mulige landekombinationer
ArrayList<Integer> possibleBorderAmounts = new ArrayList<Integer>();

// String til det land der søges på:
String search = "";
int waterBottles;
boolean gameActive = true;
boolean gameWon = false;

int gameScreen = 0;
int gameOverScreen = 1;
int gameWonScreen = 2;
int screen = gameScreen;

void setup() {
  size(900, 600);

  deathFont = createFont("DeathRock.ttf", 40);

  // Indlæser og skalerer billeder og shapes
  loadVisuals();

  // Indlæs JSON
  data = loadJSONObject("africaNeighbours.json");

  countries = data.getJSONObject("countries");
  neighbors = data.getJSONObject("neighbors");

  // Indlæs landene
  loadCountries();

  // Find alle mulige kombinationer
  findAllPossiblePairs();

  // Vælg de første to lande
  chooseCountries();

  //Tegner baggrunden
  image(background, 0, 0);
}

void draw() {
  if (waterBottles < 1) {
    gameActive = false;
    screen = gameOverScreen;
  }
  if (screen == gameScreen) {
    drawGameScreen();
  } else if (screen == gameOverScreen) {
    drawGameOverScreen();
  } else if (screen == gameWonScreen) {
    drawGameWonScreen();
  }
}
