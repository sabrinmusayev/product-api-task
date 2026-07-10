import 'package:flutter/material.dart';
import 'package:product_api/core/router/pager.dart';
import 'core/constants/app_colors.dart'; 

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Product API Task',
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background, 
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: Pager.products,
    );
  }
}
