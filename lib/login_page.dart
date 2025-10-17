import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:project1/register_page.dart';
import 'package:project1/widgets/custom_button.dart';
import 'package:project1/widgets/custom_text_field.dart';
import 'package:project1/widgets/logo_text.dart';
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController userName =TextEditingController();
    return Stack(
      children: [
        Scaffold(
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 160,),
                Center(child: LogoText()),
                Text("Welcome back!",
                  style: GoogleFonts.inter(
                      fontSize: 24,
                      fontWeight: FontWeight.bold
                  ),
                ),
                SizedBox(height: 13),
                Text("Log in to existing LOGO account",
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.normal
                  ),
                ),
                SizedBox(height: 50),
                CustomTextField(
                  controller: userName,
                  hint: "Username",
                  icon: Icons.person_outline,
                ),
                SizedBox(height: 20),
                CustomTextField(
                  controller: userName,
                  hint: "Password",
                  icon: Icons.lock_outline,
                ),
                SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text("Forgot Password?",
                    style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.normal
                    ),
                  ),
                ),
                SizedBox(height: 70),
                CustomButton(nameButton: "LOG IN"),
                SizedBox(height: 20),
                Text("Or Sign In with",
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.normal,
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Ionicons.logo_facebook,color: Colors.blue.shade900,size: 30,),
                    SizedBox(width: 20),
                    Icon(Ionicons.logo_google,color: Colors.red.shade700,size: 30,),
                    SizedBox(width: 20),
                    Icon(Ionicons.logo_apple,size: 30,),
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don’t have an account?",
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.normal,
                        fontSize: 14,
                      ),
                    ),
                    TextButton(
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterPage(),)),
                      child: Text("Sign Up",
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.black
                        ),
                      ),
                    ),

                  ],
                )
              ],
            ),
          ),
        ),
        Positioned(
          left: 40,
          child: SvgPicture.asset("assets/images/box1.svg"),
        ),
        Positioned(
          right: 120,
          child: SvgPicture.asset("assets/images/box2.svg"),
        ),

      ],
    );
  }
}
