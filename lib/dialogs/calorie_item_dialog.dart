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
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      alignment: Alignment.center,
      insetPadding: const EdgeInsets.all(24),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const Spacer(),
                  Text("Add Item", style: Theme.of(context).textTheme.titleLarge),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextField(
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: 'Food/Exercise',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.fastfood),
                ),
                onChanged: (value) => name = value,
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Calories',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.local_fire_department),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) => calories = int.tryParse(value) ?? 0,
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Carbs (g)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.bubble_chart),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) => carbs = double.tryParse(value),
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Protein (g)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.egg),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) => protein = double.tryParse(value),
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Fat (g)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.oil_barrel),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) => fat = double.tryParse(value),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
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
