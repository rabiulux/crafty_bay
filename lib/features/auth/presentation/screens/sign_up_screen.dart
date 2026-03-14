import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../app/extensions/utils_extension.dart';
import '../../../shared/presentation/utils/validators.dart';
import '../../../shared/presentation/widgets/snackbar_message.dart';
import '../../data/models/sign_up_params.dart';
import '../providers/sign_up_provider.dart';
import '../widgets/app_logo.dart';
import 'sign_in_screen.dart';
import 'verify_otp_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  static const String name = '/sign-up';

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _firstNameTEController = TextEditingController();
  final TextEditingController _lastNameTEController = TextEditingController();
  final TextEditingController _phoneTEController = TextEditingController();
  final TextEditingController _cityTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final SignUpProvider _signUpProvider = SignUpProvider();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _signUpProvider,
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  children: [
                    AppLogo(),
                    const SizedBox(height: 24),
                    Text(
                      'Sign up with email',
                      style: context.textTheme.titleLarge,
                    ),
                    Text(
                      'Get Started with your details',
                      style: context.textTheme.bodyLarge?.copyWith(
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 24),
                    TextFormField(
                      controller: _emailTEController,
                      decoration: InputDecoration(hintText: 'Email'),
                      validator: (String? value) =>
                          Validators.validateEmail(value, 'Email is required'),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _firstNameTEController,
                      decoration: InputDecoration(hintText: 'First Name'),
                      validator: (String? value) => Validators.validateText(
                        value,
                        'First Name is required',
                      ),
                    ),

                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _lastNameTEController,
                      decoration: InputDecoration(hintText: 'Last Name'),
                      validator: (String? value) => Validators.validateText(
                        value,
                        'Last Name is required',
                      ),
                    ),

                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _phoneTEController,
                      decoration: InputDecoration(hintText: 'Phone'),
                      validator: (String? value) =>
                          Validators.validateText(value, 'Phone is required'),
                    ),

                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _cityTEController,
                      decoration: InputDecoration(hintText: 'City Name'),
                      validator: (String? value) => Validators.validateText(
                        value,
                        'City name is required',
                      ),
                    ),

                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _passwordTEController,
                      decoration: InputDecoration(hintText: 'Password'),
                      validator: (String? value) => Validators.validateText(
                        value,
                        'Password is required',
                      ),
                    ),

                    const SizedBox(height: 16),

                    Consumer<SignUpProvider>(
                      builder: (context, signUpProvider, _) {
                        if (signUpProvider.signUpInProgress) {
                          return CircularProgressIndicator();
                        }
                        return FilledButton(
                          onPressed: _onTapSigUpButton,
                          child: Text('Sign up'),
                        );
                      },
                    ),

                    const SizedBox(height: 16),
                    TextButton(
                      onPressed: _onTapSigInButton,
                      child: Text('Already have an account? Sign in'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onTapSigUpButton() {
    if (_formKey.currentState!.validate()) {
      _signUp();
    }
    // Navigator.pushNamed(context, VerifyOtpScreen.name);
  }

  Future<void> _signUp() async {
    SignUpParams params = SignUpParams(
      firstName: _firstNameTEController.text.trim(),
      lastName: _lastNameTEController.text.trim(),
      email: _emailTEController.text.trim(),
      phone: _phoneTEController.text.trim(),
      city: _cityTEController.text.trim(),
      password: _passwordTEController.text,
    );
    final bool isSuccess = await _signUpProvider.signUp(params);
    if (isSuccess) {
      Navigator.pushNamed(
        context,
        VerifyOtpScreen.name,
        arguments: _emailTEController.text.trim(),
      );
    } else {
      showSnackBarMessage(context, _signUpProvider.errorMessage!);
    }
  }

  void _onTapSigInButton() {
    Navigator.pushNamed(context, SignInScreen.name);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _emailTEController.dispose();
    _firstNameTEController.dispose();
    _lastNameTEController.dispose();
    _phoneTEController.dispose();
    _cityTEController.dispose();
    _passwordTEController.dispose();
    super.dispose();
  }
}
