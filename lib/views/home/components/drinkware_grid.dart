import 'package:coach_app/data/products_data.dart';
import 'package:coach_app/utils/consts.dart';
import 'package:coach_app/views/home/components/items_card.dart';
import 'package:flutter/material.dart';


class Bagsgrid extends StatelessWidget {
  const Bagsgrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: defaultPadding),
      child: GridView.builder(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: defaultPadding,
          crossAxisSpacing: defaultPadding,
          childAspectRatio: 0.75
        ),
        itemCount: products.length,
        itemBuilder: (context, index) => ItemsCard(
          product: products[index],
          press: () => Navigator.pushNamed(
            context,
            '/detail',
            arguments: products[index]
          ),
        )),
      );
  }
}