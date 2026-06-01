import 'package:flutter/material.dart';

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
            _ColourChangeButton(name: "pink", color: Colors.pink.shade100),
            _ColourChangeButton(name: "green", color: Colors.green.shade200),
            _ColourChangeButton(name: "blue", color: Colors.blue.shade200),
            _ColourChangeButton(name: "grey", color: Colors.grey.shade400),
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
