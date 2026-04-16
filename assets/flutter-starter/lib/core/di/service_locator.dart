import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:starter_app/features/sample_feature/data/datasources/sample_remote_data_source.dart';
import 'package:starter_app/features/sample_feature/data/repository/sample_repository.dart';
import 'package:starter_app/features/sample_feature/data/repository/sample_repository_impl.dart';
import 'package:starter_app/features/sample_feature/presentation/cubit/sample_cubit.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  getIt
    ..registerLazySingleton<Dio>(() => Dio())
    ..registerLazySingleton<SampleRemoteDataSource>(
      () => SampleRemoteDataSource(getIt()),
    )
    ..registerLazySingleton<SampleRepository>(
      () => SampleRepositoryImpl(getIt()),
    )
    ..registerFactory(() => SampleCubit(getIt()));
}
