import 'package:calorie_app/dto/open_food_facts_dto.dart';
import 'package:flutter/material.dart';

class BarcodeDialog extends StatelessWidget {
  const BarcodeDialog({super.key});

  @override
  Widget build(BuildContext context) {
    OpenFoodFactsDto openFoodFactsDto = OpenFoodFactsDto();

    final future = openFoodFactsDto.getItemByBarcode(3017624010701);
    return FutureBuilder(
      future: future,
      builder: (context, response) {
        if (response.hasData) {
          return Text(response.data!.body);
        }
        return const Text("Loading...");
      },
    );
  }
}
