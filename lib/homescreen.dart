import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:testapp/counterprovider.dart';
import 'package:testapp/counterscreen.dart';
import 'package:testapp/provider.dart';

final List<String> list = <String>["rama", "sita", "lakshman", "bharat"];

class MyHomePage extends ConsumerStatefulWidget {
  const MyHomePage({super.key});

  @override
  ConsumerState<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends ConsumerState<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    final lists = ref.watch(cartNotifierProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const Counterscreen()),
            );
          },
          icon: Icon(Icons.abc),
        ),
      ),
      body: Center(
        child: ListView.builder(
          itemCount: list.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(list[index]),
              trailing: IconButton(
                onPressed: () {
                  ref.read(cartNotifierProvider.notifier).addItem(list[index]);
                },
                icon: Icon(Icons.add),
              ),
            );
          },
        ),
      ),
    );
  }
}
