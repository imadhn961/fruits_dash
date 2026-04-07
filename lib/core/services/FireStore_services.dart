import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:fruits_dashboard/core/services/DataBase_Services.dart';
import 'package:fruits_dashboard/featured/home/domain/entities/add_product_entity.dart';
import 'package:path/path.dart' as p;

class FireStoreServices implements DatabaseServices {
  final storageRef = FirebaseStorage.instance.ref();
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  @override
  Future<String> addImaget(File image, String pathe) async {
    try {
      String fileName = p.basename(image.path);
      String filePath = p.extension(image.path);
      var imageref = storageRef.child('$pathe/$fileName.$filePath');
      await imageref.putFile(image);
      return imageref.getDownloadURL();
    } catch (e) {
      log("add Image Error ${e.toString()}");
      rethrow;
    }
  }

  @override
  Future<void> addProduct({
    required String path,
    required Map<String, dynamic> data,
    String? docID,
  }) async {
    try {
      if (docID != null && docID.isNotEmpty) {
        await firestore.collection(path).doc(docID).set(data);
      } else {
        await firestore.collection(path).add(data);
      }
    } catch (e) {
      log("add User Error ${e.toString()}");
    }
  }
}
