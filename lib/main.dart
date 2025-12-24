import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/cubit/counter_cubit/counter_cubit.dart';
import 'package:weather/data/services/api_services.dart';
import 'package:weather/presentation/screens/home_screen.dart';

import 'cubit/weather/weather_cubit.dart';

void main() {
  runApp(MyApp2());
}

class MyApp2 extends StatelessWidget {
  const MyApp2({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WeatherCubit(ApiService(Dio())),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
          home: HomeScreen()),
    );
  }
}
