import 'package:blogger_app/core/common/widgets/loader.dart';
import 'package:blogger_app/core/theme/app_pallete.dart';
import 'package:blogger_app/core/utils/show_scanckbar.dart';
import 'package:blogger_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:blogger_app/features/auth/presentation/pages/sign_up_page.dart';
import 'package:blogger_app/features/auth/presentation/widgets/auth_field.dart';
import 'package:blogger_app/features/auth/presentation/widgets/auth_gradient_button.dart';
import 'package:blogger_app/features/blog/presentation/pages/blog_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  static route() => MaterialPageRoute(builder: (context) => LoginPage());

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthFailure) {
              showSnackBar(context, state.message);
            } else if (state is AuthSuccess) {
              Navigator.pushAndRemoveUntil(
                context,
                BlogPage.route(),
                (route) => false,
              );
            }
          },
          builder: (context, state) {
            if (state is AuthLoading) {
              return const Loader();
            }
            return Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // sign up text
                  const Text(
                    'Sign in.',
                    style: TextStyle(fontSize: 52, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 48),

                  // email field
                  AuthField(hintText: 'Email', controller: _emailController),
                  const SizedBox(height: 16),

                  // password field
                  AuthField(
                    hintText: 'Password',
                    controller: _passwordController,
                    isObscure: true,
                  ),
                  const SizedBox(height: 20),

                  // sign up button
                  AuthGradientButton(
                    text: 'Sign In',
                    onTap: () {
                      if (formKey.currentState!.validate()) {
                        context.read<AuthBloc>().add(
                          AuthLogin(
                            email: _emailController.text.trim(),
                            password: _passwordController.text.trim(),
                          ),
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 20),

                  GestureDetector(
                    onTap: () {
                      Navigator.push(context, SignUpPage.route());
                    },
                    child: RichText(
                      text: TextSpan(
                        text: 'Don\'t have an account? ',
                        style: Theme.of(context).textTheme.titleMedium,
                        children: [
                          TextSpan(
                            text: 'Sign Up',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  color: AppPallete.gradient2,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
