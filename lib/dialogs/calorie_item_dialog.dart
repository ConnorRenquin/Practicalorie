import 'package:calorie_app/objects/calorie_item.dart';
import 'package:calorie_app/providers/calorie_items_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CalorieItemDialog extends StatefulWidget {
  const CalorieItemDialog({super.key});

  @override
  State<CalorieItemDialog> createState() => _CalorieItemDialogState();
}

class _CalorieItemDialogState extends State<CalorieItemDialog> {
  String name = '';
  int calories = 0;
  double? carbs;
  double? protein;
  double? fat;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      alignment: Alignment.center,
      insetPadding: const EdgeInsets.all(20),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(''),
                  const Text("Add item"),
                  const CloseButton(),
                ],
              ),
              const SizedBox(height: 20),
              TextField(
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: 'Food/Exercise',
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  name = value;
                },
              ),
              const SizedBox(height: 20),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Calories',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  calories = int.tryParse(value) ?? 0;
                },
              ),
              const SizedBox(height: 20),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Carbs (g)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  carbs = double.tryParse(value);
                },
              ),
              const SizedBox(height: 20),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Protein (g)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  protein = double.tryParse(value);
                },
              ),
              const SizedBox(height: 20),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Fat (g)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  fat = double.tryParse(value);
                },
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: () async {
                      if (name.isNotEmpty && calories > 0) {
                        await Provider.of<CalorieItemsProvider>(
                          context,
                          listen: false,
                        ).addCalorieItem(
                          CalorieItem(
                            name: name,
                            calories: calories,
                            carbs: carbs,
                            protein: protein,
                            fat: fat,
                          ),
                        );
                        Navigator.of(context).pop();
                      }
                    },
                    child: const Text('Submit'),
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
