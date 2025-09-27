import 'package:flutter/material.dart';

class LayoutScreen extends StatefulWidget {
  const LayoutScreen({super.key});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: MediaQuery.sizeOf(context).height,
          width: MediaQuery.sizeOf(context).width * 7,
          color: Colors.red,
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Center(
                child: Container(
                  height: 200,
                  width: 200,
                  color:
                      constraints.maxWidth > 500 ? Colors.yellow : Colors.green,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
