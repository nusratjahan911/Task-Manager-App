
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager_with_provider/ui/controller/cancelled_task_list_provider.dart';
import 'package:task_manager_with_provider/ui/controller/completed_task_list_provider.dart';
import 'package:task_manager_with_provider/ui/controller/delete_task_provider.dart';
import 'package:task_manager_with_provider/ui/controller/forget_password_verify_email_provider.dart';
import 'package:task_manager_with_provider/ui/controller/login_provider.dart';
import 'package:task_manager_with_provider/ui/controller/new_task_list_provider.dart';
import 'package:task_manager_with_provider/ui/controller/progress_task_list_provider.dart';
import 'package:task_manager_with_provider/ui/controller/reset_password_provider.dart';
import 'package:task_manager_with_provider/ui/controller/sign_up_provider.dart';
import 'package:task_manager_with_provider/ui/controller/task_count_by_status_provider.dart';
import 'package:task_manager_with_provider/ui/controller/update_profile_provider.dart';
import 'package:task_manager_with_provider/ui/controller/update_task_status_provider.dart';
import 'package:task_manager_with_provider/ui/controller/verify_otp_provider.dart';
import 'package:task_manager_with_provider/ui/screens/forget_password_verify_email_screen.dart';
import 'package:task_manager_with_provider/ui/screens/forget_password_verify_otp_screen.dart';
import 'package:task_manager_with_provider/ui/screens/login_screen.dart';
import 'package:task_manager_with_provider/ui/screens/main_nav_bar_holder_screen.dart';
import 'package:task_manager_with_provider/ui/screens/reset_password_screen.dart';
import 'package:task_manager_with_provider/ui/screens/sign_up_screen.dart';
import 'package:task_manager_with_provider/ui/screens/splash_screen.dart';
import 'package:task_manager_with_provider/ui/screens/update_profile_screen.dart';


class TaskManagerWithProvider extends StatelessWidget {
  const TaskManagerWithProvider({super.key});

  static GlobalKey<NavigatorState> navigator = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_)=> LoginProvider()),
        ChangeNotifierProvider(create: (_) => SignUpProvider()),
        ChangeNotifierProvider(create: (_) => NewTaskListProvider()),
        ChangeNotifierProvider(create: (_) => ProgressTaskProvider()),
        ChangeNotifierProvider(create: (_) => CompletedTaskListProvider()),
        ChangeNotifierProvider(create: (_) => CancelledTaskListProvider()),
        ChangeNotifierProvider(create: (_) => DeleteTaskProvider()),
        ChangeNotifierProvider(create: (_) => ResetPasswordProvider()),
        ChangeNotifierProvider(create: (_) => UpdateProfileProvider()),
        ChangeNotifierProvider(create: (_) => ForgetPasswordVerifyEmailProvider()),
        ChangeNotifierProvider(create: (_) => VerifyOtpProvider()),
        ChangeNotifierProvider(create: (_) => TaskCountByStatusProvider()),
        ChangeNotifierProvider(create: (_) => UpdateTaskStatusProvider()),
      ],
      child: MaterialApp(
        navigatorKey: navigator,
        theme: ThemeData(
          colorSchemeSeed: Colors.green,
          textTheme: TextTheme(
              titleLarge: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w600,
              )

          ),
          inputDecorationTheme: InputDecorationTheme(
            hintStyle: TextStyle(color: Colors.grey),
            fillColor: Colors.white,
            filled: true,
            contentPadding: EdgeInsets.symmetric(horizontal: 16),
            border: OutlineInputBorder(borderSide: BorderSide.none),
            enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
            errorBorder: OutlineInputBorder(borderSide: BorderSide.none),
          ),
          filledButtonTheme:FilledButtonThemeData(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.green,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              fixedSize: Size.fromWidth(double.maxFinite),
              padding: EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
        initialRoute: SplashScreen.name,
        routes: {
          SplashScreen.name : (_) => SplashScreen(),
          LoginScreen.name : (_) => LoginScreen(),
          SignUpScreen.name : (_) => SignUpScreen(),
          ForgetPasswordVarifyEmailScreen.name : (_) => ForgetPasswordVarifyEmailScreen(),
          ForgetPasswordVarifyOTPScreen.name : (_) => ForgetPasswordVarifyOTPScreen(),
          ResetPasswordScreen.name : (_) => ResetPasswordScreen(),
          MainNavBarHolderScreen.name : (_) => MainNavBarHolderScreen(),
          UpdateProfileScreen.name : (_) => UpdateProfileScreen(),


        },
      ),
    );
  }
}
