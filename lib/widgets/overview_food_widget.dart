import 'package:calorie_app/objects/calorie_item.dart';
import 'package:calorie_app/dao/calorie_diary_dao.dart';
import 'package:calorie_app/providers/calorie_diary_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OverviewFoodWidget extends StatelessWidget {
  final CalorieItem calorieItem;
  final CalorieDiaryEntry diaryEntry;

  const OverviewFoodWidget({
    super.key,
    required this.calorieItem,
    required this.diaryEntry,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(diaryEntry.id),
      direction: DismissDirection.endToStart,
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) async {
        await Provider.of<CalorieDiaryProvider>(context, listen: false)
            .removeDiaryEntry(diaryEntry.id!);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${calorieItem.name} removed from diary')),
        );
      },
      child: ListTile(
        leading: calorieItem.thumbnailUrl != null
            ? Image.network(calorieItem.thumbnailUrl!, width: 40, height: 40, fit: BoxFit.cover)
            : null,
        title: Text(calorieItem.name),
        subtitle: Text('${calorieItem.calories} kcal'),
      ),
    );
  }
}
