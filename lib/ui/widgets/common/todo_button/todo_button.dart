import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'todo_button_model.dart';

class TodoButton extends StackedView<TodoButtonModel> {
  const TodoButton({super.key});

  @override
  Widget builder(
    BuildContext context,
    TodoButtonModel viewModel,
    Widget? child,
  ) {
    return const SizedBox.shrink();
  }

  @override
  TodoButtonModel viewModelBuilder(
    BuildContext context,
  ) =>
      TodoButtonModel();
}
