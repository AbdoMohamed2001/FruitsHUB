import 'package:flutter/material.dart';

/// Turns a colour name from the product data ("Dark Blue", "Nude Latte",
/// "Black Gold") into a swatch colour. Matches the longest known keyword in
/// the name; returns null when nothing matches (e.g. "Random").
Color? colorFromName(String name) {
  final value = name.toLowerCase();
  for (final entry in _sortedKeys) {
    if (value.contains(entry)) return _named[entry];
  }
  return null;
}

final List<String> _sortedKeys = _named.keys.toList()
  ..sort((a, b) => b.length.compareTo(a.length));

const Map<String, Color> _named = {
  'black': Color(0xff1A1A1A),
  'white': Color(0xffFAFAFA),
  'cream': Color(0xffF3E9D2),
  'butter': Color(0xffF6EBC8),
  'beige': Color(0xffE3D3B5),
  'nude': Color(0xffD9B99B),
  'latte': Color(0xffC8A27E),
  'belacan': Color(0xffA0634A),
  'brown': Color(0xff8B5A3C),
  'dark brown': Color(0xff5C3A21),
  'light brown': Color(0xffB78B63),
  'maroon': Color(0xff7A1F2B),
  'red': Color(0xffD32F2F),
  'pink': Color(0xffF4A6C0),
  'dusty pink': Color(0xffD8A1A4),
  'light pink': Color(0xffF8C8D8),
  'yellow': Color(0xffF5D04C),
  'light yellow': Color(0xffF8E7A0),
  'gold': Color(0xffD4AF37),
  'silver': Color(0xffC0C0C0),
  'grey': Color(0xff9E9E9E),
  'gray': Color(0xff9E9E9E),
  'light grey': Color(0xffC9C9C9),
  'light gray': Color(0xffC9C9C9),
  'dark grey': Color(0xff4A4A4A),
  'dark gray': Color(0xff4A4A4A),
  'green': Color(0xff4CAF50),
  'army green': Color(0xff4B5320),
  'olive': Color(0xff708238),
  'earth green': Color(0xff5E6B47),
  'midnight green': Color(0xff1F3B33),
  'emerald': Color(0xff2E8B57),
  'mint': Color(0xffA8E6CF),
  'apple green': Color(0xff8DB600),
  'dark green': Color(0xff1E5631),
  'blue': Color(0xff4A7FC1),
  'baby blue': Color(0xffA7C7E7),
  'sky blue': Color(0xff87CEEB),
  'light blue': Color(0xffA7C7E7),
  'ash blue': Color(0xff7C98AB),
  'sea blue': Color(0xff2E86AB),
  'teal': Color(0xff2A8C8C),
  'royal blue': Color(0xff4169E1),
  'dark blue': Color(0xff1F2F5C),
  'navy': Color(0xff1B2A4A),
  'purple': Color(0xff7B4BC4),
  'orange': Color(0xffE67E22),
};
