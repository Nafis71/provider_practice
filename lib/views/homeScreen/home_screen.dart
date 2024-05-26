import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_practice/provider/count_provider.dart';
import 'package:provider_practice/provider/opacity_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final OpacityProvider opacityProvider;

  @override
  void initState() {
    opacityProvider = Provider.of<OpacityProvider>(context, listen: false);
    super.initState();
  }

  @override
  void dispose() {
    opacityProvider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Counter App"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          Consumer<OpacityProvider>(
            builder: (context, provider, child) => Center(
              child: Slider(
                min: 0,
                max: 1,
                value: provider.opacityValue,
                onChanged: (changedValue) {
                  opacityProvider.setOpacity = changedValue;
                },
              ),
            ),
          ),
          Consumer<OpacityProvider>(
            builder: (context, provider, child) => Row(
              children: [
                Expanded(
                  child: Container(
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.green
                          .withOpacity(provider.opacityValue),
                    ),
                    child: const Center(
                      child: Text("Container 1"),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 100,
                    decoration: BoxDecoration(
                      color:
                          Colors.red.withOpacity(provider.opacityValue),
                    ),
                    child: const Center(
                      child: Text("Container 2"),
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}
