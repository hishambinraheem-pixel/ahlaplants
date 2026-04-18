import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final mycolor = StateProvider<Color>((ref) {
  return Colors.teal;
});

class MyWidget extends ConsumerWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final color = ref.watch(mycolor);
    return Scaffold(
      body: Container(
        child: Center(
          child: Column(
            children: [
              Container(height: 400, width: 400, color: color),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  final change = ref.read(mycolor);
                    ref.read(mycolor.notifier).state = const Color.fromARGB(
                  if (change == Colors.deepOrange) {
                      255,
                      86,
                      255,
                      34,
                    );
                  } else {
                    ref.read(mycolor.notifier).state = Colors.greenAccent;
                  }
                },
                child: Text("Clicck"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
