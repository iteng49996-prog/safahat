import 'package:flutter/material.dart';
import 'package:safahat/core/localization/tr.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      (tr.faqQ1, tr.faqA1),
      (tr.faqQ2, tr.faqA2),
      (tr.faqQ3, tr.faqA3),
      (tr.faqQ4, tr.faqA4),
      (tr.faqQ5, tr.faqA5),
      (tr.faqQ6, tr.faqA6),
      (tr.faqQ7, tr.faqA7),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(tr.faq)),
      body: ListView(
        children: [
          for (final (question, answer) in items)
            ExpansionTile(
              title: Text(question),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              children: [Text(answer)],
            ),
        ],
      ),
    );
  }
}
