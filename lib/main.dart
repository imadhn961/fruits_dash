import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_dashboard/core/helper_function/routes.dart';
import 'package:fruits_dashboard/core/repo/images_repo/images_repo_impl.dart';
import 'package:fruits_dashboard/core/repo/products_repo/products_repo_impl.dart';
import 'package:fruits_dashboard/core/services/FireStore_services.dart';
import 'package:fruits_dashboard/featured/home/presentation/view/home.dart';
import 'package:fruits_dashboard/featured/home/presentation/view_models/add_product_cubit.dart';
import 'package:fruits_dashboard/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddProductCubit(
        ImagesRepoImpl(databaseServices: FireStoreServices()),
        ProductsRepoImpl(databaseServices: FireStoreServices()),
      ),
      child: MaterialApp(
        onGenerateRoute: onGenerateRoute,
        initialRoute: Home.routeName,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
