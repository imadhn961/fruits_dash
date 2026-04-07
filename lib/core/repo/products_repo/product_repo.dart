import 'package:dartz/dartz.dart';
import 'package:fruits_dashboard/core/error/failures.dart';
import 'package:fruits_dashboard/featured/home/domain/entities/add_product_entity.dart';

abstract class ProductRepo {
  Future<void> addProduct(AddProductEntity product);
}
