import 'package:calorie_app/dialogs/calorie_item_dialog.dart';
import 'package:calorie_app/models/custom_calorie_items_model.dart';
import 'package:calorie_app/objects/calorie_item.dart';
import 'package:calorie_app/widgets/food_widget.dart';
import 'package:calorie_app/widgets/overview_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PantryPage extends StatelessWidget {
  const PantryPage({super.key});

  Widget createList(String title, List<CalorieItem> calorieItems) {
    return Expanded(
      child: Card(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(5),
                children: [
                  ...(calorieItems).map(
                    (calorieItem) => FoodWidget(calorieItem: calorieItem),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final CustomCalorieItemsModel customCalorieItemsModel =
        Provider.of<CustomCalorieItemsModel>(context);

    customCalorieItemsModel.loadData();

    return Column(
      children: [
        OverviewWidget(),
        Expanded(
          child: Column(
            children: [
              createList(
                "Consumption",
                customCalorieItemsModel.customCalorieItems[CalorieItemType
                        .consumption] ??
                    [],
              ),
              createList(
                "Expenditure",
                customCalorieItemsModel.customCalorieItems[CalorieItemType
                        .expenditure] ??
                    [],
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsetsGeometry.all(10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              OutlinedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => CalorieItemDialog(),
                  );
                },
                icon: Icon(Icons.add),
                label: Text("New"),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
