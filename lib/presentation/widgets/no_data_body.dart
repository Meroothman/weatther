import 'package:flutter/material.dart';

class NoDataBody extends StatelessWidget {
  const NoDataBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "There is no Weather Data start",
            style: TextStyle(fontSize: 25),
          ),
          Text("Searching now", style: TextStyle(fontSize: 25)),
        ],
      ),
    );
  }
}
