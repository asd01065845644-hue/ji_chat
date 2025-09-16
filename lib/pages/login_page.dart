import 'package:chat_app/constans.dart';
import 'package:chat_app/helper/show_snak_bar.dart';
import 'package:chat_app/pages/chat_page.dart';
import 'package:chat_app/pages/register_page.dart';
import 'package:chat_app/widget/custom_button.dart';
import 'package:chat_app/widget/custom_text_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:flutter_animate/flutter_animate.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  static String id = 'LoginPage';

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String? email;
  String? password;
  bool isLoading = false;
  final GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        backgroundColor: kPraimaryColor,
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    // Logo
                    Image.asset('assets/images/logoo.png')
                        .animate()
                        .fadeIn(duration: 500.ms)
                        .slideY(begin: -0.2, end: 0, duration: 500.ms),

                    const SizedBox(height: 16),

                    // App Title
                    const Text(
                      'JI Chat',
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Bungee',
                        color: Color(0xFFD3DAD9),
                      ),
                    ).animate()
                     .fadeIn(delay: 300.ms, duration: 500.ms)
                     .slideY(begin: -0.2, end: 0, delay: 300.ms, duration: 500.ms),

                    const SizedBox(height: 20),

                    // Login Text
                    Row(
                      children: const [
                        SizedBox(width: 3),
                        Text(
                          'Login',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFFD3DAD9),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ).animate()
                     .fadeIn(delay: 500.ms, duration: 500.ms)
                     .slideX(begin: -0.3, end: 0, delay: 500.ms, duration: 500.ms),

                    const SizedBox(height: 14),

                    // Email Field
                    CustomFormTextField(
                      onChanged: (data) => email = data,
                      hintText: 'Email',
                    ).animate()
                     .fadeIn(delay: 700.ms, duration: 500.ms)
                     .slideX(begin: -0.3, end: 0, delay: 700.ms, duration: 500.ms),

                    const SizedBox(height: 14),

                    // Password Field
                    CustomFormTextField(
                      obscureText: true,
                      onChanged: (data) => password = data,
                      hintText: 'Password',
                    ).animate()
                     .fadeIn(delay: 900.ms, duration: 500.ms)
                     .slideX(begin: -0.3, end: 0, delay: 900.ms, duration: 500.ms),

                    const SizedBox(height: 14),

                    // Login Button
                    CustomButton(
                      text: 'Login',
                      onTap: loginTapped,
                    ).animate()
                     .fadeIn(delay: 1100.ms, duration: 500.ms)
                     .scale(delay: 1100.ms, duration: 500.ms),

                    const SizedBox(height: 14),

                    // Register link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Don't have an account?",
                            style: TextStyle(color: Color(0xFFD3DAD9))),
                        const SizedBox(width: 5),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, RegisterPage.id);
                          },
                          child: const Text(
                            'Register Now',
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ).animate()
                     .fadeIn(delay: 1300.ms, duration: 500.ms)
                     .slideY(begin: 0.2, end: 0, delay: 1300.ms, duration: 500.ms),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void loginTapped() async {
    if (!formKey.currentState!.validate()) {
      showSnackBar(context, 'Please enter required data');
      return;
    }

    setState(() => isLoading = true);

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email!,
        password: password!,
      );
      showSnackBar(context, 'You are logged in successfully');
      Navigator.pushNamed(context, ChatPage.id, arguments: email);
    } on FirebaseAuthException catch (ex) {
      if (ex.code == 'user-not-found') {
        showSnackBar(context, 'No user found for this email');
      } else if (ex.code == 'wrong-password') {
        showSnackBar(context, 'Wrong password, try again');
      } else {
        showSnackBar(context, 'Error: ${ex.code}');
      }
    } catch (ex) {
      showSnackBar(context, 'There was an error');
    }

    setState(() => isLoading = false);
  }
}
