import 'package:calorie_app/dto/open_food_facts_dto.dart';
import 'package:calorie_app/objects/calorie_item.dart';
import 'package:calorie_app/providers/calorie_items_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:convert';

class BarcodeDialog extends StatefulWidget {
  const BarcodeDialog({super.key});

  @override
  State<BarcodeDialog> createState() => _BarcodeDialogState();
}

class _BarcodeDialogState extends State<BarcodeDialog> {
  String? _barcode;
  String? _status;
  CalorieItem? _item;
  final TextEditingController _controller = TextEditingController();

  Future<void> _handleBarcode(String barcode) async {
    setState(() {
      _barcode = barcode;
      _status = "Searching local database...";
      _item = null;
    });

    final itemsProvider = Provider.of<CalorieItemsProvider>(context, listen: false);
    await itemsProvider.loadData();
    CalorieItem? localItem;
    for (final item in itemsProvider.calorieItems) {
      if (item.barcode == barcode) {
        localItem = item;
        break;
      }
    }

    if (localItem != null) {
      setState(() {
        _item = localItem;
        _status = "Found in local database!";
      });
      return;
    }

    setState(() {
      _status = "Fetching from Open Food Facts...";
    });

    final openFoodFactsDto = OpenFoodFactsDto();
    final response = await openFoodFactsDto.getItemByBarcode(int.parse(barcode));
    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final newItem = CalorieItem.fromOpenFoodFactsJson(jsonData);
      await itemsProvider.addCalorieItem(newItem);
      setState(() {
        _item = newItem;
        _status = "Added from Open Food Facts!";
      });
    } else {
      setState(() {
        _status = "Item not found in Open Food Facts.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: SizedBox(
        width: 350,
        height: 300,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_barcode == null) ...[
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  controller: _controller,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Enter barcode number",
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  final barcode = _controller.text.trim();
                  if (barcode.isNotEmpty) {
                    _handleBarcode(barcode);
                  }
                },
                child: const Text("Search"),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text("Cancel"),
              ),
            ],
            if (_barcode != null) ...[
              Text("Barcode: $_barcode"),
              if (_status != null) Text(_status!),
              if (_item != null)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Text(_item!.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                      if (_item!.thumbnailUrl != null)
                        Image.network(_item!.thumbnailUrl!, width: 100, height: 100),
                      Text("Calories: ${_item!.calories} kcal"),
                      if (_item!.carbs != null) Text("Carbs: ${_item!.carbs}g"),
                      if (_item!.protein != null) Text("Protein: ${_item!.protein}g"),
                      if (_item!.fat != null) Text("Fat: ${_item!.fat}g"),
                    ],
                  ),
                ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text("Close"),
              ),
            ],
          ],
        ),
      ),
    );
  }
}