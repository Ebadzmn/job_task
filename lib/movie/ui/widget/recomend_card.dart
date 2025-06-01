import 'package:flutter/material.dart';
import 'package:jobtask/movie/ui/widget/movie_card_widget.dart';

class RecommendCard_widget extends StatelessWidget {
  const RecommendCard_widget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 190,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 25 , vertical: 5),
            child:Row(
              children: [
                movie_card_widget(ImageUrl: 'https://upload.wikimedia.org/wikipedia/en/5/58/Ra.Oneposter.jpg', Title: 'RA One',),
                SizedBox(width: 40,),
                movie_card_widget(ImageUrl: 'https://m.media-amazon.com/images/M/MV5BMTllNTRlYWMtOWNiNi00NzZlLTlkNDYtYjEwNGU0OWE2NmE5XkEyXkFqcGc@._V1_.jpg',Title: 'Sunita'),
                SizedBox(width: 40,),
                movie_card_widget(ImageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSOorOWX_VVKCKPxFGJKflWHn-XiIRtpoPE7A&s', Title: 'Race 3'),
                SizedBox(width: 40,),
                movie_card_widget(ImageUrl: 'https://mir-s3-cdn-cf.behance.net/project_modules/max_1200/b6d509132263793.61a5d71c7a012.jpg', Title: 'Antim'),
                SizedBox(width: 40,),
                movie_card_widget(ImageUrl: 'https://www.tribuneindia.com/sortd-service/imaginary/v22-01/jpg/large/high?url=dGhldHJpYnVuZS1zb3J0ZC1wcm8tcHJvZC1zb3J0ZC9tZWRpYTViMjIyNmQwLTRlNWItMTFlZi1hNTk0LTViNDVkNTZmYzdhMi5qcGc=', Title: 'Tiger 3'),
              ],
            )
        ),
      ),
    );
  }
}