import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_colors.dart';
import '../../../../app/extensions/utils_extension.dart';
import '../../../shared/presentation/screens/main_nav_holder_screen.dart';
import '../../../shared/presentation/widgets/center_circular_progress.dart';
import '../../../shared/presentation/widgets/snackbar_message.dart';
import '../providers/timer_provider.dart';
import '../providers/verify_otp_provider.dart';
import '../widgets/app_logo.dart';
import 'sign_in_screen.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key, required this.email});

  static const String name = '/verify-otp';
  final String email;

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final TextEditingController _otpTEController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TimerProvider _timerProvider = TimerProvider();

  final VerifyOtpProvider _verifyOtpProvider = VerifyOtpProvider();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _timerProvider.startTimer(30);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _verifyOtpProvider,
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
                      'Enter your OTP code',
                      style: context.textTheme.titleLarge,
                    ),
                    Text(
                      'Verify your otp that has been sent to your email',
                      textAlign: .center,
                      style: context.textTheme.bodyLarge?.copyWith(
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 24),

                    PinCodeTextField(
                      length: 4,
                      obscureText: false,
                      animationType: AnimationType.fade,
                      pinTheme: PinTheme(
                        shape: PinCodeFieldShape.box,
                        borderRadius: BorderRadius.circular(5),
                        fieldHeight: 50,
                        fieldWidth: 40,
                        selectedFillColor: Colors.white,
                        activeFillColor: Colors.white,
                        inactiveFillColor: Colors.white,
                      ),
                      validator: (String? value) {
                        if (value == null || value.length < 4) {
                          return 'please enter your otp';
                        }
                      },
                      animationDuration: Duration(milliseconds: 300),
                      // backgroundColor: Colors.blue.shade50,
                      enableActiveFill: true,
                      // errorAnimationController: errorController,
                      controller: _otpTEController,
                      onCompleted: (v) {
                        print("Completed");
                      },
                      // onChanged: (value) {
                      //   print(value);
                      //   setState(() {
                      //     currentText = value;
                      //   });
                      // },
                      appContext: context,
                      beforeTextPaste: (text) {
                        print("Allowing to paste $text");
                        //if you return true then it will show the paste confirmation dialog. Otherwise if false, then nothing will happen.
                        //but you can show anything you want here, like your pop up saying wrong paste format or etc
                        return true;
                      },
                    ),

                    const SizedBox(height: 16),

                    Consumer<VerifyOtpProvider>(
                      builder: (context, _, __) {
                        if (_verifyOtpProvider.verifyOtpInProgress) {
                          return CenterCircularProgress();
                        }
                        return FilledButton(
                          onPressed: _onTapVerifyOtpButton,
                          child: Text('Verify OTP'),
                        );
                      },
                    ),

                    const SizedBox(height: 16),

                    ChangeNotifierProvider.value(
                      value: _timerProvider,
                      child: Consumer<TimerProvider>(
                        builder: (context, timerProvider, _) {
                          return Row(
                            mainAxisAlignment: .center,
                            children: [
                              if (timerProvider.isRunning)
                                Text(
                                  'Resend OTP after ${timerProvider.remainingSeconds}s',
                                ),
                              TextButton(
                                onPressed: _onTapResendOtpButton,
                                child: Text(
                                  'Resend',
                                  style: TextStyle(
                                    color: timerProvider.isRunning
                                        ? Colors.grey
                                        : AppColors.themeColor,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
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

  Future<void> _onTapVerifyOtpButton() async {
    if (_formKey.currentState!.validate()) {
      final bool isSuccess = await _verifyOtpProvider.verifyOtp(
        email: widget.email,
        otp: _otpTEController.text,
      );
      if (isSuccess) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          MainNavHolderScreen.name,
          (_) => false,
        );
      } else {
        showSnackBarMessage(context, _verifyOtpProvider.errorMessage!);
      }
    }
  }

  void _onTapResendOtpButton() {
    if (_timerProvider.isRunning) return;
    _timerProvider.startTimer(60);
  }

  void _onTapSigInButton() {
    Navigator.pushNamed(context, SignInScreen.name);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _otpTEController.dispose();
    _timerProvider.dispose();
    super.dispose();
  }
}
