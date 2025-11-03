import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager_with_provider/ui/controller/reset_password_provider.dart';
import '../widgets/screen_background.dart';
import '../widgets/snack_bar_message.dart';
import 'login_screen.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  static const String name = '/reset-password';

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();


  late String _email;
  late String _otp;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final arg = ModalRoute.of(context)!.settings.arguments as Map;
    _email = arg?['email'] ?? '';
    _otp = arg?['otp'] ?? '';
  }





  Future<void> _resetPassword()async{
   bool isSuccess = await context.read<ResetPasswordProvider>().resetPassword(
       _email,
       _otp,
       _passwordController.text.trim(),
       _confirmPasswordController.text.trim());

    if (isSuccess){
      showSnackBarMessage(context, 'Password reset successfully!');
      Navigator.pushNamedAndRemoveUntil(
          context, LoginScreen.name, (predicate) => false);
    }else{
      showSnackBarMessage(context, context.read<ResetPasswordProvider>().errorMessage!);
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
                      'Reset Password',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Password should be 6 letters and combination of numbers ',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.grey
                      ),
                    ),
                    const SizedBox(height: 24),
                    TextFormField(
                      controller: _passwordController,
                      decoration: InputDecoration(
                        hintText: 'New Password',
                      ),
                      validator: (String? value){
                        String inputText = value ?? '';
                        if ((value?.length ?? 0) <= 6){
                          return 'Password should more than 6 letters';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _confirmPasswordController,
                      decoration: InputDecoration(
                        hintText: 'Confirm New Password',
                      ),
                      validator: (String? value){
                        String inputText = value ?? '';
                        if ((value?.length ?? 0) <= 6){
                          return 'Password should more than 6 letters';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    Consumer<ResetPasswordProvider>(
                      builder: (context, ResetPasswordProvider, _) {
                        return Visibility(
                          visible: ResetPasswordProvider.resetPasswordInProgress == false,
                          replacement: CircularProgressIndicator(),
                          child: FilledButton(
                            onPressed: _resetPassword,
                            child: Text('Verify'),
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
                                      ..onTap = _onTapSignUpButton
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

  void _onTapSignUpButton() {
    Navigator.pushNamedAndRemoveUntil(
      context, LoginScreen.name,
          (predicate) => false,
    );
  }



  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}
