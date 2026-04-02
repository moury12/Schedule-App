import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// A generic helper to refresh a Bloc by adding an event and waiting for a specific completion state.
Future<void> refreshBloc<B extends Bloc<dynamic, S>, S>(
  BuildContext context, {
  required dynamic event,
  required bool Function(S) isCompletionState,
}) async {
  final bloc = context.read<B>();
  bloc.add(event);
  await bloc.stream.firstWhere(isCompletionState);
}
