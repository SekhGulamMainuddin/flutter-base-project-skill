import 'package:starter_app/features/sample_feature/data/models/sample_item.dart';

abstract interface class SampleRepository {
  Future<SampleItem> fetchSample();
}
