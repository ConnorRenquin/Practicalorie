import 'package:calorie_app/models/calorie_diary_model.dart';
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

  @override
  Widget build(BuildContext context) {
    final CalorieDiaryModel calorieDiaryModel = Provider.of<CalorieDiaryModel>(
      context,
    );

    double progressBarProgress =
        calorieDiaryModel.caloriesEaten / calorieDiaryModel.dailyCalorieGoal;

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
                value: progressBarProgress,
              ),
              const SizedBox(height: 30),
              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text("Goal: ${calorieDiaryModel.dailyCalorieGoal}"),
                      Text("Remaining: ${calorieDiaryModel.getCaloriesSum()}"),
                      Text("Current: ${calorieDiaryModel.remainingCalories}"),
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
