import 'package:coach_app/utils/consts.dart';
import 'package:coach_app/views/home/components/app_bar.dart';
import 'package:coach_app/views/home/components/balance_card.dart';
import 'package:coach_app/views/home/components/bottom_nav_bar.dart';
import 'package:coach_app/views/home/components/categories.dart';
import 'package:coach_app/views/home/components/drinkware_grid.dart';
import 'package:flutter/material.dart';



class CatalogueScreen extends StatefulWidget {
  
  const CatalogueScreen({super.key});

  @override
  State<CatalogueScreen> createState() => _CatalogueScreenState();
}

class _CatalogueScreenState extends State<CatalogueScreen> {
  int _selectedIndex = 0;

  final List<Widget> _widgetOptions = [
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _selectedIndex == 0 ? CatalogueAppBar() : null,
      body: _selectedIndex == 0 
          ? SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BalanceCard(),
                SizedBox(height: 15),
                Categories(),
                SizedBox(height: 15),
                Padding(
                  padding: EdgeInsets.all(defaultPadding),
                  child: Text(
                    "Bags",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: textColor
                    ),
                  ),
                ),
                Bagsgrid()
              ],
            ),
          ) 
        : _widgetOptions[_selectedIndex - 1], // karena tab ke-0 adalah katalog screen
        bottomNavigationBar: BottomNavBar(selectedIndex: _selectedIndex, onItemTapped: _onItemTapped),
    );
  }
}

// test