import 'package:coach_app/models/products_model.dart';
import 'package:coach_app/utils/consts.dart';
import 'package:flutter/material.dart';

class Description extends StatelessWidget {
  final ProductsModel product;

  const Description({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: defaultPadding),
      child: Text(
        product.description,
        style: TextStyle(
          height: 1.5,
          color: textColor
        ),
      ),
    );
  }
}