import 'package:flutter/material.dart';

class CustomSearchBar extends StatelessWidget {
  TextEditingController search;
  final Function(String) onSearch;

  CustomSearchBar({ super.key,required this.search,required this.onSearch,});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 350,
      height: 42,

      child: TextField(
       onChanged: onSearch,
        controller: search,
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,

          hintText: "Channels",
          hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF8A9A9D),
          ),

          prefixIcon: Padding(
            padding: const EdgeInsets.all(10),
            child: Image.asset(
              "assets/images/searchicon.png",
              width: 18,
              height: 18,
            ),
          ),

          prefixIconConstraints: const BoxConstraints(
            minWidth: 40,
            minHeight: 38,
          ),

          contentPadding: const EdgeInsets.symmetric(
            vertical: 0,
            horizontal: 10,
          ),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide.none,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide.none,
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
