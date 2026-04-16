part of 'sample_cubit.dart';

sealed class SampleState {}

final class SampleLoadingState extends SampleState {}

final class SampleLoadedState extends SampleState {
  SampleLoadedState(this.item);

  final SampleItem item;
}

final class SampleErrorState extends SampleState {
  SampleErrorState(this.message);

  final String message;
}
