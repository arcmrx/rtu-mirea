import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'routes.dart';
import 'pages/loading_page.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/home/bloc/algorithms_bloc.dart';
import 'pages/home/home_page.dart';
import 'pages/detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Алгоритмы сортировки (BLoC)',
      initialRoute: Routes.loading,
      routes: {
        Routes.loading: (context) => const LoadingPage(),
        Routes.login: (context) => const LoginPage(),
        Routes.register: (context) => const RegisterPage(),
        Routes.home: (context) => BlocProvider(
          create: (_) => AlgorithmsBloc()..add(const LoadAlgorithmsEvent()),
          child: const MainNavigationPage(),
        ),
        Routes.detail: (context) => const DetailPage(),
      },
    );
  }
}
