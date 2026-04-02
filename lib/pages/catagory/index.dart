import 'package:flutter/material.dart';

class catagoryView extends StatefulWidget {
  const catagoryView({super.key});

  @override
  State<catagoryView> createState() => _catagoryViewState();
}

class _catagoryViewState extends State<catagoryView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Text("分类"),
    );
  }
}