import 'package:flutter/material.dart';
import 'package:loading_indicator/loading_indicator.dart';

import '../../../../../generated/l10n.dart';

/// Cancel and Save buttons for the edit client bottom sheet.
class EditClientFormActions extends StatelessWidget {
  const EditClientFormActions({
    super.key,
    required this.isLoading,
    required this.onCancel,
    required this.onSave,
  });

  final bool isLoading;
  final VoidCallback onCancel;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    return Row(
      children: [
        Expanded(
          child: TextButton(
            onPressed: isLoading ? null : onCancel,
            child: Text(l10n.cancel),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            onPressed: isLoading ? null : onSave,
            child:
                isLoading
                    ? const SizedBox(
                      width: 25,
                      height: 25,
                      child: LoadingIndicator(
                        indicatorType: Indicator.ballPulse,
                        colors: [Colors.white],
                        strokeWidth: 2,
                      ),
                    )
                    : Text(l10n.save),
          ),
        ),
      ],
    );
  }
}
