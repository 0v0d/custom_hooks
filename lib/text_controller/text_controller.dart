import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class TextPage extends HookWidget {
  const TextPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = useTextEditingController();
    useListenable(controller);
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(controller.text),
            SizedBox(
              height: 500,
              width: 500,
              child: TextField(controller: controller),
            ),
            ElevatedButton(
              onPressed: () => controller.clear(),
              child: const Text('Clear'),
            )
          ],
        ),
      ),
    );
  }
}
