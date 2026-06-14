import 'package:flutter/material.dart';

class BackWidget extends StatelessWidget{
  final String? image;
  final Function? onTap;
  const BackWidget({super.key, required this.image,required this.onTap});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () =>  {
        onTap!()
      },
      splashFactory: NoSplash.splashFactory,
      child: Image.asset(
        image!,
        width: 40,
        height: 40,
      ),
    );
  }

}