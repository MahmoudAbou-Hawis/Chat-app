import 'package:chat/Presentation/authCubit/authCubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void showAuthBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (ctx) {
      final emailController = TextEditingController();
      final passwordController = TextEditingController();
      final firstNameController = TextEditingController();
      final lastNameController = TextEditingController();
      bool isSignUp = false; // toggle between Sign In / Sign Up

      return StatefulBuilder(builder: (ctx, setState) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isSignUp ? "Sign Up" : "Sign In",
                style: const TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // First Name & Last Name fields only for Sign Up
              if (isSignUp) ...[
                TextField(
                  controller: firstNameController,
                  decoration: const InputDecoration(
                    labelText: "First Name",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: lastNameController,
                  decoration: const InputDecoration(
                    labelText: "Last Name",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
              ],

              // Email & Password
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              // Sign In / Sign Up button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    final email = emailController.text.trim();
                    final password = passwordController.text.trim();
                    final firstName = firstNameController.text.trim();
                    final lastName = lastNameController.text.trim();

                    if (email.isEmpty || password.isEmpty ||
                        (isSignUp && (firstName.isEmpty || lastName.isEmpty))) {
                      // you can also show a snackbar for missing fields
                      return;
                    }

                    if (isSignUp) {
                      // call your signup method and save extra fields
                      await context.read<Authcubit>().signUp(
                        firstName,
                         lastName,
                        email,
                        password
                      );
                    } else {
                      await context.read<Authcubit>().signIn(email, password);
                    }

                    Navigator.pop(ctx);
                  },
                  child: Text(isSignUp ? "Sign Up" : "Sign In"),
                ),
              ),

              TextButton(
                onPressed: () {
                  setState(() {
                    isSignUp = !isSignUp;
                  });
                },
                child: Text(isSignUp
                    ? "Already have an account? Sign In"
                    : "Don't have an account? Sign Up"),
              ),
            ],
          ),
        );
      });
    },
  );
}