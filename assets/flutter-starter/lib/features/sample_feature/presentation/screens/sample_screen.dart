import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starter_app/core/di/service_locator.dart';
import 'package:starter_app/core/styles/app_texts.dart';
import 'package:starter_app/core/utils/ui_extensions.dart';
import 'package:starter_app/core/widgets/primary_button.dart';
import 'package:starter_app/features/sample_feature/presentation/cubit/sample_cubit.dart';
import 'package:starter_app/features/sample_feature/presentation/widgets/sample_card.dart';

class SampleScreen extends StatefulWidget {
  static const routeName = '/';

  const SampleScreen({super.key});

  @override
  State<SampleScreen> createState() => _SampleScreenState();
}

class _SampleScreenState extends State<SampleScreen> {
  final sampleCubit = getIt<SampleCubit>();

  @override
  void initState() {
    super.initState();
    sampleCubit.load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: appTextB1('app.title'),
      ),
      body: Padding(
        padding: EdgeInsets.all(20.w),
        child: BlocConsumer<SampleCubit, SampleState>(
          bloc: sampleCubit,
          listener: (context, state) {
            if (state is SampleLoadingState) {
              context.showLoadingOverlay();
            } else {
              context.hideLoadingOverlay();
            }

            if (state is SampleErrorState) {
              context.showAppSnackbar(state.message);
            }
          },
          builder: (context, state) {
            return switch (state) {
              SampleLoadingState() => const SizedBox.shrink(),
              SampleLoadedState(:final item) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    appTextH1('sample.title'),
                    12.verticalSpace,
                    SampleCard(item: item),
                    20.verticalSpace,
                    PrimaryButton(
                      buttonText: 'common.ok',
                      onPressed: () {
                        context.showAppBottomSheet(
                          title: 'sample.title',
                          customWidget: appTextB2('sample.body'),
                        );
                      },
                    ),
                  ],
                ),
              SampleErrorState() => PrimaryButton(
                  buttonText: 'common.retry',
                  onPressed: sampleCubit.load,
                ),
            };
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    sampleCubit.close();
    super.dispose();
  }
}
