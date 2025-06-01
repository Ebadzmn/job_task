import 'package:flutter/material.dart';
import 'package:jobtask/movie/ui/widget/movie_card_widget.dart';

class tranding_card_widget extends StatelessWidget {
  const tranding_card_widget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 180,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 25,vertical: 5),
            child:Row(
              children: [
                movie_card_widget(ImageUrl: 'https://m.media-amazon.com/images/M/MV5BOTAxNDBlN2QtZDllNS00MDFjLTgwZDgtYzY2MzIzNjI4YmMxXkEyXkFqcGc@._V1_.jpg', Title: 'Yes I Do',),
                SizedBox(width: 40,),
                movie_card_widget(ImageUrl: 'https://upload.wikimedia.org/wikipedia/en/f/f7/Inside_Out_2_poster.jpg',Title: 'Inside Out 2'),
                SizedBox(width: 40,),
                movie_card_widget(ImageUrl: 'https://m.media-amazon.com/images/M/MV5BZDMyYWU4NzItZDY0MC00ODE2LTkyYTMtMzNkNDdmYmFhZDg0XkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg', Title: 'Venom'),
                SizedBox(width: 40,),
                movie_card_widget(ImageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQOlyggKSf1GKvw27skrpmYlcba68acmPnweg&s', Title: 'Sonic 3'),
                SizedBox(width: 40,),
                movie_card_widget(ImageUrl: 'https://image.tmdb.org/t/p/original/yFHHfHcUgGAxziP1C3lLt0q2T4s.jpg', Title: 'MineCraft'),
              ],
            )
        ),
      ),
    );
  }
}