import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project1/login_page.dart';
import 'package:project1/widgets/custom_button.dart';
import 'package:project1/widgets/custom_text_field.dart';
class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});
  @override
  Widget build(BuildContext context) {
    TextEditingController userName = TextEditingController();

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal:  20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 140),
              Text("Let’s Get Started!",
                style: GoogleFonts.roboto(
                    fontSize: 24,
                    fontWeight: FontWeight.bold
                ),
              ),
              SizedBox(height: 5),
              Text("Create an account on MNZL to get all features",
                style: GoogleFonts.roboto(
                    fontSize: 14,
                    fontWeight: FontWeight.normal
                ),
              ),
              SizedBox(height: 25),

              CustomTextField(
                controller: userName,
                hint: "First Name",
                icon: Icons.person_outline,
              ),
              SizedBox(height: 25),

              CustomTextField(
                controller: userName,
                hint: "Last Name",
                icon: Icons.person_outline,
              ),
              SizedBox(height: 25),

              CustomTextField(
                controller: userName,
                hint: "User Name",
                icon: Icons.person_outline,
              ),
              SizedBox(height: 25),

              CustomTextField(
                controller: userName,
                hint: "Email",
                icon: Icons.email_outlined,
              ),
              SizedBox(height: 25),

              CustomTextField(
                controller: userName,
                hint: "Password",
                icon: Icons.lock_outline,
              ),
              SizedBox(height: 25),

              CustomTextField(
                controller: userName,
                hint: "Confirm Password",
                icon: Icons.lock_outline,
              ),
              SizedBox(height: 25),

              CustomButton(nameButton: "CREATE"),
              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account?",
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.normal,
                      fontSize: 14,
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage(),)),
                    child: Text(style: GoogleFonts.inter(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.black
                      ),
                      "Login here",
                    ),
                  ),

                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
