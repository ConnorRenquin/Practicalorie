import 'package:calorie_app/models/calorie_model.dart';
import 'package:calorie_app/objects/calorie_item.dart';
import 'package:calorie_app/services/utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CalorieFormData {
  String? name;
  int? calories;
  CalorieFormData({this.name, this.calories});
}

class CalorieDialogWidget extends StatelessWidget {
  CalorieDialogWidget({super.key});

  final CalorieFormData calorieFormData = CalorieFormData();

  @override
  Widget build(BuildContext context) {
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
                children: [Text(''), Text("Add item"), CloseButton()],
              ),
              TextField(
                autofocus: true,
                decoration: InputDecoration(
                  labelText: 'Food/Exercise',
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  calorieFormData.name = value;
                },
              ),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Calories',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  calorieFormData.calories = int.parse(value);
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: () {
                      Provider.of<CalorieModel>(
                        context,
                        listen: false,
                      ).addCalorieItem(
                        DateHelpers.getCurrentDate(),
                        CalorieItem(
                          name: calorieFormData.name,
                          calories: calorieFormData.calories,
                        ),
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
