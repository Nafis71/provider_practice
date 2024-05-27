import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_practice/provider/count_provider.dart';
import 'package:provider_practice/provider/dropdown_provider.dart';
import 'package:provider_practice/provider/favourite_provider.dart';
import 'package:provider_practice/provider/opacity_provider.dart';
import 'package:provider_practice/views/dropdownScreen/dropdown_screen.dart';
import 'package:provider_practice/views/favouriteScreen/favourite_screen.dart';
import 'package:provider_practice/views/homeScreen/home_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CountProvider()),
        ChangeNotifierProvider(create: (context) => OpacityProvider()),
        ChangeNotifierProvider(create: (context) => FavouriteProvider()),
        ChangeNotifierProvider(create: (context) => DropdownProvider()),
      ],
      child: MaterialApp(
        home: const DropdownScreen(),
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.red)

        ),
      ),
    );
  }
}
