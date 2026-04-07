import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../utils/app_images.dart';
import '../utils/app_text_styles.dart';

class CustomFruitsWdiget extends StatelessWidget {
  const CustomFruitsWdiget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: ShapeDecoration(
        color: const Color(0xFFF3F5F7),
        // color: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(4),
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(child: Image.asset(Assets.imagesWatermelonTest)),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("بطيخ", style: TextStyles.bold13),
                          const SizedBox(height: 4),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: "20جنية",
                                    style: TextStyles.bold13.copyWith(
                                      color: const Color(0xFFF4A91F),
                                    ),
                                  ),
                                  TextSpan(
                                    text: "/",
                                    style: TextStyles.bold13.copyWith(
                                      color: const Color(0xFFF4A91F),
                                    ),
                                  ),
                                  TextSpan(
                                    text: "الكيلو",
                                    style: TextStyles.regular13.copyWith(
                                      color: const Color(0xFFF4A91F),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.add, color: Colors.white),
                            style: TextButton.styleFrom(
                              shape: const OvalBorder(),
                              backgroundColor: const Color(0xFF1B5E37),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: IconButton(
              icon: const Icon(Icons.favorite_border),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }
}
