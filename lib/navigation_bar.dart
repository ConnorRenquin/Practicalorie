import 'package:calorie_app/models/page_model.dart';
import 'package:calorie_app/dialogs/calorie_item_dialog.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomNavigationBar extends StatelessWidget {
  const CustomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final pageModel = Provider.of<PageModel>(context);
    return BottomAppBar(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(
            icon: Icon(Icons.food_bank_rounded),
            onPressed: () {
              pageModel.getPage(pageModel.pantryPage);
            },
          ),
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => CalorieDialogWidget(),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.home),
            onPressed: () {
              pageModel.getPage(pageModel.overviewPage);
            },
          ),
        ],
      ),
    );
  }
}
