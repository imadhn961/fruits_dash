import 'dart:io';

import 'package:fruits_dashboard/featured/home/domain/entities/review_models.dart';

class AddProductEntity {
  final String name;
  final String code;
  final double price;
  final String description;
  final File? imageFile;
  final bool isFeatured;
  String? imageUrl;
  final int expiredMonth;
  final bool isOrganic;
  final int calories;
  final int unitAmount;
  final num avgRating = 0;
  final num ratingCount = 0;
  final List<ReviewModel> reviews;

  AddProductEntity({
    required this.name,
    required this.code,
    required this.price,
    required this.description,
    required this.imageFile,
    required this.isFeatured,
    this.imageUrl,
    this.isOrganic = false,
    required this.expiredMonth,
    required this.calories,
    required this.unitAmount,
    required this.reviews,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'code': code,
      'price': price,
      'description': description,
      'isFeatured': isFeatured,
      'imageUrl': imageUrl,
      'expiredMonth': expiredMonth,
      'isOrganic': isOrganic,
      'calories': calories,
      'unitAmount': unitAmount,
      'avgRating': avgRating,
      'ratingCount': ratingCount,
      'reviews': reviews.map((review) => review.toJson()).toList(),
    };
  }
}
