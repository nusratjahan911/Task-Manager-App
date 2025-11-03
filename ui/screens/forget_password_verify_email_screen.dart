import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager_with_provider/ui/controller/forget_password_verify_email_provider.dart';
import '../widgets/screen_background.dart';
import '../widgets/snack_bar_message.dart';
import 'forget_password_verify_otp_screen.dart';

class ForgetPasswordVarifyEmailScreen extends StatefulWidget {
  const ForgetPasswordVarifyEmailScreen({super.key});
  static const String name = '/forget-password-email';

  @override
  State<ForgetPasswordVarifyEmailScreen> createState() => _ForgetPasswordVarifyEmailScreenState();
}

class _ForgetPasswordVarifyEmailScreenState extends State<ForgetPasswordVarifyEmailScreen> {
  final TextEditingController _emailController = TextEditingController();
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  



  Future<void> _sendVerificationEmail() async{
    final bool isSuccess = await context.read<ForgetPasswordVerifyEmailProvider>().sendVerificationEmail(_emailController.text.trim());

    if(isSuccess){
      showSnackBarMessage(context, "Verification email sent successfully!");
      Navigator.pushNamed(context, ForgetPasswordVarifyOTPScreen.name,arguments: _emailController.text.trim());
    }else{
      showSnackBarMessage(context, context.read<ForgetPasswordVerifyEmailProvider>().errorMessage!);
    }

  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ScreenBackground(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formkey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 48),
                    Text(
                      'Your Email Address',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'A 6 digits verification code(OTP) will be sent to your email address',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.grey
                      ),
                    ),
                    const SizedBox(height: 24),
                    TextFormField(
                      controller: _emailController,
                      decoration: InputDecoration(
                        hintText: 'Email',
                      ),
                    ),
                    const SizedBox(height: 16),
                    Consumer<ForgetPasswordVerifyEmailProvider>(
                      builder: (context, ForgetPasswordVerifyEmailProvider, _) {
                        return Visibility(
                          visible: ForgetPasswordVerifyEmailProvider.verifyEmailInProgress == false,
                          replacement: CircularProgressIndicator(),
                          child: FilledButton(
                            onPressed: _sendVerificationEmail,
                            child: Icon(Icons.arrow_circle_right_outlined),
                          ),
                        );
                      }
                    ),
                    const SizedBox(height: 36),
                    Center(
                      child: RichText(
                          text: TextSpan(
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w600),
                              text: "Already have an account? ",
                              children: [
                                TextSpan(
                                    text: 'Login',
                                    style: TextStyle(color: Colors.green),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = _onTapLoginButton
                                )
                              ])
                      ),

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





  void _onTapLoginButton() {
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }
}

extension on Object? {
  get verifyEmailInProgress => null;
}
