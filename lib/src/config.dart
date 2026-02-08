import 'dart:ui';

// --- Layout ---
const double gameWidth = 820.0;
const double gameHeight = 1600.0;

// --- Paddle ---
const double paddleWidth = 20.0;
const double paddleHeight = 120.0;
const double paddleSpeed = 500.0;
const double paddleMargin = 40.0;
const double paddleCornerRadius = 10.0;

// --- Ball ---
const double ballRadius = 12.0;
const double initialBallSpeed = 400.0;
const double maxBallSpeed = 900.0;
const double ballSpeedIncrement = 15.0;
const double ballSpeedBounceBoost = 10.0;

// --- Scoring ---
const int winningScore = 3;

// --- Wall ---
const double wallThickness = 10.0;

// --- Colors ---
const Color bgColor = Color(0xFF1A1A2E);
const Color courtLineColor = Color(0x40FFFFFF);
const Color player1Color = Color(0xFF00D2FF);
const Color player2Color = Color(0xFFFF6B6B);
const Color ballColor = Color(0xFFFFE66D);
const Color wallColor = Color(0xFF16213E);
const Color scoreColor = Color(0x60FFFFFF);
