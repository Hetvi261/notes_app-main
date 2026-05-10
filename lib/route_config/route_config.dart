import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:notes_app/model/user_model/user_model.dart';
import 'package:notes_app/model/note_model/note_model.dart';
import 'package:notes_app/provider/profile_provider.dart';
import 'package:notes_app/route_config/route_name.dart';
import 'package:notes_app/screen/auth/forgot_screen.dart';
import 'package:notes_app/screen/auth/login_screen.dart';
import 'package:notes_app/screen/auth/register_screen.dart';
import 'package:notes_app/screen/home/home_screen.dart';
import 'package:notes_app/screen/profile/edit_profile_screen.dart';
import 'package:notes_app/screen/profile/profile_screen.dart';
import 'package:notes_app/services/auth_service.dart';
import 'package:notes_app/screen/note/note_screen.dart';
import 'package:provider/provider.dart';

final router = GoRouter(
  initialLocation: RouteName.home,
  redirectLimit: 1,
  redirect: (context, state) {
    final authService = Provider.of<AuthService>(context, listen: false);
    final isLoggedIn = authService.isLoggedIn();
    final isAuthRoute = state.matchedLocation == RouteName.login ||
        state.matchedLocation.startsWith('${RouteName.login}/');

    if (!isLoggedIn && !isAuthRoute) {
      return RouteName.login;
    }

    if (isLoggedIn && isAuthRoute) {
      return RouteName.home;
    }

    return null;
  },
  routes: [
    GoRoute(
      path: RouteName.home,
      name: RouteName.home,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: RouteName.profile,
      name: RouteName.profile,
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: RouteName.note,
      name: RouteName.note,
      builder: (context, state) {
        final note = state.extra as Note?;
        return NoteScreen(note: note);
      },
    ),
    GoRoute(
      path: RouteName.login,
      name: RouteName.login,
      builder: (context, state) => const LoginScreen(),
      routes: [
        GoRoute(
          path: 'register',
          name: RouteName.register,
          builder: (context, state) => const RegisterScreen(),
        ),
        GoRoute(
          path: 'forgot',
          name: RouteName.forgotPassword,
          builder: (context, state) => const ForgotScreen(),
        ),
      ],
    ),
    GoRoute(
      path: RouteName.editProfile,
      name: RouteName.editProfile,
      builder: (context, state) {
        final Object? extra = state.extra;
        final UserModel? userModel =
            extra is UserModel ? extra : null;
        if (userModel == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Edit Profile')),
            body: const Center(child: Text('No user data found.')),
          );
        }
        return ChangeNotifierProvider(
          create: (context) => ProfileProvider(
            userModel,
            context.read<AuthService>(),
          ),
          builder: (context, child) => const EditProfileScreen(),
        );
      },
    ),
  ],
);
