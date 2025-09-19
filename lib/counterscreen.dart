import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:testapp/provider.dart';

class Counterscreen extends ConsumerStatefulWidget {
  const Counterscreen({super.key});

  @override
  ConsumerState<Counterscreen> createState() => _CounterscreenState();
}

class _CounterscreenState extends ConsumerState<Counterscreen> {
  @override
  Widget build(BuildContext context) {
   final lists=ref.watch(cartNotifierProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Counter Screen')),
      body:  ListView.builder(itemBuilder:(context,index){
        return ListTile(title: Text(lists[index]),);
      } ,itemCount: lists.length,),
    );
  }
}
