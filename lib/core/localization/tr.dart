import 'package:flutter/widgets.dart';
import 'package:safahat/l10n/app_localizations.dart';

/// نصوص اللغة الحالية، بتشتغل بأي مكان حتى بدون context
AppLocalizations tr = lookupAppLocalizations(const Locale('ar'));

void setAppLanguage(String code) => tr = lookupAppLocalizations(Locale(code));
