import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/breakpoints.dart';
import '../../core/widgets/glow_button.dart';
import '../../core/widgets/glow_card.dart';
import '../../core/widgets/glow_table_row.dart';
import '../../core/widgets/numbered_accordion.dart';
import '../../core/widgets/state_views.dart';
import '../../core/widgets/status_chip.dart';

class StyleGuidePage extends StatelessWidget {
  const StyleGuidePage({super.key});

  @override
  Widget build(BuildContext context) {
    final columns = switch (screenSizeOf(context)) {
      ScreenSize.phone => 1,
      ScreenSize.tablet => 2,
      ScreenSize.desktop => 4,
    };
    const stats = [
      StatCard(value: '4', label: 'Sites', tint: Colors.blue),
      StatCard(value: '120', label: 'Properties', tint: Colors.green),
      StatCard(value: '86', label: 'Clients', tint: Colors.purple),
      StatCard(value: '7', label: 'Overdue', tint: Colors.orange),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Style guide')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          LayoutBuilder(
            builder: (context, box) {
              final width = (box.maxWidth - 12 * (columns - 1)) / columns;
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  for (final card in stats) SizedBox(width: width, child: card),
                ],
              );
            },
          ),
          const _Heading('Buttons'),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              GlowButton(label: 'Primary', onPressed: () {}),
              GlowButton(label: 'Secondary', secondary: true, onPressed: () {}),
              const GlowButton(label: 'Disabled', onPressed: null),
              GlowButton(
                label: 'Dialog',
                onPressed: () => showConfirmDialog(
                  context,
                  title: 'Cancel sale?',
                  message: 'This is a sample dialog.',
                ),
              ),
            ],
          ),
          const _Heading('Inputs'),
          const TextField(
            decoration: InputDecoration(
              labelText: 'Search',
              helperText: 'Helper text',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 12),
          const TextField(
            decoration: InputDecoration(
              labelText: 'Phone',
              errorText: 'Enter a valid number',
            ),
          ),
          const _Heading('Status chips'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (final s in AppStatus.values) StatusChip(s)],
          ),
          const _Heading('Table rows'),
          Material(
            color: AppColors.surface,
            child: Column(
              children: [
                for (final (name, status) in const [
                  ('A-101', AppStatus.available),
                  ('A-102', AppStatus.reserved),
                  ('A-103', AppStatus.sold),
                ])
                  GlowTableRow(
                    onTap: () {},
                    cells: [Text(name), StatusChip(status)],
                  ),
              ],
            ),
          ),
          const _Heading('Accordion'),
          const NumberedAccordion(
            number: 1,
            title: 'Select file',
            child: Text('Step content'),
          ),
          const NumberedAccordion(
            number: 2,
            title: 'Map columns',
            child: Text('Step content'),
          ),
          const _Heading('States'),
          const SizedBox(height: 60, child: LoadingState()),
          const EmptyState(message: 'No clients yet'),
          const SizedBox(height: 16),
          ErrorState(message: 'Could not load data', onRetry: () {}),
        ],
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 28, bottom: 12),
      child: Text(
        text.toUpperCase(),
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppColors.accent,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
}
