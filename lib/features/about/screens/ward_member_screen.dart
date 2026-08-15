import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../../core/l10n/app_lang.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../data/app_content.dart';

class WardMemberScreen extends StatelessWidget {
  const WardMemberScreen({super.key});

  static Color get _border => AppColors.border;
  static Color get _headerBg => AppColors.tableHeader;

  Future<Uint8List> _buildPdf() async {
    final members = AppContent.wardMembers;
    final doc = pw.Document();

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        header: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              AppContent.orgName,
              style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 2),
            pw.Text('Ward Member List - Pratapgarh', style: const pw.TextStyle(fontSize: 11)),
            pw.SizedBox(height: 10),
            pw.Divider(),
          ],
        ),
        build: (context) => [
          pw.TableHelper.fromTextArray(
            headers: const ['Ward No.', 'Ward Name', 'Member'],
            headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 11),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.grey200),
            cellStyle: const pw.TextStyle(fontSize: 10),
            cellAlignment: pw.Alignment.centerLeft,
            cellPadding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 7),
            data: [
              for (final m in members)
                ['${m.wardNumber}', m.wardName, _pdfSafe(m.memberName)],
            ],
          ),
          pw.SizedBox(height: 16),
          pw.Text(
            'Confirm names and contact details at the Nagar Panchayat office during working hours.',
            style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
          ),
        ],
      ),
    );

    return doc.save();
  }

  static String _pdfSafe(String value) {
    return value.replaceAll('—', '-').replaceAll('–', '-').replaceAll('·', '-');
  }

  Future<void> _share(BuildContext context) async {
    try {
      final bytes = await _buildPdf();
      await Printing.sharePdf(bytes: bytes, filename: 'ward-members-prithviganj.pdf');
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.t('share_failed'))),
      );
    }
  }

  Future<void> _print(BuildContext context) async {
    try {
      await Printing.layoutPdf(onLayout: (_) => _buildPdf());
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.t('print_failed'))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final members = AppContent.wardMembers;

    return AppScaffold(
      title: context.t('ward_member'),
      actions: [
        IconButton(
          tooltip: context.t('share_pdf'),
          onPressed: () => _share(context),
          icon: const Icon(Icons.share_outlined),
        ),
        IconButton(
          tooltip: context.t('print_pdf'),
          onPressed: () => _print(context),
          icon: const Icon(Icons.print_outlined),
        ),
      ],
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          Text(
            context.t('org_name'),
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.ink,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            context.t('ward_member_list'),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _border),
              boxShadow: AppShadows.soft,
            ),
            clipBehavior: Clip.antiAlias,
            child: Table(
              columnWidths: const {
                0: FlexColumnWidth(0.9),
                1: FlexColumnWidth(1.6),
                2: FlexColumnWidth(2.2),
              },
              border: TableBorder(
                horizontalInside: BorderSide(color: _border),
                verticalInside: BorderSide(color: _border),
              ),
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              children: [
                TableRow(
                  decoration: BoxDecoration(color: _headerBg),
                  children: [
                    _header(context, context.t('ward_no')),
                    _header(context, context.t('ward_name'), align: TextAlign.left),
                    _header(context, context.t('member'), align: TextAlign.left),
                  ],
                ),
                for (final m in members)
                  TableRow(
                    children: [
                      _cell(context, '${m.wardNumber}'),
                      _cell(context, context.l10n.wardName(m.wardNumber), align: TextAlign.left, bold: true),
                      _cell(context, context.t(m.memberName), align: TextAlign.left),
                    ],
                  ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text(
            context.t('ward_member_note'),
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _header(BuildContext context, String text, {TextAlign align = TextAlign.center}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      child: Text(
        text,
        textAlign: align,
        style: Theme.of(context).textTheme.labelLarge,
      ),
    );
  }

  Widget _cell(
    BuildContext context,
    String text, {
    TextAlign align = TextAlign.center,
    bool bold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 11),
      child: Text(
        text,
        textAlign: align,
        style: bold
            ? Theme.of(context).textTheme.titleSmall
            : Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w500),
      ),
    );
  }
}
