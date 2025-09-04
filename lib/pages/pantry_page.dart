import 'package:calorie_app/dialogs/calorie_item_dialog.dart';
import 'package:calorie_app/objects/calorie_item.dart';
import 'package:calorie_app/providers/calorie_items_provider.dart';
import 'package:calorie_app/widgets/overview_widget.dart';
import 'package:calorie_app/widgets/pantry_food_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PantryPage extends StatefulWidget {
  const PantryPage({super.key});

  @override
  State<PantryPage> createState() => _PantryPageState();
}

class _PantryPageState extends State<PantryPage> {
  bool _initialized = false;
  DateTime _selectedDate = DateTime.now();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      Provider.of<CalorieItemsProvider>(context, listen: false).loadData();
      _initialized = true;
    }
  }

  void _onDateChanged(DateTime date) {
    setState(() {
      _selectedDate = date;
    });
  }

  Widget createList(String title, List<CalorieItem> calorieItems) {
    return Expanded(
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              if (title.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(5),
                  children: [
                    ...calorieItems.map(
                      (calorieItem) => PantryFoodWidget(
                        calorieItem: calorieItem,
                        diaryDate: _selectedDate,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    CalorieItemsProvider calorieItemsProvider =
        Provider.of<CalorieItemsProvider>(context);
    return Column(
      children: [
        OverviewWidget(
          key: const ValueKey('pantry_overview_widget'),
          onDateChanged: _onDateChanged,
          initialDate: _selectedDate,
        ),
        Expanded(
          child: Column(
            children: [createList("Items", calorieItemsProvider.calorieItems)],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              OutlinedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => const CalorieItemDialog(),
                  );
                },
                icon: const Icon(Icons.add),
                label: const Text("New"),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
