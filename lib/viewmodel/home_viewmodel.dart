import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_app/model/todo.dart';

class HomeViewmodel extends Notifier<List<Todo>> {
  @override
  List<Todo> build() {
    return []; //초기 state 값
  }

  addTodo(Todo todo) {
    state = [todo, ...state];
  }
}

var HomeViewmodelProvider = NotifierProvider<HomeViewmodel, List<Todo>>(
  HomeViewmodel.new,
);
