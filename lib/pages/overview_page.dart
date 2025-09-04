import 'package:calorie_app/providers/calorie_diary_provider.dart';
import 'package:calorie_app/objects/calorie_item.dart';
import 'package:calorie_app/providers/calorie_items_provider.dart';
import 'package:calorie_app/widgets/overview_widget.dart';
import 'package:calorie_app/widgets/overview_food_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OverviewPage extends StatefulWidget {
  const OverviewPage({super.key});

  @override
  State<OverviewPage> createState() => _OverviewPageState();
}

class _OverviewPageState extends State<OverviewPage> {
  bool _initialized = false;
  DateTime _selectedDate = DateTime.now();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      Provider.of<CalorieDiaryProvider>(context, listen: false).loadData();
      Provider.of<CalorieItemsProvider>(context, listen: false).loadData();
      _initialized = true;
    }
  }

  void _onDateChanged(DateTime date) {
    setState(() {
      _selectedDate = date;
    });
  }

  @override
  Widget build(BuildContext context) {
    final diaryProvider = Provider.of<CalorieDiaryProvider>(context);
    final itemsProvider = Provider.of<CalorieItemsProvider>(context, listen: false);

    final Map<int, CalorieItem> itemMap = {
      for (var item in itemsProvider.calorieItems) item.id!: item
    };

    final selectedDateStr = _selectedDate.toIso8601String().substring(0, 10);
    final entries = diaryProvider.diaryEntries.where((entry) {
      return entry.date == selectedDateStr;
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(5),
      children: [
        OverviewWidget(
          key: const ValueKey('overview_widget'),
          onDateChanged: _onDateChanged,
          initialDate: _selectedDate,
        ),
        ...entries.map((entry) {
          final calorieItem = itemMap[entry.itemId];
          if (calorieItem != null) {
            return OverviewFoodWidget(
              calorieItem: calorieItem,
              diaryEntry: entry,
            );
          } else {
            return const SizedBox.shrink();
          }
        }),
      ],
    );
  }
}
