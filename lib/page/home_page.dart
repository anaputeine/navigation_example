import 'package:flutter/material.dart';
import 'package:navigation_example/page/colour_choice_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Color? color;

  @override
  void initState() {
    super.initState();
    color = Colors.grey[50];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: color,
      body: Center(
        child: SizedBox(
          width: 250,
          child: OutlinedButton(
            onPressed: () {
              _showColourChoicePage(context);
            },
            style: ButtonStyle(
              shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
              ),
              side: WidgetStateProperty.all<BorderSide>(
                BorderSide(color: Colors.grey, width: 2),
              ),
            ),
            child: Text(
              "Colour this!",
              style: TextStyle(
                fontSize: 16,
                color: Colors.brown,
                fontWeight: .bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showColourChoicePage(BuildContext context) async {
    final route = MaterialPageRoute<Color?>(
      builder: (context) => const ColourChoicePage(),
    );

    final Color? selectedColor = await Navigator.of(context).push<Color?>(route);

    if (selectedColor != null) {
      setState(() {
        color = selectedColor;
      });
    }
  }
}
