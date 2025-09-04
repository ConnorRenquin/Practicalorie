import 'package:calorie_app/providers/calorie_diary_provider.dart';
import 'package:calorie_app/providers/calorie_items_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OverviewWidget extends StatefulWidget {
  final DateTime? initialDate;
  final ValueChanged<DateTime>? onDateChanged;

  const OverviewWidget({super.key, this.initialDate, this.onDateChanged});

  @override
  State<OverviewWidget> createState() => _OverviewWidgetState();
}

class _OverviewWidgetState extends State<OverviewWidget> {
  late DateTime selectedDate;
  static const String _prefsKey = 'overview_selected_date';

  @override
  void initState() {
    super.initState();
    // Always initialize to a valid value
    selectedDate = widget.initialDate ?? DateTime.now();
    _loadSelectedDate();
  }

  Future<void> _loadSelectedDate() async {
    final prefs = await SharedPreferences.getInstance();
    final dateString = prefs.getString(_prefsKey);
    if (dateString != null) {
      setState(() {
        selectedDate = DateTime.parse(dateString);
      });
      widget.onDateChanged?.call(selectedDate);
    }
  }

  Future<void> _saveSelectedDate(DateTime date) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, date.toIso8601String());
  }

  Future<void> _pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
      await _saveSelectedDate(selectedDate);
      widget.onDateChanged?.call(selectedDate);
    }
  }

  void _changeDate(int days) async {
    setState(() {
      selectedDate = selectedDate.add(Duration(days: days));
    });
    await _saveSelectedDate(selectedDate);
    widget.onDateChanged?.call(selectedDate);
  }

  int _getDailyGoal(BuildContext context) {
    // You can fetch this from user_settings DAO if needed, here we use a default value
    return 2000;
  }

  int _getCaloriesEaten(BuildContext context) {
    final diaryProvider = Provider.of<CalorieDiaryProvider>(context);
    final itemsProvider = Provider.of<CalorieItemsProvider>(context, listen: false);

    final Map<int, int> itemCalories = {
      for (var item in itemsProvider.calorieItems) item.id!: item.calories
    };

    final selectedDateStr = selectedDate.toIso8601String().substring(0, 10);
    final entries = diaryProvider.diaryEntries.where((entry) => entry.date == selectedDateStr);

    int total = 0;
    for (var entry in entries) {
      final calories = itemCalories[entry.itemId];
      if (calories != null) total += calories;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final dailyGoal = _getDailyGoal(context);
    final caloriesEaten = _getCaloriesEaten(context);
    final remainingCalories = dailyGoal - caloriesEaten;
    final progressBarProgress = dailyGoal > 0 ? caloriesEaten / dailyGoal : 0.0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () => _changeDate(-1),
                    icon: const Icon(Icons.arrow_back_sharp),
                  ),
                  InkWell(
                    onTap: () => _pickDate(context),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(
                        '${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => _changeDate(1),
                    icon: const Icon(Icons.arrow_forward_sharp),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              LinearProgressIndicator(
                minHeight: 30,
                borderRadius: BorderRadiusDirectional.circular(20),
                value: progressBarProgress.clamp(0.0, 1.0),
                backgroundColor: Colors.grey.shade300,
                color: progressBarProgress < 1.0 ? Colors.green : Colors.red,
              ),
              const SizedBox(height: 30),
              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text("Goal: $dailyGoal"),
                      Text("Eaten: $caloriesEaten"),
                      Text("Remaining: $remainingCalories"),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
