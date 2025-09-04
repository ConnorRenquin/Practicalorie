import 'package:flutter/foundation.dart';

class CalorieItem {
  final int? id;
  final String name;
  final int calories;
  final String? date;
  final String? createdAt;

  // Open Food Facts fields
  final String? brand;
  final String? categories;
  final String? quantity;
  final String? barcode;
  final String? thumbnailUrl;

  // Nutrition facts (per 100g)
  final double? carbs;
  final double? protein;
  final double? fat;
  final double? saturatedFat;
  final double? sugars;
  final double? salt;

  CalorieItem({
    this.id,
    required this.name,
    required this.calories,
    this.date,
    this.createdAt,
    this.brand,
    this.categories,
    this.quantity,
    this.barcode,
    this.thumbnailUrl,
    this.carbs,
    this.protein,
    this.fat,
    this.saturatedFat,
    this.sugars,
    this.salt,
  });

  factory CalorieItem.fromMap(Map<String, dynamic> map) {
    return CalorieItem(
      id: map['id'] as int?,
      name: map['name'] as String,
      calories: map['calories'] as int,
      date: map['date'] as String?,
      createdAt: map['created_at'] as String?,
      brand: map['brand'] as String?,
      categories: map['categories'] as String?,
      quantity: map['quantity'] as String?,
      barcode: map['barcode'] as String?,
      thumbnailUrl: map['thumbnail_url'] as String?,
      carbs: (map['carbs'] as num?)?.toDouble(),
      protein: (map['protein'] as num?)?.toDouble(),
      fat: (map['fat'] as num?)?.toDouble(),
      saturatedFat: (map['saturated_fat'] as num?)?.toDouble(),
      sugars: (map['sugars'] as num?)?.toDouble(),
      salt: (map['salt'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'calories': calories,
      'date': date,
      'created_at': createdAt,
      'brand': brand,
      'categories': categories,
      'quantity': quantity,
      'barcode': barcode,
      'thumbnail_url': thumbnailUrl,
      'carbs': carbs,
      'protein': protein,
      'fat': fat,
      'saturated_fat': saturatedFat,
      'sugars': sugars,
      'salt': salt,
    };
  }

  /// Factory for Open Food Facts JSON
  factory CalorieItem.fromOpenFoodFactsJson(Map<String, dynamic> json) {
    final product = json['product'] ?? {};
    final nutriments = product['nutriments'] ?? {};
    return CalorieItem(
      name: product['product_name'] ?? '',
      calories: (nutriments['energy-kcal_100g'] as num?)?.toInt() ?? 0,
      brand: product['brands'] as String?,
      categories: product['categories'] as String?,
      quantity: product['quantity'] as String?,
      barcode: product['code'] as String?,
      thumbnailUrl: product['image_thumb_url'] as String? ??
          product['image_front_thumb_url'] as String?,
      carbs: (nutriments['carbohydrates_100g'] as num?)?.toDouble(),
      protein: (nutriments['proteins_100g'] as num?)?.toDouble(),
      fat: (nutriments['fat_100g'] as num?)?.toDouble(),
      saturatedFat: (nutriments['saturated-fat_100g'] as num?)?.toDouble(),
      sugars: (nutriments['sugars_100g'] as num?)?.toDouble(),
      salt: (nutriments['salt_100g'] as num?)?.toDouble(),
      // date, createdAt, id are not present in OFF JSON
    );
  }
}
