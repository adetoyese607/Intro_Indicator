// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:intro_indicator/helper/color_sys.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Intro Indicator'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

int currentIndex = 0;
class _MyHomePageState extends State<MyHomePage> {
  
  late PageController _pageController;
   
 
 

  @override 
  void initState() {
   
    _pageController = PageController(
      initialPage: 0
    );
     super.initState();
  }

 @override
  void dispose() {
    _pageController.dispose();
    // TODO: implement dispose
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        actions: [
          Padding(
            padding: EdgeInsetsGeometry.only(right: 20, top: 20),
            child: Text(
              'Skip',
              style: TextStyle(
                color: Colors.black,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          PageView(
            onPageChanged: (int page){
              setState(() {
                currentIndex = page;
              });
            },
            controller: _pageController,
            scrollDirection: Axis.horizontal,
            // controller: ,
            children: [
              IntroductionWidget(
                image: 'assets/image1.png',
                title: 'Bus Location',
                content:
                    'There are all kinds of equipment to build your farm better harvest',
              ),
                IntroductionWidget(
                image: 'assets/imge2.png',
                title: 'Digital Shopping',
                content:
                    'There are all kinds of equipment to build your farm better harvest',
              ),
                IntroductionWidget(
                image: 'assets/image3.png',
                title: 'E-Driving',
                content:
                    'There are all kinds of equipment to build your farm better harvest',
              ),
            ],
          ),
          Container(
            margin: EdgeInsets.only(bottom: 60),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: _buildIndictor() ,
            ),
          )
        ],
      ),
    );
  }
}

class IntroductionWidget extends StatelessWidget {
  const IntroductionWidget({
    super.key,
    required this.image,
    required this.title,
    required this.content,
  });
  final String image;
  final String title;
  final String content;

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.red,
      padding: EdgeInsets.all(50),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(image),

          Text(
            title,
            style: TextStyle(
              color: ColorSys().primary,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20),
          Text(
            content,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: ColorSys().gray,
              fontSize: 20,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );

    
  }
 
}
 Widget _indicator(bool isActive){
    return AnimatedContainer(duration: Duration(milliseconds: 300),
    height: 8,
    width: isActive ? 30:8,
    margin: EdgeInsets.only(right: 5),
    decoration: BoxDecoration(
      color: ColorSys().secondary,
      borderRadius: BorderRadius.circular(5)
    ),
    );
  }

    List<Widget> _buildIndictor(){
    List<Widget> indicators= [];
    for (var i = 0; i <3 ; i++) {
     if (currentIndex == i) {
       indicators.add(_indicator(true));
     } else {
       indicators.add(_indicator(false));
       
     }
  }
  return indicators;
    }

