import 'package:starter_app/features/sample_feature/data/datasources/sample_remote_data_source.dart';
import 'package:starter_app/features/sample_feature/data/models/sample_item.dart';
import 'package:starter_app/features/sample_feature/data/repository/sample_repository.dart';

final class SampleRepositoryImpl implements SampleRepository {
  SampleRepositoryImpl(this._remoteDataSource);

  final SampleRemoteDataSource _remoteDataSource;

  @override
  Future<SampleItem> fetchSample() {
    return _remoteDataSource.fetchSample();
  }
}
