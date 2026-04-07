import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:fruits_dashboard/core/error/failures.dart';
import 'package:fruits_dashboard/core/repo/images_repo/images_repo.dart';
import 'package:fruits_dashboard/core/services/DataBase_Services.dart';

class ImagesRepoImpl extends ImagesRepo {
  final DatabaseServices databaseServices;
  ImagesRepoImpl({required this.databaseServices});
  @override
  Future<Either<Failure, String>> uploadImage(File imagePath) async {
    try {
      final result = await databaseServices.addImaget(
        imagePath,
        'products_images',
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
