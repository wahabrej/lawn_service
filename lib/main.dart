import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'cors/routes/app_routes.dart';
import 'cors/theme/app_theme.dart';
import 'cors/routes/lemur_app_route.dart';
import 'cors/services/stripe_service.dart';
import 'di/injection.dart';
import 'di/lemur_injection.dart';

import 'homeowner/presentation/viewmodels/app_providers.dart';
import 'lemur/presentation/viewmodels/app_providers.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  await Firebase.initializeApp();

  await Hive.initFlutter();
  await Hive.openBox('userBox');

  await ScreenUtil.ensureScreenSize();
  await dotenv.load(fileName: '.env');
  await StripeServices.instance.initialize();

  await configureDependencies();
  await configureLemurDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [...AppProviders.providers, ...LemurAppProviders.providers],
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        splitScreenMode: true,
        minTextAdapt: true,
        builder: (context, child) {
          return MaterialApp(
            theme: AppTheme.lightTheme,
            debugShowCheckedModeBanner: false,
            initialRoute: AppRoutes.initialRoute,
            routes: {...AppRoutes.routes, ...LemurAppRoute.routes},
          );
        },
      ),
    );
  }
}
