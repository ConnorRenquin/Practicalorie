import 'package:calorie_app/providers/calorie_diary_provider.dart';
import 'package:calorie_app/dao/calorie_diary_dao.dart';
import 'package:calorie_app/objects/calorie_item.dart';
import 'package:calorie_app/providers/calorie_items_provider.dart';
import 'package:calorie_app/widgets/food_widget.dart';
import 'package:calorie_app/widgets/overview_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OverviewPage extends StatefulWidget {
  const OverviewPage({super.key});

  @override
  State<OverviewPage> createState() => _OverviewPageState();
}

class _OverviewPageState extends State<OverviewPage> {
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      Provider.of<CalorieDiaryProvider>(context, listen: false).loadData();
      Provider.of<CalorieItemsProvider>(context, listen: false).loadData();
      _initialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final diaryProvider = Provider.of<CalorieDiaryProvider>(context);
    final itemsProvider = Provider.of<CalorieItemsProvider>(context, listen: false);

    // Map itemId to CalorieItem for fast lookup
    final Map<int, CalorieItem> itemMap = {
      for (var item in itemsProvider.calorieItems) item.id!: item
    };

    final todaysEntries = diaryProvider.diaryEntries.where((entry) {
      final today = DateTime.now().toIso8601String().substring(0, 10);
      return entry.date == today;
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(5),
      children: [
        const OverviewWidget(),
        ...todaysEntries.map((entry) {
          final calorieItem = itemMap[entry.itemId];
          if (calorieItem != null) {
            return FoodWidget(calorieItem: calorieItem);
          } else {
            return const SizedBox.shrink();
          }
        }),
      ],
    );
  }
}
