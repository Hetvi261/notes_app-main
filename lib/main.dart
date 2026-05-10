import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:notes_app/firebase_options.dart';
import 'package:notes_app/provider/auth/forgot_provider.dart';
import 'package:notes_app/provider/auth/login_provider.dart';
import 'package:notes_app/provider/auth/register_provider.dart';
import 'package:notes_app/provider/note_provider.dart';
import 'package:notes_app/model/user_model/user_model.dart';
import 'package:notes_app/route_config/route_config.dart';
import 'package:notes_app/services/auth_service.dart';
import 'package:notes_app/services/firestore_service.dart';
import 'package:notes_app/theme/app_theme.dart';
import 'package:oktoast/oktoast.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitDown,
    DeviceOrientation.portraitUp,
  ]);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MultiProvider(
      providers: [
        Provider(create: (_) => AuthService()),
        Provider(create: (_) => FirestoreService()),
        ChangeNotifierProvider(
          create: (c) => LoginProvider(c.read<AuthService>()),
        ),
        ChangeNotifierProvider(
          create: (c) => RegisterProvider(c.read<AuthService>()),
        ),
        ChangeNotifierProvider(
          create: (c) => ForgotPasswordProvider(c.read<AuthService>()),
        ),
        ChangeNotifierProvider(
          create: (c) => NoteProvider(c.read<FirestoreService>()),
        ),
        StreamProvider<UserModel?>(
          create: (c) => c.read<AuthService>().userProfileStream,
          initialData: null,
          updateShouldNotify: (_, __) => true,
        ),
      ],
      child: const Application(),
    ),
  );
}

class Application extends StatefulWidget {
  const Application({super.key});

  @override
  State<Application> createState() => _ApplicationState();
}

class _ApplicationState extends State<Application> {
  StreamSubscription<User?>? _authSubscription;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _authSubscription ??=
        context.read<AuthService>().authStateChanges.listen((user) {
      if (!mounted) return;
      if (user == null) {
        router.go('/login');
      } else {
        router.go('/');
      }
    });
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(402, 874),
      builder: (context, child) {
        return OKToast(
          animationCurve: Curves.easeIn,
          animationDuration: const Duration(milliseconds: 200),
          duration: const Duration(seconds: 3),
          child: GestureDetector(
            onTap: () {
              FocusScopeNode currentFocus = FocusScope.of(context);
              if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
                FocusManager.instance.primaryFocus?.unfocus();
              }
            },
            child: MaterialApp.router(
              routerConfig: router,
              theme: buildAppTheme(),
              debugShowCheckedModeBanner: false,
              onGenerateTitle: (context) => 'Notes App',
            ),
          ),
        );
      },
    );
  }
}
