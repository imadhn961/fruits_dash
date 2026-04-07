import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_dashboard/core/widgets/custom_button.dart';
import 'package:fruits_dashboard/featured/home/domain/entities/add_product_entity.dart';
import 'package:fruits_dashboard/featured/home/domain/entities/review_models.dart';
import 'package:fruits_dashboard/featured/home/presentation/view/widgets/Custome_image_container.dart';
import 'package:fruits_dashboard/featured/home/presentation/view/widgets/custom_textfield.dart';
import 'package:fruits_dashboard/featured/home/presentation/view_models/add_product_cubit.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  late String name, code;
  late double price;
  late String description;
  File? imageFile;
  late int expiredMonth, calories, unitAmount;
  late bool organic = false;
  late bool isFeatured = true;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Form(
          key: formKey,
          autovalidateMode: autovalidateMode,
          child: Column(
            children: [
              SizedBox(height: 30),
              CustomTextFormField(
                hintText: "Product Name",
                textInputType: TextInputType.text,
                onFieldSubmitted: (value) {
                  name = value!;
                },
                maxLines: 1,
              ),
              const SizedBox(height: 20),
              CustomTextFormField(
                hintText: "Product Price",
                textInputType: TextInputType.number,
                onFieldSubmitted: (value) {
                  price = double.parse(value!);
                },
                maxLines: 1,
              ),
              const SizedBox(height: 20),
              CustomTextFormField(
                hintText: "Product Code",
                textInputType: TextInputType.number,
                onFieldSubmitted: (value) {
                  code = value!.toLowerCase();
                },
                maxLines: 1,
              ),
              const SizedBox(height: 20),
              CustomTextFormField(
                hintText: "Product Description",
                textInputType: TextInputType.text,
                onFieldSubmitted: (value) {
                  description = value!;
                },
                maxLines: 4,
              ),
              const SizedBox(height: 20),

              CustomTextFormField(
                hintText: "Expired Month",
                textInputType: TextInputType.number,
                onFieldSubmitted: (value) {
                  expiredMonth = int.parse(value!);
                },
                maxLines: 1,
              ),
              const SizedBox(height: 20),
              CustomTextFormField(
                hintText: "Calories",
                textInputType: TextInputType.number,
                onFieldSubmitted: (value) {
                  calories = int.parse(value!);
                },
                maxLines: 1,
              ),
              const SizedBox(height: 20),
              CustomTextFormField(
                hintText: "Unit Amount",
                textInputType: TextInputType.number,
                onFieldSubmitted: (value) {
                  unitAmount = int.parse(value!);
                },
                maxLines: 1,
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Checkbox(
                    value: organic,
                    onChanged: (value) {
                      setState(() {
                        organic = value!;
                      });
                    },
                  ),
                  const Text("Is Organic"),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Checkbox(
                    value: isFeatured,
                    onChanged: (value) {
                      setState(() {
                        isFeatured = value!;
                      });
                    },
                  ),
                  const Text("Is Featured"),
                ],
              ),
              const SizedBox(height: 20),
              CustomImageContainer(
                onImageSelected: (value) {
                  imageFile = value;
                },
              ),
              const SizedBox(height: 20),
              CustomButton(
                onPressed: () {
                  if (imageFile != null) {
                    if (formKey.currentState!.validate()) {
                      formKey.currentState!.save();
                      // Perform your action with the collected data
                      // print("Name: $name");
                      // print("Price: $price");
                      // print("Code: $code");
                      // print("Description: $description");
                      // print("Image Path: ${imageFile!.path}");
                      AddProductEntity newProduct = AddProductEntity(
                        name: name,
                        reviews: [
                          ReviewModel(
                            name: "John Doe",
                            image: "https://example.com/john_doe.jpg",
                            ratting: 4.5,
                            date: DateTime.now().toString(),
                            reviewDescription: "Great product!",
                          ),
                          ReviewModel(
                            name: "Jane Smith",
                            image: "https://example.com/jane_smith.jpg",
                            ratting: 4.0,
                            date: DateTime.now().toString(),
                            reviewDescription: "Good value for money.",
                          ),
                        ],
                        code: code,
                        price: price,
                        description: description,
                        imageFile: imageFile,
                        isFeatured: isFeatured,
                        expiredMonth: expiredMonth,
                        calories: calories,
                        unitAmount: unitAmount,
                        isOrganic: organic,
                      );
                      context.read<AddProductCubit>().addProduct(newProduct);
                    } else {
                      setState(() {
                        autovalidateMode = AutovalidateMode.always;
                      });
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Please select an image")),
                    );
                  }
                },
                text: "Add Data",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
