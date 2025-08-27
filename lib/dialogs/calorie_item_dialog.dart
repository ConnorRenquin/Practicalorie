import 'package:calorie_app/models/custom_calorie_items_model.dart';
import 'package:calorie_app/objects/calorie_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CalorieItemDialog extends StatelessWidget {
  const CalorieItemDialog({super.key});

  @override
  Widget build(BuildContext context) {
    String name = '';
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
                children: [Text(''), Text("Add item"), CloseButton()],
              ),
              TextField(
                autofocus: true,
                decoration: InputDecoration(
                  labelText: 'Food/Exercise',
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  name = value;
                },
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
                      Provider.of<CustomCalorieItemsModel>(
                        context,
                        listen: false,
                      ).addNewCustomCalorieItem(
                        CalorieItem(name: name, calories: calories),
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
