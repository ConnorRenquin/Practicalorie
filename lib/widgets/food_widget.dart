import 'package:calorie_app/objects/calorie_item.dart';
import 'package:calorie_app/providers/calorie_items_provider.dart';
import 'package:calorie_app/providers/calorie_diary_provider.dart';
import 'package:calorie_app/dao/calorie_diary_dao.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FoodWidget extends StatelessWidget {
  final CalorieItem calorieItem;
  final DateTime? diaryDate;

  const FoodWidget({super.key, required this.calorieItem, this.diaryDate});

  Future<void> _addToDiary(BuildContext context) async {
    final diaryProvider = Provider.of<CalorieDiaryProvider>(context, listen: false);
    final now = DateTime.now();
    final entryDate = diaryDate ?? now;
    final entry = CalorieDiaryEntry(
      itemId: calorieItem.id!,
      date: entryDate.toIso8601String().substring(0, 10),
      createdAt: now.toIso8601String(),
    );
    await diaryProvider.addDiaryEntry(entry);
    // Optionally show a snackbar or feedback
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${calorieItem.name} added to diary')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: calorieItem.thumbnailUrl != null
          ? Image.network(calorieItem.thumbnailUrl!, width: 40, height: 40, fit: BoxFit.cover)
          : null,
      title: Text(calorieItem.name),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${calorieItem.calories} kcal'),
          if (calorieItem.carbs != null)
            Text('Carbs: ${calorieItem.carbs}g'),
          if (calorieItem.protein != null)
            Text('Protein: ${calorieItem.protein}g'),
          if (calorieItem.fat != null)
            Text('Fat: ${calorieItem.fat}g'),
        ],
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Add to diary',
            onPressed: () => _addToDiary(context),
          ),
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              // Show your edit dialog here and get the updated item
              // For example:
              // final updatedItem = await showDialog<CalorieItem>(...);
              // if (updatedItem != null) {
              //   Provider.of<CalorieItemsProvider>(context, listen: false)
              //       .addCalorieItem(updatedItem);
              // }
              // ...existing code for showing edit dialog...
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              Provider.of<CalorieItemsProvider>(context, listen: false)
                  .removeCalorieItem(calorieItem.id!);
            },
          ),
        ],
      ),
    );
  }
}

