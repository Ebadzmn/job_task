import 'package:flutter/material.dart';

class movie_card_widget extends StatelessWidget {
  const movie_card_widget({
    super.key, required this.ImageUrl, required this.Title,
  });
  final String ImageUrl;
  final String Title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 130,
          width: 93,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(ImageUrl, fit:BoxFit.cover,),
          ),
        ),
        const SizedBox(height: 6,),
        SizedBox(
          width: 93,
          child: Text(Title , style: const TextStyle(fontSize: 12 , color: Colors.white, overflow: TextOverflow.ellipsis,),),
        )
      ],
    );
  }
}