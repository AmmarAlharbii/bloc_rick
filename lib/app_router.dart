import 'package:bloc_rick/business_logic/cubit/auth_cubit.dart';
import 'package:bloc_rick/business_logic/cubit/characters_cubit.dart';
import 'package:bloc_rick/constant/strings.dart';
import 'package:bloc_rick/data/repository/auth_repository.dart';
import 'package:bloc_rick/data/repository/character_repository.dart';
import 'package:bloc_rick/data/webServices/character_web_services.dart';
import 'package:bloc_rick/presentation/screen/characters_details_screen.dart';
import 'package:bloc_rick/presentation/screen/characters_screen.dart';
import 'package:bloc_rick/presentation/screen/login_screen.dart';
import 'package:bloc_rick/presentation/screen/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRouter {
  late CharactersCubit charactersCubit;
  late CharactersReopsitory reopsitory;
  late AuthCubit authCubit;
  late AuthRepository authRepository;

  AppRouter() {
    reopsitory = CharactersReopsitory(CharacterWebServices());
    charactersCubit = CharactersCubit(reopsitory);
    authRepository = AuthRepository();
    authCubit = AuthCubit(authRepository);
  }

  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case loginScreen:
        return MaterialPageRoute(
          builder: (context) => BlocProvider.value(
            value: authCubit,
            child: const LoginScreen(),
          ),
        );
      case registerScreen:
        return MaterialPageRoute(
          builder: (context) => BlocProvider.value(
            value: authCubit,
            child: const RegisterScreen(),
          ),
        );
      case characterScreen:
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => charactersCubit),
              BlocProvider.value(value: authCubit),
            ],
            child: const CharactersScreen(),
          ),
        );
      case characterDetailsScreen:
        return MaterialPageRoute(
          builder: (context) => const CharactersDetailsScreen(),
        );
    }
    return null;
  }
}
