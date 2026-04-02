import 'package:flutter/material.dart';

class mineView extends StatefulWidget {
  const mineView({super.key});

  @override
  State<mineView> createState() => _mineViewState();
}

class _mineViewState extends State<mineView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Text("我的"),
    );
  }
}