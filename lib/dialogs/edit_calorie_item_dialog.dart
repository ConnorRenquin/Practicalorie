import 'package:calorie_app/objects/calorie_item.dart';
import 'package:calorie_app/providers/calorie_items_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EditCalorieItemDialog extends StatefulWidget {
  final CalorieItem calorieItem;

  const EditCalorieItemDialog({super.key, required this.calorieItem});

  @override
  State<EditCalorieItemDialog> createState() => _EditCalorieItemDialogState();
}

class _EditCalorieItemDialogState extends State<EditCalorieItemDialog> {
  late TextEditingController nameController;
  late TextEditingController caloriesController;
  late TextEditingController carbsController;
  late TextEditingController proteinController;
  late TextEditingController fatController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.calorieItem.name);
    caloriesController = TextEditingController(text: widget.calorieItem.calories.toString());
    carbsController = TextEditingController(text: widget.calorieItem.carbs?.toString() ?? '');
    proteinController = TextEditingController(text: widget.calorieItem.protein?.toString() ?? '');
    fatController = TextEditingController(text: widget.calorieItem.fat?.toString() ?? '');
  }

  @override
  void dispose() {
    nameController.dispose();
    caloriesController.dispose();
    carbsController.dispose();
    proteinController.dispose();
    fatController.dispose();
    super.dispose();
  }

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
                  Text("Edit Item", style: Theme.of(context).textTheme.titleLarge),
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
                controller: nameController,
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Calories',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.local_fire_department),
                ),
                keyboardType: TextInputType.number,
                controller: caloriesController,
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Carbs (g)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.bubble_chart),
                ),
                keyboardType: TextInputType.number,
                controller: carbsController,
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Protein (g)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.egg),
                ),
                keyboardType: TextInputType.number,
                controller: proteinController,
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Fat (g)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.oil_barrel),
                ),
                keyboardType: TextInputType.number,
                controller: fatController,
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
                      final name = nameController.text.trim();
                      final calories = int.tryParse(caloriesController.text.trim()) ?? 0;
                      final carbs = double.tryParse(carbsController.text.trim());
                      final protein = double.tryParse(proteinController.text.trim());
                      final fat = double.tryParse(fatController.text.trim());
                      if (name.isNotEmpty && calories > 0) {
                        final updatedItem = CalorieItem(
                          id: widget.calorieItem.id,
                          name: name,
                          calories: calories,
                          carbs: carbs,
                          protein: protein,
                          fat: fat,
                          date: widget.calorieItem.date,
                          createdAt: widget.calorieItem.createdAt,
                          brand: widget.calorieItem.brand,
                          categories: widget.calorieItem.categories,
                          quantity: widget.calorieItem.quantity,
                          barcode: widget.calorieItem.barcode,
                          thumbnailUrl: widget.calorieItem.thumbnailUrl,
                          saturatedFat: widget.calorieItem.saturatedFat,
                          sugars: widget.calorieItem.sugars,
                          salt: widget.calorieItem.salt,
                        );
                        await Provider.of<CalorieItemsProvider>(
                          context,
                          listen: false,
                        ).updateCalorieItem(updatedItem);
                        Navigator.of(context).pop();
                      }
                    },
                    child: const Text('Save'),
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
