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
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: SizedBox(
        width: 350,
        height: 340,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (_barcode == null) ...[
                Text("Enter Barcode", style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 16),
                TextField(
                  controller: _controller,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Barcode number",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.qr_code),
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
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
                Text("Barcode: $_barcode", style: Theme.of(context).textTheme.titleMedium),
                if (_status != null) Text(_status!),
                if (_item != null)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Card(
                      elevation: 1,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            Text(_item!.name, style: Theme.of(context).textTheme.titleMedium),
                            if (_item!.thumbnailUrl != null)
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(_item!.thumbnailUrl!, width: 100, height: 100),
                              ),
                            Text("Calories: ${_item!.calories} kcal"),
                            if (_item!.carbs != null) Text("Carbs: ${_item!.carbs}g"),
                            if (_item!.protein != null) Text("Protein: ${_item!.protein}g"),
                            if (_item!.fat != null) Text("Fat: ${_item!.fat}g"),
                          ],
                        ),
                      ),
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
      ),
    );
  }
}