import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/di/get_it_service.dart';
import '../../domain/repo/support_repo.dart';
import '../cubits/buy_support/buy_support_cubit.dart';
import '../cubits/fetch_support_products/fetch_support_products_cubit.dart';
import 'widgets/support_view_body.dart';

/// Opens the optional support tiers modal bottom sheet.
Future<void> showSupportBottomSheet(BuildContext parentContext) {
  return showModalBottomSheet<void>(
    context: parentContext,
    showDragHandle: true,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => SupportView(parentContext: parentContext),
  );
}

/// Bottom sheet view providing support cubits and rendering [SupportViewBody].
class SupportView extends StatelessWidget {
  const SupportView({super.key, this.parentContext});

  final BuildContext? parentContext;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create:
              (_) =>
                  FetchSupportProductsCubit(getIt.get<SupportRepo>())
                    ..fetchProducts(),
        ),
        BlocProvider(create: (_) => BuySupportCubit(getIt.get<SupportRepo>())),
      ],
      child: SafeArea(
        top: false,
        child: SupportViewBody(parentContext: parentContext),
      ),
    );
  }
}
