import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/services/weather_service.dart';
import 'package:weather_app/views/search_view.dart';

import '../../models/weather_model.dart';

class GetWeatherCubit extends Cubit<WeatherState> {
  GetWeatherCubit() : super(NoweatherState());
  WeatherModel? weatherModel;
  getWeather({required String value}) async {
    try {
      WeatherModel? weatherModel =
          await WeatherService(Dio()).getCurrentWeather(cityName: value);
      emit(WeatherLoadedState(weatherModel: weatherModel!));
    } catch (e) {
      emit(WeatherErrorState(
        errorMessage: e.toString(),
      ));
    }
  }
}
