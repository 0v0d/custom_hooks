import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class EffectPage extends HookWidget {
  const EffectPage({super.key});

  @override
  Widget build(BuildContext context) {
    final count = useState(0);

    useEffect(() {
      print("🧪 useEffect: Count is ${count.value}");
      return null;
    }, [count.value]); // 👈 ← 依存を指定

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('${count.value}'),
            ElevatedButton(
              onPressed: () => count.value++,
              child: const Text('Increment'),
            ),
          ],
        ),
      ),
    );
  }
}
