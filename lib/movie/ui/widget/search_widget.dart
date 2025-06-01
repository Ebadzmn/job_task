import 'package:flutter/material.dart';

class search_widget extends StatelessWidget {
  const search_widget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 350,
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 2),
      decoration: BoxDecoration(
          color: const Color(0xFF11161F),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
              color: Colors.grey,
              width: 1
          )
      ),
      child: const TextField(
        decoration: InputDecoration(
            hintText: 'Search',
            border: InputBorder.none,
            suffixIcon: Icon(Icons.search)
        ),
      ),
    );
  }
}