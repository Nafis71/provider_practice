import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_practice/provider/dropdown_provider.dart';

class DropdownScreen extends StatefulWidget {
  const DropdownScreen({super.key});

  @override
  State<DropdownScreen> createState() => _DropdownScreenState();
}

class _DropdownScreenState extends State<DropdownScreen> {
  final List<String> _list = [
    'Developer',
    'Designer',
    'Consultant',
    'Student',
  ];
  late final DropdownProvider dropdownProvider;

  @override
  void initState() {
    dropdownProvider = Provider.of<DropdownProvider>(context,listen: false);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dropdown Menu"),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CustomDropdown(
            items: _list,
            onChanged: (value) {
              dropdownProvider.setSelectedValue = value.toString();
            },
            hintText: "Select a job role",
            initialItem: null,
            decoration: CustomDropdownDecoration(
              closedBorderRadius: BorderRadius.circular(10.00),
              expandedBorderRadius: BorderRadius.circular(10.00)
            ),
          ),
          const SizedBox(height: 20,),
          Center(
            child: Consumer<DropdownProvider>(builder: (context,provider,child){
              if(provider.selectedValue != null){
                return Text(provider.selectedValue.toString());
              }
              return const SizedBox.shrink();
            }),
          )
        ],
      ),
    );
  }
}
