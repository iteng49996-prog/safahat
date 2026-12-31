import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safahat/core/theme/locale_cubit.dart';

const languageNames = {'ar': 'العربية', 'en': 'English'};

Future<void> showLanguageSheet(BuildContext context) {
  final cubit = context.read<LocaleCubit>();

  return showModalBottomSheet(
    context: context,
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final entry in languageNames.entries)
            ListTile(
              title: Text(entry.value),
              trailing: cubit.state.languageCode == entry.key
                  ? const Icon(Icons.check_circle)
                  : null,
              onTap: () {
                Navigator.pop(sheetContext);
                cubit.setCode(entry.key);
              },
            ),
        ],
      ),
    ),
  );
}
