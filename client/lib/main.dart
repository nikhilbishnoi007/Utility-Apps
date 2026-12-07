import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multiple_screens/bloc/todo_bloc.dart';
import 'package:multiple_screens/screens/home_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context)=>TodoBloc(),
      child: MaterialApp(
        title: 'Utility App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.white,
          colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 32, 78, 163)),
        ),
        home:  const HomeScreen(),
      ),
    );
  }
}



