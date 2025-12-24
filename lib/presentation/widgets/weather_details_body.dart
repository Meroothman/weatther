import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/cubit/weather/weather_cubit.dart';

import '../../data/model/weathe_model.dart';

class WeatherDetailsBody extends StatelessWidget {
  final WeatherModel weatherModel;

  const WeatherDetailsBody({super.key, required this.weatherModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            weatherModel.getThemeColor(),
            weatherModel.getThemeColor()[300]!,
            weatherModel.getThemeColor()[100]!,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            BlocProvider.of<WeatherCubit>(context).cityName!,
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          Text(
            "UpdatedAt : ${weatherModel.time.hour.toString()} : ${weatherModel.time.minute.toString()}",
            style: TextStyle(fontSize: 20),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Image.asset(weatherModel.getImage()),
              Text(
                "${weatherModel.avgTemp.toString()} C",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              Column(
                children: [
                  Text("minTemp :${weatherModel.minTemp.toString()} C"),
                  Text("maxTemp : ${weatherModel.maxTemp.toString()} C"),
                ],
              ),
            ],
          ),
          Text(
            weatherModel.weatherStateName,
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
