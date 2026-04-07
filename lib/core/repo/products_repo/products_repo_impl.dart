import 'dart:convert';
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:fruits_dashboard/core/error/failures.dart';
import 'package:fruits_dashboard/core/repo/products_repo/product_repo.dart';
import 'package:fruits_dashboard/core/services/DataBase_Services.dart';
import 'package:fruits_dashboard/featured/home/domain/entities/add_product_entity.dart';

class ProductsRepoImpl extends ProductRepo {
  final DatabaseServices databaseServices;
  ProductsRepoImpl({required this.databaseServices});
  @override
  Future<Either<Failure, void>> addProduct(AddProductEntity product) async {
    try {
      // Simulate adding product to a database
      await databaseServices.addProduct(
        path: 'addProducts',
        data: product.toJson(),
      );
      return Right(null);
    } catch (e) {
      log('Error adding product: ${e.toString()}');
      return Left(ServerFailure(e.toString())); // Indicating failure
    }
  }
}
