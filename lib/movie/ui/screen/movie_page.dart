import 'package:flutter/material.dart';
import 'package:jobtask/movie/ui/widget/continue_widget.dart';
import 'package:jobtask/movie/ui/widget/movie_card_widget.dart';
import 'package:jobtask/movie/ui/widget/recomend_card.dart';
import 'package:jobtask/movie/ui/widget/scroll_category.dart';
import 'package:jobtask/movie/ui/widget/search_widget.dart';
import 'package:jobtask/movie/ui/widget/slider.dart';
import 'package:jobtask/movie/ui/widget/tranding_card.dart';

class MoviePage extends StatefulWidget {
  const MoviePage({super.key});

  @override
  State<MoviePage> createState() => _MoviePageState();
}

class _MoviePageState extends State<MoviePage> {

  final List<String> image = [
    'https://wpcdn.us-east-1.vip.tn-cloud.net/www.wbbjtv.com/content/uploads/2023/10/q/t/sight-the-movie-poster-horizontal.jpg',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS_p2wwUMhPtnScrgxHCwGQvZjj33UXf90AOQ&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTn8f3cKFThjuWsd0re0RhUMOvx1h4abkr3NA&s'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: buildAppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            search_widget(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text('Category' , style: TextStyle(
                    color: Colors.white,
                    fontSize: 18
                  ),),
                  ElevatedButton(onPressed: () {},style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent
                  ), child: Text('See More' , style: TextStyle(
                    fontSize: 14,
                    color: Colors.white
                  ),))
                ],
              ),
            ),
            scroll_category_widget(),
            CarouselSlider(images: image),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text('Trending Movies' , style: TextStyle(
                      color: Colors.white,
                      fontSize: 18
                  ),),
                  ElevatedButton(onPressed: () {},style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent
                  ), child: Text('See More' , style: TextStyle(
                      fontSize: 14,
                      color: Colors.white
                  ),))
                ],
              ),
            ),
            tranding_card_widget(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text('continue watching' , style: TextStyle(
                      color: Colors.white,
                      fontSize: 18
                  ),),
                  ElevatedButton(onPressed: () {},style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent
                  ), child: Text('See More' , style: TextStyle(
                      fontSize: 14,
                      color: Colors.white
                  ),))
                ],
              ),
            ),
            Continue_widget(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text('Recommended For You' , style: TextStyle(
                      color: Colors.white,
                      fontSize: 18
                  ),),
                  ElevatedButton(onPressed: () {},style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent
                  ), child: Text('See More' , style: TextStyle(
                      fontSize: 14,
                      color: Colors.white
                  ),))
                ],
              ),
            ),
            RecommendCard_widget()
        
        
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.transparent, // Background color of the bar
            borderRadius: BorderRadius.circular(50), // Rounded corners
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(50), // Ensures children respect rounding
            child: BottomNavigationBar(
              currentIndex: 0,
              backgroundColor: Color(0xff171B24),
              selectedItemColor: Colors.red,
              unselectedItemColor: Colors.grey,
              showUnselectedLabels: false,
              type: BottomNavigationBarType.fixed,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.movie_outlined),
                  label: 'Movie',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.download_outlined),
                  label: 'Download',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_outlined),
                  label: 'Profile',
                ),
              ],
            ),
          ),
        ),
      ),

    );
  }




  AppBar buildAppBar() {
    return AppBar(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Hello Rafsan' , style: TextStyle(
                  fontFamily: 'Akatab',
                  color: Colors.grey,
                  fontSize: 23,
                  fontWeight: FontWeight.bold
              ),),
              Text('Lets watch today',style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 14,
                  color: Colors.grey
              ),),
            ],
          ),
          Container(
            height: 50,
            width: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.pinkAccent,
                  spreadRadius: 0.5,
                  blurRadius: 80,
                ),
              ],
            ),
            child: Container(
              height: 5,
              width: 5,
              padding: EdgeInsets.all(1),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: SweepGradient(
                  colors: [
                    Colors.cyanAccent,
                    Colors.redAccent,
                    Colors.cyanAccent,
                  ],
                ),
              ),
              child: Center(
                child: Container(
                  padding: EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black,
                  ),
                  child: CircleAvatar(
                    radius: 25,
                    backgroundImage: AssetImage('assets/images/profile.jpg'),
                  ),
                ),
              ),
            ),
          )

        ],
      ),
      backgroundColor: Color(0xFF11161F),
    );
  }
}





