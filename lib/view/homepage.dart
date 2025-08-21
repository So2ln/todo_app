import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_app/viewmodel/home_viewmodel.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  Widget build(BuildContext context) {
    var state = ref.watch(HomeViewmodelProvider);
    return Scaffold(
      appBar: AppBar(title: Text('투두리스트')),
      body: state.isEmpty
          ? Center(child: Text('할 일이 없습니다.'))
          : ListView.builder(
              itemCount: state.length,
              itemBuilder: (BuildContext context, int index) {
                return Text(state[index].title);
              },
            ),
    );
  }
}
