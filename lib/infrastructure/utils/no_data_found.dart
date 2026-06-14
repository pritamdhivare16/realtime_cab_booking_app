import 'package:flutter/material.dart';


class NoDataFound extends StatelessWidget {
  final String message;
  const NoDataFound({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: <Widget>[
        SliverFillRemaining(
          child: Center(
              child: Text(
            textAlign: TextAlign.center,
            message,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          )),
        ),
      ],
    ); // Customize as needed
  }
}
