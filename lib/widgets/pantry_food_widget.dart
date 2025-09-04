import 'package:calorie_app/dialogs/edit_calorie_item_dialog.dart';
import 'package:calorie_app/objects/calorie_item.dart';
import 'package:calorie_app/providers/calorie_items_provider.dart';
import 'package:calorie_app/providers/calorie_diary_provider.dart';
import 'package:calorie_app/dao/calorie_diary_dao.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PantryFoodWidget extends StatelessWidget {
  final CalorieItem calorieItem;
  final DateTime? diaryDate;

  const PantryFoodWidget({super.key, required this.calorieItem, this.diaryDate});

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
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${calorieItem.name} added to diary')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: calorieItem.thumbnailUrl != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  calorieItem.thumbnailUrl!,
                  width: 48,
                  height: 48,
                  fit: BoxFit.cover,
                ),
              )
            : Icon(Icons.fastfood, color: Theme.of(context).colorScheme.primary),
        title: Text(
          calorieItem.name,
          style: Theme.of(context).textTheme.titleMedium,
        ),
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
        trailing: Wrap(
          spacing: 4,
          children: [
            IconButton(
              icon: const Icon(Icons.add_circle_outline),
              tooltip: 'Add to diary',
              onPressed: () => _addToDiary(context),
            ),
            IconButton(
              icon: const Icon(Icons.edit),
              tooltip: 'Edit',
              onPressed: () async {
                showDialog(
                  context: context,
                  builder: (context) => EditCalorieItemDialog(calorieItem: calorieItem),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.delete),
              tooltip: 'Delete',
              onPressed: () {
                Provider.of<CalorieItemsProvider>(context, listen: false)
                    .removeCalorieItem(calorieItem.id!);
              },
            ),
          ],
        ),
      ),
    );
  }
}
