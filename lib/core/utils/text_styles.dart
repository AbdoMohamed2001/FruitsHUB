import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// The app's type scale, all in Cairo with its real weights.
///
/// Hierarchy (use by *role*, not by size):
/// - headlineLarge – hero / big screen headlines          23 · ExtraBold
/// - headline      – screen & app-bar titles               19 · Bold
/// - title         – section headings, card & sheet titles 16 · Bold
/// - subtitle      – emphasised secondary headings         16 · SemiBold
/// - bodyLarge     – large reading text                    16 · Regular
/// - label         – buttons, prices, chips, strong labels 13 · Bold
/// - bodyStrong    – list-tile titles, field values        13 · SemiBold
/// - body          – paragraphs, descriptions, subtitles   13 · Medium
/// - caption       – dates, hints, meta info               11 · Medium
/// - captionStrong – small badges & tags                   11 · SemiBold
///
/// Headings are heavy and tight; reading text is lighter with more line
/// height, which makes screens easier to scan.
abstract class TextStyles {
  static TextStyle _cairo(double size, FontWeight weight, {double? height}) =>
      GoogleFonts.cairo(fontSize: size, fontWeight: weight, height: height);

  // ── Semantic scale ────────────────────────────────────────────────────
  static final TextStyle headlineLarge = _cairo(23, FontWeight.w800);
  static final TextStyle headline = _cairo(19, FontWeight.w700);
  static final TextStyle title = _cairo(16, FontWeight.w700);
  static final TextStyle subtitle = _cairo(16, FontWeight.w600);
  static final TextStyle bodyLarge = _cairo(16, FontWeight.w400, height: 1.5);
  static final TextStyle label = _cairo(13, FontWeight.w700);
  static final TextStyle bodyStrong = _cairo(13, FontWeight.w600);
  static final TextStyle body = _cairo(13, FontWeight.w500);
  static final TextStyle caption = _cairo(11, FontWeight.w500);
  static final TextStyle captionStrong = _cairo(11, FontWeight.w600);

  // ── Legacy names (kept so existing screens use the scale above) ───────
  // Prefer the semantic names in new code.
  static final TextStyle textStyle23Bold = headlineLarge;
  static final TextStyle textStyle19Bold = headline;
  static final TextStyle textStyle16Bold = title;
  static final TextStyle textStyle16SemiBold = subtitle;
  static final TextStyle textStyle16Regular = bodyLarge;
  static final TextStyle textStyle13Bold = label;
  static final TextStyle textStyle13SemiBold = body;
  static final TextStyle textStyle13Regular = caption;
  static final TextStyle textStyle11SemiBold = captionStrong;
}
