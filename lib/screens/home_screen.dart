import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/features/app/blocs/pratos/pratos_bloc.dart';
import 'package:food_app/features/app/home.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: BlocProvider(
      create: (_) => PratosBloc(),
      child: const Home(),
      )
    );
  }
}