import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_practice/provider/favourite_provider.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    print("rebuilding");
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Favourite App",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: 100,
              itemBuilder: (context, index) {
                return Consumer<FavouriteProvider>(builder: (context, provider,child) => Material(
                  color: Colors.white,
                  child: ListTile(
                    onTap: (){
                      if(!provider.getSelectedItem.contains(index)){
                        provider.setItem = index;
                        print(provider.getSelectedItem);
                      } else {
                        provider.removeItem(index);
                      }
                      provider.selectedItem = index+1;
                    },
                    title: Text("Item ${index + 1}"),
                    subtitle: Text(provider.selectedItem.toString()),
                    trailing: (provider.getSelectedItem.contains(index)) ? const Icon(Icons.favorite) : const Icon(Icons.favorite_outline),
                  ),
                ));
              },
            ),
          ),
        ],
      ),
    );
  }
}
