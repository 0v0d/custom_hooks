import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

(bool, void Function()) useToggle([bool initialValue = false]) {
  final toggleValue = useState(initialValue);
  void toggle() {
    toggleValue.value = !toggleValue.value;
  }

  return (toggleValue.value, toggle);
}

class TogglePage extends HookWidget {
  const TogglePage({super.key});

  @override
  Widget build(BuildContext context) {
    final (value, toggle) = useToggle();

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(value ? 'True' : 'False'),
            ElevatedButton(onPressed: () => toggle(), child: Text('Toggle')),
          ],
        ),
      ),
    );
  }
}
