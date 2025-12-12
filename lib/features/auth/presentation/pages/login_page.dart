import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scoring_game/features/auth/presentation/auth_cubit.dart';
import 'package:scoring_game/utils.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoggingIn = false;
  bool passwordObscure = true;

  @override
  void initState() {
    super.initState();
    context.read<AuthCubit>().loadSession();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> login() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    setState(() {
      isLoggingIn = true;
    });

    try {
      await context.read<AuthCubit>().login(
            emailController.text.trim(),
            passwordController.text,
          );
    } catch (e) {
      _showSnack(e.toString());
    } finally {
      if (mounted) {
        setState(() {
          isLoggingIn = false;
        });
      }
    }
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        state.maybeWhen(
          authenticated: (_) => context.go('/campaigns'),
          error: (message) => _showSnack(message),
          orElse: () {},
        );
      },
      child: Scaffold(
        body: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColor.primaryColor,
                    AppColor.surface,
                    AppColor.secondaryColor,
                  ],
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Container(
                  width: 400,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColor.surface.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.35),
                        blurRadius: 18,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          alignment: Alignment.center,
                          child: Image.asset(
                            "assets/new_logo.png",
                            height: 85,
                            width: 185,
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(height: 8),
                        BlocBuilder<AuthCubit, AuthState>(
                          builder: (context, state) {
                            final isLoading = state.maybeWhen(
                              loading: () => true,
                              orElse: () => false,
                            );
                            if (isLoading) {
                              return const Column(
                                children: [
                                  SizedBox(height: 20),
                                  CupertinoActivityIndicator(
                                    color: AppColor.secondaryColor,
                                    radius: 16,
                                  ),
                                  SizedBox(height: 20),
                                  Text(
                                    "Loading...",
                                    style: TextStyle(
                                      fontStyle: FontStyle.italic,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              );
                            }
                            return Form(
                              key: _formKey,
                              child: Column(
                                children: [
                                  const Text(
                                    "Jury Login",
                                    style: TextStyle(
                                      color: AppColor.secondaryColor,
                                      fontSize: 26,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  const SizedBox(height: 20),
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: AppColor.accentTeal,
                                        width: 1.2,
                                      ),
                                      color:
                                          Colors.white.withValues(alpha: 0.05),
                                    ),
                                    child: TextFormField(
                                      style:
                                          const TextStyle(color: Colors.white),
                                      controller: emailController,
                                      keyboardType: TextInputType.emailAddress,
                                      textInputAction: TextInputAction.next,
                                      decoration: const InputDecoration(
                                        prefixIcon: Icon(Icons.email,
                                            color: Colors.white),
                                        hintText: 'Email',
                                        hintStyle:
                                            TextStyle(color: Colors.white),
                                        contentPadding:
                                            EdgeInsets.symmetric(vertical: 14),
                                        border: InputBorder.none,
                                        enabledBorder: InputBorder.none,
                                        focusedBorder: InputBorder.none,
                                      ),
                                      validator: (value) {
                                        if (value == null ||
                                            value.trim().isEmpty) {
                                          return "Email is required";
                                        }
                                        final emailPattern = RegExp(
                                            r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
                                        if (!emailPattern
                                            .hasMatch(value.trim())) {
                                          return "Enter a valid email";
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: AppColor.accentTeal,
                                        width: 1.2,
                                      ),
                                      color:
                                          Colors.white.withValues(alpha: 0.05),
                                    ),
                                    child: TextFormField(
                                      style:
                                          const TextStyle(color: Colors.white),
                                      controller: passwordController,
                                      obscureText: passwordObscure,
                                      decoration: InputDecoration(
                                        prefixIcon: const Icon(Icons.lock,
                                            color: Colors.white),
                                        hintText: 'Password',
                                        suffixIcon: IconButton(
                                          onPressed: () {
                                            setState(() {
                                              passwordObscure =
                                                  !passwordObscure;
                                            });
                                          },
                                          icon: Icon(
                                            passwordObscure
                                                ? Icons.visibility_off
                                                : Icons.visibility,
                                            color: AppColor.secondaryColor,
                                          ),
                                        ),
                                        hintStyle: const TextStyle(
                                            color: Colors.white),
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                                vertical: 14),
                                        border: InputBorder.none,
                                        enabledBorder: InputBorder.none,
                                        focusedBorder: InputBorder.none,
                                      ),
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return "Password is required";
                                        }
                                        if (value.length < 6) {
                                          return "Password must be at least 6 characters";
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  GestureDetector(
                                    onTap: !isLoggingIn ? login : null,
                                    child: Container(
                                      height: 58,
                                      width: 220,
                                      decoration: BoxDecoration(
                                        color: AppColor.secondaryColor,
                                        borderRadius: BorderRadius.circular(18),
                                        boxShadow: [
                                          BoxShadow(
                                            color: AppColor.secondaryColor
                                                .withValues(alpha: 0.35),
                                            blurRadius: 14,
                                            offset: const Offset(0, 8),
                                          ),
                                        ],
                                      ),
                                      child: Center(
                                        child: !isLoggingIn
                                            ? const Text(
                                                'Login',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              )
                                            : const CupertinoActivityIndicator(
                                                color: Colors.white,
                                              ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
