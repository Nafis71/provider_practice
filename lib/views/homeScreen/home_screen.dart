import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_practice/provider/count_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final CountProvider countProvider;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    countProvider = Provider.of<CountProvider>(context,listen: false);
    Timer.periodic(const Duration(seconds: 1), (timer){
      countProvider.setCount();
    });
  }

  @override
  Widget build(BuildContext context) {
    print("build");
    return Scaffold(
      appBar: AppBar(
        title: const Text("Counter App"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          Center(
            child: Consumer<CountProvider>(builder: (context, value, child){
              print("build only text");
              return Text(value.count.toString(),style: const TextStyle(
                  fontSize: 25
              ),);
            },)
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: () {
        countProvider.setCount();
      },
        child: const Icon(Icons.add),
      ),
    );
  }
}
