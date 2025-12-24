import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/cubit/counter_cubit/counter_cubit.dart';

class Counter extends StatelessWidget {
  const Counter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<CounterCubit, CounterState>(
        builder: (context, state) {
          final cubit = BlocProvider.of<CounterCubit>(context);
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Counter", style: TextStyle(fontSize: 30)),
              Text(cubit.counter.toString(), style: TextStyle(fontSize: 60)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  MaterialButton(
                    onPressed: () {
                      cubit.decrement();
                    },
                    child: Text("-"),
                    color: Colors.red,
                  ),
                  MaterialButton(
                    onPressed: () {
                      cubit.rest();
                    },
                    child: Text("R"),
                    color: Colors.green,
                  ),
                  MaterialButton(
                    onPressed: () {
                      cubit.increment();
                    },
                    child: Text("+"),
                    color: Colors.yellow,
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
