import 'dart:async';

import 'package:flutter/material.dart';
import 'package:rive/rive.dart';
// import "dart:async"; // No se estaba usando en tu lógica
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

// Cambié el nombre a 'RatingScreen' para mayor claridad,
// pero puedes dejarlo como 'LoginScreen' si lo prefieres.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  StateMachineController? controller;
  SMIBool? isChecking;
  SMIBool? isHandsUp;
  SMITrigger? trigSuccess;
  SMITrigger? trigFail;
  SMINumber? numLook;

  final FocusNode passFocus = FocusNode();
  Timer? _typingDebounce;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(title: const Text("Rating System")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              RatingBar.builder(
                initialRating: 3,
                minRating: 1,
                itemCount: 5,
                itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                itemBuilder: (context, _) =>
                    const Icon(Icons.star, color: Colors.amber),
                onRatingUpdate: (rating) {
                  isChecking?.change(false);
                  isHandsUp?.change(false);

                  if (rating <= 2) {
                    trigFail?.fire();
                  } else if (rating >= 4) {
                    trigSuccess?.fire();
                  }
                },
              ),
              const SizedBox(height: 10),

              SizedBox(
                width: size.width,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Dont have an account?"),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        "Register",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    // --- Tu método dispose ---
    passFocus.dispose();
    _typingDebounce?.cancel();
    controller?.dispose();
    super.dispose();
  }
}
