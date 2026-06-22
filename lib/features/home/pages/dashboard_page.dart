import 'package:flutter/material.dart';
import 'package:local_search/core/widgets/custom_padding.dart';
import '../widgets/category_chip.dart';
import '../widgets/custom_profile_header.dart';
import '../widgets/custom_search_field.dart';
import '../widgets/glow_gradient.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const GlowGradient(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              const CustomProfileHeader(),
              CustomSearchField(),
              SizedBox(height: 10),
              CategorySelector(),
              CustomPadding(
                child: Text(
                  'Discovery of the Day',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                ),
              ),

              Container(
                height: 200,
                width: double.maxFinite,
                color: Colors.red,
                decoration: BoxDecoration(color: Colors.grey, border: Border()),
                child: Column(
                  children: [
                    Text(
                      'The Midnight Bean',
                      style: TextStyle(color: Colors.white, fontSize: 30),
                    ),
                  ],
                ),
              ),
             
            ],
          ),
        ],
      ),
    );
  }
}
