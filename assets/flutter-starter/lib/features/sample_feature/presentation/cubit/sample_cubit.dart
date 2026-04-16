import 'package:bloc/bloc.dart';
import 'package:starter_app/features/sample_feature/data/models/sample_item.dart';
import 'package:starter_app/features/sample_feature/data/repository/sample_repository.dart';

part 'sample_state.dart';

class SampleCubit extends Cubit<SampleState> {
  SampleCubit(this._repository) : super(SampleLoadingState());

  final SampleRepository _repository;

  Future<void> load() async {
    emit(SampleLoadingState());
    try {
      final item = await _repository.fetchSample();
      emit(SampleLoadedState(item));
    } catch (_) {
      emit(SampleErrorState('Unable to load sample content.'));
    }
  }
}
