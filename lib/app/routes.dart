import 'package:flutter/material.dart';

import '../features/auth/presentation/login_screen.dart';
import '../features/auth/presentation/register_screen.dart';
import '../features/auth/presentation/recover_password_screen.dart';
import '../features/home/presentation/shell_screen.dart';

import '../features/recipes/presentation/recipes_screen.dart';
import '../features/recipes/presentation/recipe_detail_screen.dart';
import '../features/recipes/presentation/recipe_steps_screen.dart';
import '../features/auth/auth_gate.dart';


class Routes {
  static const login = '/login';
  static const register = '/register';
  static const recover = '/recover';
  static const shell = '/shell';
  static const recipes = '/recipes';
  static const recipeDetail = '/recipe_detail';
  static const recipeSteps = '/recipe_steps';
  static const authGate = '/';



  static Map<String, WidgetBuilder> get map => {
        login: (_) => const LoginScreen(),
        register: (_) => const RegisterScreen(),
        recover: (_) => const RecoverPasswordScreen(),
        shell: (_) => const ShellScreen(),
        recipes: (_) => const RecipesScreen(),
        recipeDetail: (_) => const RecipeDetailScreen(),
        recipeSteps: (_) => const RecipeStepsScreen(),
        authGate: (_) => const AuthGate(),


      };
}
