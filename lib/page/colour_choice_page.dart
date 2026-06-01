import 'package:flutter/material.dart';
import 'package:navigation_example/model/home_page_colours.dart';

class ColourChoicePage extends StatelessWidget {
  const ColourChoicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          children: [
            Text("choose a color:"),
            ...HomePageColours.values.map((item) => _ColourChangeButton(name: item.name, color: item.color)),
          ],
        ),
      ),
    );
  }
}

class _ColourChangeButton extends StatelessWidget {
  final String name;
  final Color? color;

  const _ColourChangeButton({super.key, required this.name, required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      child: OutlinedButton(
        onPressed: () {
          _navigateBack(context);
        },
        style: ButtonStyle(
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4.0),
            ),
          ),
          side: WidgetStateProperty.all<BorderSide>(
            BorderSide(color: color ?? Colors.grey, width: 5),
          ),
        ),
        child: Text(
          name,
          style: TextStyle(
            fontSize: 16,
            color: Colors.brown,
            fontWeight: .bold,
          ),
        ),
      ),
    );
  }

  void _navigateBack(BuildContext context) {
    Navigator.of(context).pop(color);
  }
}
