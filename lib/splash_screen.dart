import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project1/login_page.dart';
import 'package:project1/widgets/logo_text.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    Future.delayed(
      Duration(seconds: 5),
      () => Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage(),)),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height:115,
                ),
                LogoText(),
                SizedBox(height: 20 ,),
                Image.asset("assets/images/vector.png",width: 800,),
                Text("LOREM IPSUM",
                  style: GoogleFonts.inter(
                    fontSize: 24,
                    fontWeight: FontWeight.bold
                  ),
                ),
                SizedBox(height: 10),
                Text("Lorem Ipsum is a dummy text used as placeholder",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.normal,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ),

        Positioned(
          top: 0,
          bottom: 580,
          left: 60,
          child: SvgPicture.asset("assets/images/line.svg"),
        ),
        Positioned(
            top: 0,
            bottom: 280,
            left: 34,
            child: SvgPicture.asset("assets/images/light.svg"),
        ),


        Positioned(
          top: 0,
          bottom: 630,
          left: 120,
          child: SvgPicture.asset("assets/images/line.svg")
        ),
        Positioned(
          top: 0,
          bottom: 365,
          left: 93,
          child: SvgPicture.asset("assets/images/light.svg")
        ),


      ],
    );
  }
}
