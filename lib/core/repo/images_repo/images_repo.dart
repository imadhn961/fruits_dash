import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:fruits_dashboard/core/error/failures.dart';

abstract class ImagesRepo {
  Future<Either<Failure, String>> uploadImage(File imagePath);
}
