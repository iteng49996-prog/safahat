import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../bloc/profile_cubit.dart';

Future<void> showEditNameDialog(BuildContext context, String current) async {
  final cubit = context.read<ProfileCubit>();
  var value = current;

  final name = await showDialog<String>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('تعديل الاسم'),
      content: TextFormField(
        initialValue: current,
        autofocus: true,
        maxLength: 255,
        onChanged: (v) => value = v,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: const Text('إلغاء'),
        ),
        TextButton(
          onPressed: () {
            if (value.trim().length >= 2) {
              Navigator.pop(dialogContext, value.trim());
            }
          },
          child: const Text('حفظ'),
        ),
      ],
    ),
  );

  if (name != null && name != current) await cubit.update(name: name);
}

Future<void> showAvatarSheet(
  BuildContext context, {
  required bool hasAvatar,
}) async {
  final cubit = context.read<ProfileCubit>();

  final action = await showModalBottomSheet<String>(
    context: context,
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.photo_library_outlined),
            title: const Text('اختيار صورة من المعرض'),
            onTap: () => Navigator.pop(sheetContext, 'pick'),
          ),
          if (hasAvatar)
            ListTile(
              leading: const Icon(Icons.delete_outline),
              title: const Text('حذف الصورة'),
              onTap: () => Navigator.pop(sheetContext, 'remove'),
            ),
        ],
      ),
    ),
  );

  if (action == 'remove') {
    await cubit.update(removeAvatar: true);
  } else if (action == 'pick') {
    // التصغير بيساعد تضل الصورة تحت حد 2MB
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 85,
    );
    if (file != null) await cubit.update(avatarPath: file.path);
  }
}
