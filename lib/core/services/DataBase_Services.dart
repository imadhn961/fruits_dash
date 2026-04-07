import 'dart:io';

import 'package:fruits_dashboard/featured/home/domain/entities/add_product_entity.dart';

abstract class DatabaseServices {
  Future<void> addProduct({
    required String path,
    required Map<String, dynamic> data,
    String? docID,
  });
  Future<String> addImaget(File image, String pathe);
}
