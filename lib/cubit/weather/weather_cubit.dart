import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:weather/data/model/weathe_model.dart';
import 'package:weather/data/services/api_services.dart';

part 'weather_state.dart';

class WeatherCubit extends Cubit<WeatherState> {
  WeatherCubit(this.apiService) : super(WeatherInitial());
  final ApiService apiService;
  WeatherModel ?weatherModel;
  String ?cityName ;

  getWeather({required String cityName}) async{
    try {
      emit(WeatherLoading());
      weatherModel = await apiService.getWeatherData(cityName: cityName);
      emit(WeatherSuccess(weatherModel:weatherModel!));
    }  catch (e) {
      emit(WeatherError(message: e.toString()));
    }
  }
}
