class Globals {
  // Making constructor private to restrict instantiation of class object
  Globals._();

  // Audio for Flame
  // Flame package has default assets path in the widgets
  static const String virusSound = "virus_sound.mp3";
  static const String vaccineSound = "vaccine_sound.wav";
  static const String proteinSound = "protein_sound.mp3";
  static const String dumbbellSound = "dumbbell_sound.mp3";

  // Images for Flame
  // Flame package has default assets path in the widgets
  static const String vaccineSprite = "vaccine.png";
  static const String proteinSprite = "protein_shake.png";
  static const String dumbbellLightSprite = "dumbbell_light.png";
  static const String dumbbellHeavySprite = "dumbbell_heavy.png";
  static const String dumbbellMediumSprite = "dumbbell_medium.png";

  // Per-direction "athletic" character sprite sheets, one set per player
  // state. Each sheet is at "<prefix><direction>.png" (e.g. "player/idle/
  // athletic/athletic_idle_north.png") and is a 5x5 grid with
  // playerSpriteSheetFrameCount populated frames, read in raster order via
  // SpriteSheet.getSpriteById. See Player2Component's
  // direction-to-filename-suffix mapping.
  static const String playerIdleSpritePrefix =
      "player/idle/athletic/athletic_idle_";
  static const String playerWalkSpritePrefix =
      "player/walk/athletic/athletic_walk_";
  static const String playerRunSpritePrefix =
      "player/run/athletic/athletic_run_";

  static const int playerSpriteSheetColumns = 5;
  static const int playerSpriteSheetRows = 5;
  static const int playerSpriteSheetFrameCount = 23;

  // Image Code
  static const String virusLowSprite = "viruses/virus_low/virus_low_";
  static const String virusMediumSprite = "viruses/virus_medium/virus_medium_";
  static const String virusHighSprite = "viruses/virus_high/virus_high_";
  static const String virusExtremeSprite =
      "viruses/virus_extreme/virus_extreme_";

  // Gifs
  static const String splashScreenLoadingGIF = "assets/gifs/loading.gif";

  // Virus speed according to their type
  static const double virusSpeedLow = 200.0;
  static const double virusSpeedMedium = 250.0;
  static const double virusSpeedHigh = 275.0;
  static const double virusSpeedExtreme = 300.0;

  static String get bannerAdUnitId => "ca-app-pub-1555928518606225/8073529817";

  static String get interstitialAdUnitId =>
      "ca-app-pub-1555928518606225/1855875944";
}
