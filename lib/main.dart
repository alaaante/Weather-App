import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/views/home_view.dart';
import 'package:weather_app/views/home_view.dart';

import 'models/weather_model.dart';

void main() {
  runApp(WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(),
      child: BlocBuilder<GetWeatherCubit, WeatherState>(
        builder: (context, state) {
          return CustomMaterialApp();
        },
      ),
    );
  }
}

class CustomMaterialApp extends StatelessWidget {
  const CustomMaterialApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
          primarySwatch: getThemeColor(BlocProvider.of<GetWeatherCubit>(context)
              .weatherModel
              ?.weatherStateName)),
      home: HomeView(),
    );
  }

  MaterialColor getThemeColor(String? condition) {
    if (condition == null) {
      return Colors.blue;
    } else if (condition == 'sunny') {
      return Colors.orange;
    } else if (condition == 'Partly cloudy') {
      return Colors.blue;
    } else if (condition == 'rainy') {
      return Colors.indigo;
    } else if (condition == 'heavy snowy') {
      return Colors.lightBlue;
    } else if (condition == 'windy') {
      return Colors.purple;
    } else if (condition == 'fog') {
      return Colors.grey;
    } else if (condition == 'hazy') {
      return Colors.brown;
    } else {
      return Colors.green;
    }
  }
}
