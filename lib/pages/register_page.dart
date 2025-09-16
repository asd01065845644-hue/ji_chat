import 'package:chat_app/constans.dart';
import 'package:chat_app/helper/show_snak_bar.dart';
import 'package:chat_app/pages/chat_page.dart';
import 'package:chat_app/widget/custom_button.dart';
import 'package:chat_app/widget/custom_text_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:flutter_animate/flutter_animate.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  static String id = 'RegisterPage';

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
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
                        .slideY(begin: -0.2, end: 0),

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
                     .slideY(begin: -0.2, end: 0, delay: 300.ms),

                    const SizedBox(height: 20),

                    // Register Text
                    Row(
                      children: const [
                        SizedBox(width: 3),
                        Text(
                          'Register',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFFD3DAD9),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ).animate()
                     .fadeIn(delay: 500.ms, duration: 500.ms)
                     .slideX(begin: -0.3, end: 0, delay: 500.ms),

                    const SizedBox(height: 14),

                    // Email Field
                    CustomFormTextField(
                      onChanged: (data) => email = data,
                      hintText: 'Email',
                    ).animate()
                     .fadeIn(delay: 700.ms, duration: 500.ms)
                     .slideX(begin: -0.3, end: 0, delay: 700.ms),

                    const SizedBox(height: 14),

                    // Password Field
                    CustomFormTextField(
                      onChanged: (data) => password = data,
                      hintText: 'Password',
                    ).animate()
                     .fadeIn(delay: 900.ms, duration: 500.ms)
                     .slideX(begin: -0.3, end: 0, delay: 900.ms),

                    const SizedBox(height: 14),

                    // Register Button
                    CustomButton(
                      text: 'Register',
                      onTap: registerTapped,
                    ).animate()
                     .fadeIn(delay: 1100.ms, duration: 500.ms)
                     .scale(delay: 1100.ms, duration: 500.ms),

                    const SizedBox(height: 14),

                    // Login link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Already have an account?",
                         style: TextStyle(color: Color(0xFFD3DAD9))),
                        const SizedBox(width: 5),
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: const Text(
                            'Login',
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      ],
                    ).animate()
                     .fadeIn(delay: 1300.ms, duration: 500.ms)
                     .slideY(begin: 0.2, end: 0, delay: 1300.ms),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void registerTapped() async {
    if (!formKey.currentState!.validate()) {
      showSnackBar(context, 'Please enter required data');
      return;
    }

    setState(() => isLoading = true);

    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email!,
        password: password!,
      );
      showSnackBar(context, 'You are registered successfully',
      );
      Navigator.pushNamed(context, ChatPage.id);
    } on FirebaseAuthException catch (ex) {
      if (ex.code == 'weak-password') {
        showSnackBar(context, 'Weak password');
      } else if (ex.code == 'email-already-in-use') {
        showSnackBar(context, 'Email already in use');
      } else {
        showSnackBar(context, 'Error: ${ex.code}');
      }
    } catch (ex) {
      showSnackBar(context, 'There was an error');
    }

    setState(() => isLoading = false);
  }
}
