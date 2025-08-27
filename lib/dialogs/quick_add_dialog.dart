import 'package:calorie_app/models/calorie_diary_model.dart';
import 'package:calorie_app/objects/calorie_item.dart';
import 'package:calorie_app/services/utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class QuickAddDialog extends StatelessWidget {
  const QuickAddDialog({super.key});

  @override
  Widget build(BuildContext context) {
    int calories = 0;

    return Dialog(
      alignment: Alignment.center,
      insetPadding: EdgeInsets.all(20),
      child: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Form(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 20,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text(''), Text("Quick Add"), CloseButton()],
              ),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Calories',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  calories = int.parse(value);
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: () {
                      Provider.of<CalorieDiaryModel>(
                        context,
                        listen: false,
                      ).addCalorieItem(
                        DateHelpers.getCurrentDate(),
                        CalorieItem(name: 'Quick', calories: calories),
                      );
                    },
                    child: Text('Submit'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
