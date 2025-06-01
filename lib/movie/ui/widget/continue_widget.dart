import 'package:flutter/material.dart';
import 'package:jobtask/movie/ui/widget/continue_card_widget.dart';

class Continue_widget extends StatelessWidget {
  const Continue_widget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 150,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15 , vertical: 5),
            child:Row(
              children: [
                Continue_card_widget(ImageUrl: 'https://www.heavenofhorror.com/wp-content/uploads/2022/11/wednesday-netflix-review.jpg', Title: 'Wednesday I Season 1 - Episode 1',progress: 0.6,),
                SizedBox(width: 5,),
                Continue_card_widget(ImageUrl: 'https://m.economictimes.com/thumb/msid-109482109,width-1600,height-900,resizemode-4,imgsize-50560/emily-in-paris-season-4.jpg', Title: 'Emily In Paris Season 1 -  Episode 1', progress: 0.8,),
              ],
            )
        ),
      ),
    );
  }
}