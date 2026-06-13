import 'package:flutter/material.dart';

import '../core/assets/fonts.dart';

class LoveTab extends StatelessWidget{
  static const String routeName = 'search';
  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          body: Form(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 30),
              child: Column(
                children: [
                  TextFormField(
                    controller: searchController,
                   // validator: validator,
                    style: AppFonts.purpleBold20.copyWith(fontSize: 14),
                    cursorColor: Theme.of(context).primaryColor,
                    autofocus: false,
                    decoration: InputDecoration(
                        hintText: 'Search for Event',
                        hintStyle: AppFonts.purpleBold20.copyWith(fontSize: 14),
                        prefixIcon: Icon(
                          Icons.search,
                          color: Theme.of(context).primaryColor,
                          size: 20,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(
                            width: 5,
                            color: Colors.orangeAccent,
                          ),
                        )
                    ),
                  )
                ],
              ),
            ),
          ),
        )
    );
  }
}