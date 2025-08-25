import 'package:flutter/material.dart';

class CalorieDialogWidget extends StatelessWidget {
  const CalorieDialogWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      alignment: Alignment.center,
      insetPadding: EdgeInsets.all(20),
      child: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 20,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'Food',
                border: OutlineInputBorder(),
              ),
            ),
            TextField(
              decoration: InputDecoration(
                labelText: 'Calories',
                border: OutlineInputBorder(),
              ),
            ),
            CloseButton(),
          ],
        ),
      ),
    );
  }
}
