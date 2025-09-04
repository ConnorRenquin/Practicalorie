import 'package:calorie_app/dialogs/barcode_dialog.dart';
import 'package:calorie_app/models/page_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomNavigationBar extends StatelessWidget {
  const CustomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final pageModel = Provider.of<PageModel>(context);
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: pageModel.currentPage == pageModel.pantryPage
          ? 0
          : pageModel.currentPage == pageModel.overviewPage
              ? 2
              : 1,
      onTap: (index) {
        if (index == 0) {
          pageModel.getPage(pageModel.pantryPage);
        } else if (index == 1) {
          showDialog(
            context: context,
            builder: (context) => const BarcodeDialog(),
          );
        } else if (index == 2) {
          pageModel.getPage(pageModel.overviewPage);
        }
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.food_bank_rounded),
          label: 'Pantry',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.add),
          label: 'Add',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Overview',
        ),
      ],
    );
  }
}
