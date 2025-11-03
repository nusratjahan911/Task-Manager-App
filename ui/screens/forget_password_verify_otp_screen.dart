import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';
import 'package:task_manager_with_provider/ui/controller/verify_otp_provider.dart';
import 'package:task_manager_with_provider/ui/screens/reset_password_screen.dart';
import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';
import '../widgets/screen_background.dart';
import '../widgets/snack_bar_message.dart';
import 'login_screen.dart';

class ForgetPasswordVarifyOTPScreen extends StatefulWidget {
  const ForgetPasswordVarifyOTPScreen({super.key});
  static const String name = '/forget_password_otp';

  @override
  State<ForgetPasswordVarifyOTPScreen> createState() => _ForgetPasswordVarifyOTPScreenState();
}

class _ForgetPasswordVarifyOTPScreenState extends State<ForgetPasswordVarifyOTPScreen> {
  final TextEditingController _otpController = TextEditingController();
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  late String _email;


  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _email = ModalRoute.of(context)!.settings.arguments as String;
  }




  Future<void> _verifyOTP() async{

    final otp = _otpController.text.trim();
    if(otp.isEmpty){
      showSnackBarMessage(context, "Please enter the OTP");
      return;
    }
    final ApiResponse response = await ApiCaller.getRequest(
      url:'${Urls.verifyOTPUrls}/$_email/$otp',
    );
    if (response.isSuccess && response.responseData['status'] == 'success'){
      showSnackBarMessage(context, "OTP verified successfully!");
      Navigator.pushNamed(context, ResetPasswordScreen.name,
        arguments: {'email':_email, 'otp':otp},
      );
    }else{
      showSnackBarMessage(context, response.errorMessage ?? 'Invalid OTP');
      return;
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
                      'Enter Your OTP',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'A 6 digits verification code(OTP) has been sent to your email address',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.grey
                      ),
                    ),
                    const SizedBox(height: 24),
                    PinCodeTextField(
                      length: 6,
                      obscureText: false,
                      animationType: AnimationType.fade,
                      keyboardType: TextInputType.number,
                      pinTheme: PinTheme(
                        shape: PinCodeFieldShape.box,
                        borderRadius: BorderRadius.circular(5),
                        fieldHeight: 50,
                        fieldWidth: 40,
                        activeFillColor: Colors.white,
                      ),
                      animationDuration: Duration(milliseconds: 300),
                      backgroundColor: Colors.transparent,
                      controller: _otpController,
                      appContext: context,
                    ),


                    SizedBox(height: 16),
                    Consumer<VerifyOtpProvider>(
                      builder: (context, VerifyOtpProvider,_) {
                        return Visibility(
                          visible: VerifyOtpProvider.verifyOtpInProgress == false,
                          replacement: CircularProgressIndicator(),
                          child: FilledButton(
                            onPressed: _verifyOTP,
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
                              text: 'Already have an account? ',
                              children: [
                                TextSpan(
                                    text: 'Login',
                                    style: TextStyle(color: Colors.green),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = _onTapVerifyButton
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


  void _onTapVerifyButton() {
    Navigator.pushNamedAndRemoveUntil(
      context,LoginScreen.name,
          (predicate) => false,
    );
  }

}
