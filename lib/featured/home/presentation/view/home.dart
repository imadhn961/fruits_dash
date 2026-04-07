import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_dashboard/featured/home/presentation/view/widgets/dashboard_view.dart';
import 'package:fruits_dashboard/featured/home/presentation/view_models/add_product_cubit.dart';
import 'package:fruits_dashboard/featured/home/presentation/view_models/add_products_state.dart';

class Home extends StatelessWidget {
  const Home({super.key});
  static const String routeName = "home";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F5F7),
      body: BlocConsumer<AddProductCubit, AddProductState>(
        listener: (context, state) {
          if (state is AddProductsFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.errorMessage)));
          } else if (state is AddProductsSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Product added successfully!')),
            );
          }
        },
        builder: (context, state) => DashboardView(),
      ),
    );
  }
}
