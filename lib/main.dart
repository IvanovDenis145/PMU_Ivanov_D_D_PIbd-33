import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pmu_project/data/repositories/potter_repository.dart';
import 'package:pmu_project/presentation/home_page/bloc/bloc.dart';
import 'package:pmu_project/presentation/home_page/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amberAccent),
      ),
      home: RepositoryProvider<PotterRepository>(
        lazy: true,
        create: (_) => PotterRepository(),
        child: BlocProvider<HomeBloc>(
          lazy: false,
          create: (context) => HomeBloc(context.read<PotterRepository>()),
          child: const MyHomePage(title: 'Flutter Demo'),
        ),
      ),
    );
  }
}


