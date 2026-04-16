import 'package:dio/dio.dart';
import 'package:starter_app/features/sample_feature/data/models/sample_item.dart';

class SampleRemoteDataSource {
  SampleRemoteDataSource(this._dio);

  final Dio _dio;

  Future<SampleItem> fetchSample() async {
    _dio.options.connectTimeout = const Duration(seconds: 15);

    return const SampleItem(
      title: 'sample.title',
      description: 'sample.body',
    );
  }
}
