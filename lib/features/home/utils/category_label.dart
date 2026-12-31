import 'package:safahat/core/localization/tr.dart';

/// اسم التصنيف بيجي من السيرفر بالعربي، فمنترجم المعروف منه للعرض بس
String categoryLabel(String name) => switch (name) {
      'روايات' => tr.categoryNovels,
      'علوم' => tr.categoryScience,
      'تاريخ' => tr.categoryHistory,
      'تطوير الذات' => tr.categorySelfHelp,
      'برمجة' => tr.categoryProgramming,
      _ => name,
    };
