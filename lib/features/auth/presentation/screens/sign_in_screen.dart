import 'package:crafty_bay/app/network_caller_setup.dart';
import 'package:crafty_bay/features/auth/presentation/providers/sign_in_provider.dart';
import 'package:crafty_bay/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:crafty_bay/features/shared/presentation/screens/main_nav_holder_screen.dart';
import 'package:crafty_bay/features/shared/presentation/widgets/snackbar_message.dart';
import 'package:flutter/material.dart';

import 'package:crafty_bay/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:provider/provider.dart';
import '../../../../app/extensions/utils_extension.dart';
import '../../../shared/presentation/utils/validators.dart';
import '../widgets/app_logo.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  static const String name = '/sign-in';

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final SignInProvider _signInProvider = SignInProvider();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _signInProvider,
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
                    SizedBox(height: 24,),
                    AppLogo(),
                    const SizedBox(height: 24),
                    Text(
                      'Welcome Back',
                      style: context.textTheme.titleLarge,
                    ),
                    Text(
                      'Singn in with your email and password',
                      style: context.textTheme.bodyLarge?.copyWith(
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 24),
                    TextFormField(
                      decoration: InputDecoration(hintText: 'Email'),
                      validator: (String? value) =>
                          Validators.validateEmail(value, 'Email is required'),
                    ),
      
                    const SizedBox(height: 8),
                    TextFormField(
                      decoration: InputDecoration(hintText: 'Password'),
                      validator: (String? value) =>
                          Validators.validateText(value, 'Password is required'),
                    ),
      
                    const SizedBox(height: 16),

                    Consumer<SignInProvider>(
                        builder: (context, _,_){
                          if(_signInProvider.signInProgress){
                            return const Center(child: CircularProgressIndicator(),);
                          }
                      return FilledButton(
                        onPressed: _onTapSigInButton,
                        child: Text('Sign in'),
                      );
                    }),
      

      
                    const SizedBox(height: 16),
                    TextButton(
                      onPressed: _onTapSigUpButton,
                      child: Text("Don't have an account? Sign Up"),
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

  void _onTapSigInButton() async {
    if(_formKey.currentState!.validate()){
      final bool isSuccess = await _signInProvider.signIn(
        email: _emailTEController.text.trim(),
        password: _passwordTEController.text
      );
      if(isSuccess){
        //Navigate to home screen
        Navigator.pushNamedAndRemoveUntil(context, MainNavHolderScreen.name, (_) => false);
      }else{
        showSnackBarMessage(context, _signInProvider.errorMessage!);
      }
    }
    getNetworkCaller().getRequest('url');
  }

  void _onTapSigUpButton() {
    Navigator.pushNamed(context, SignUpScreen.name);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _emailTEController.dispose();
    _passwordTEController.dispose();
    super.dispose();

  }
}
