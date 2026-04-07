import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:fruits_dashboard/core/error/failures.dart';
import 'package:fruits_dashboard/core/repo/images_repo/images_repo_impl.dart';
import 'package:fruits_dashboard/core/repo/products_repo/product_repo.dart';
import 'package:fruits_dashboard/core/repo/products_repo/products_repo_impl.dart';
import 'package:fruits_dashboard/featured/home/domain/entities/add_product_entity.dart';
import 'add_products_state.dart';

class AddProductCubit extends Cubit<AddProductState> {
  AddProductCubit(this.imagesRepo, this.productsRepo)
    : super(AddProductStateInitial());
  ProductsRepoImpl productsRepo;
  ImagesRepoImpl imagesRepo;

  Future<void> addProduct(AddProductEntity productEntity) async {
    emit(AddProductsLoading());
    var imageFile = await imagesRepo.uploadImage(productEntity.imageFile!);
    log('image upload result: $imageFile');
    imageFile.fold(
      (failure) {
        emit(AddProductsFailure(failure.toString()));
        log('Image upload failed: ${failure.toString()}');
      },
      (imageUrl) async {
        try {
          productEntity.imageUrl = imageUrl;
          log(
            'Product entity after setting imageUrl: ${productEntity.toJson()}',
          );
          var result = await productsRepo.addProduct(productEntity);
          result.fold(
            (failure) => emit(AddProductsFailure(failure.toString())),
            (result) {
              emit(AddProductsSuccess());
            },
          );
        } catch (e) {
          emit(AddProductsFailure(e.toString()));
        }
      },
    );
  }
}
