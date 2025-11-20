import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/core/constants/app_texts.dart';
import 'package:food_app/features/auth/bloc/auth_bloc.dart';
import 'package:food_app/features/auth/bloc/auth_event.dart';
import 'package:food_app/features/auth/bloc/auth_state.dart';
import 'package:food_app/features/auth/validations/auth_validations.dart';
import 'package:food_app/screens/forgot_password_screen.dart';
import 'package:food_app/screens/signup_screen.dart';
import 'package:food_app/widgets/alerts/alert.dart';
import 'package:food_app/widgets/auth/forget_remember.dart';
import 'package:food_app/widgets/content/content_button.dart';
import 'package:food_app/widgets/content/content_input.dart';
import 'package:food_app/widgets/text_button/simple_text_button.dart';
import 'package:go_router/go_router.dart';

class FormLogin extends StatefulWidget {
  const FormLogin({super.key});

  @override
  State<FormLogin> createState() => _FormLoginState();
}

class _FormLoginState extends State<FormLogin> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _emailController.text = 'cleison51@hotmail.com';
    _passwordController.text = 'secret@2025';
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _sendingLoginForm() {
    {
      if (_formKey.currentState!.validate()) {
        context.read<AuthBloc>().add(
          LoginSubmitted(
            email: _emailController.text,
            senha: _passwordController.text,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (!state.isAuthenticated && state.errorMessage != null) {
          Alert.error(context, state.errorMessage!);
        }

        if (state.isAuthenticated) {
          context.go('/home');
        }
      },
      builder: (context, state) {
        return Form(
          key: _formKey,
          child: Column(
            children: [
              ContentInput(
                label: 'EMAIL',
                controller: _emailController,
                validator: (value) => email(value),
              ),
              const SizedBox(height: 20),
              ContentInput(
                label: 'SENHA',
                controller: _passwordController,
                isSecret: true,
                validator: (value) => senha(value),
              ),
              const SizedBox(height: 20),
              ForgetRemember(
                onForgotPassword: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const ForgotPasswordScreen(),
                    ),
                  );
                },
                onRememberChanged: () {
                  // Handle remember me action
                },
              ),
              const SizedBox(height: 20),
              ContentButton(
                title: 'Log In',
                isLoading: state.isLoading,
                onPressed: () => _sendingLoginForm(),
              ),
              const SizedBox(height: 20),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const Text(
                    "Ainda não possui uma conta?",
                    style: AppTexts.regular16,
                  ),
                  SimpleTextButton(
                    title: 'Cadastre-se',
                    onPressed:
                        () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => SignupScreen(),
                          ),
                        ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
