import 'package:flutter/material.dart';

enum HomePageColours { pink, green, blue, grey }

extension HomePageColoursExtension on HomePageColours {
  String get name => switch (this) {
    HomePageColours.pink => "pink",
    HomePageColours.green => "green",
    HomePageColours.blue => "blue",
    HomePageColours.grey => "grey",
  };

  Color? get color => switch (this) {
    HomePageColours.pink => Colors.pink.shade100,
    HomePageColours.green => Colors.green.shade200,
    HomePageColours.blue => Colors.blue.shade200,
    HomePageColours.grey => Colors.grey.shade400,
  };
}
