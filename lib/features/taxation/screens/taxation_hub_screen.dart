import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/l10n/app_lang.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../data/app_content.dart';

class TaxationHubScreen extends StatelessWidget {
  const TaxationHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: context.t('menu_taxation'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          MenuTile(
            title: context.t('know_house_id'),
            subtitle: context.t('tax_house_sub'),
            icon: Icons.search_rounded,
            onTap: () => Navigator.pushNamed(context, AppRoutes.houseId),
          ),
          const SizedBox(height: 10),
          MenuTile(
            title: context.t('property_tax'),
            subtitle: context.t('tax_pay_sub'),
            icon: Icons.payments_outlined,
            color: AppColors.gold,
            onTap: () => Navigator.pushNamed(context, AppRoutes.propertyTax),
          ),
        ],
      ),
    );
  }
}

class HouseIdScreen extends StatefulWidget {
  const HouseIdScreen({super.key});

  @override
  State<HouseIdScreen> createState() => _HouseIdScreenState();
}

class _HouseIdScreenState extends State<HouseIdScreen> {
  final _owner = TextEditingController();
  final _father = TextEditingController();
  final _mohalla = TextEditingController();
  String? _ward;
  String? _result;

  @override
  void dispose() {
    _owner.dispose();
    _father.dispose();
    _mohalla.dispose();
    super.dispose();
  }

  void _search() {
    if (_owner.text.trim().isEmpty && _father.text.trim().isEmpty && _ward == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.t('enter_any_one'))),
      );
      return;
    }
    final wardNo = int.tryParse(_ward ?? '0') ?? 0;
    final seed = '${_owner.text}${_father.text}$wardNo'.hashCode.abs();
    final code = 'NPG-${wardNo.toString().padLeft(2, '0')}-${(seed % 9000 + 1000)}';
    setState(() => _result = code);
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: context.t('know_house_id'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          FormCard(
            title: context.t('search_details'),
            icon: Icons.search_rounded,
            color: AppColors.gold,
            children: [
              TextFormField(
                controller: _owner,
                decoration: InputDecoration(
                  labelText: context.t('owner_occupied'),
                  prefixIcon: const Icon(Icons.person_outline_rounded, size: 20),
                ),
                textCapitalization: TextCapitalization.words,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _father,
                decoration: InputDecoration(
                  labelText: context.t('father_name'),
                  prefixIcon: const Icon(Icons.family_restroom_outlined, size: 20),
                ),
                textCapitalization: TextCapitalization.words,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                // ignore: deprecated_member_use
                value: _ward,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: context.t('ward_no'),
                  prefixIcon: const Icon(Icons.map_outlined, size: 20),
                ),
                items: [
                  for (final w in AppContent.wards)
                    DropdownMenuItem(value: '${w.number}', child: Text(context.l10n.wardOption(w.number))),
                ],
                onChanged: (v) => setState(() => _ward = v),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _mohalla,
                decoration: InputDecoration(
                  labelText: context.t('mohalla'),
                  prefixIcon: const Icon(Icons.location_on_outlined, size: 20),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _search,
            icon: const Icon(Icons.search_rounded),
            label: Text(context.t('search_house_id')),
          ),
          if (_result != null) ...[
            const SizedBox(height: 20),
            ResultCard(
              title: context.t('suggested_house_id'),
              color: AppColors.gold,
              child: Column(
                children: [
                  Text(
                    _result!,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppColors.adapt(AppColors.primary)),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    context.t('verify_office'),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class PropertyTaxScreen extends StatefulWidget {
  const PropertyTaxScreen({super.key});

  @override
  State<PropertyTaxScreen> createState() => _PropertyTaxScreenState();
}

class _PropertyTaxScreenState extends State<PropertyTaxScreen> {
  final _houseId = TextEditingController();
  String _year = AppContent.financialYears.first;
  String? _ward;
  bool _showDetail = false;

  @override
  void dispose() {
    _houseId.dispose();
    super.dispose();
  }

  void _view() {
    if (_houseId.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.t('enter_house_id'))),
      );
      return;
    }
    setState(() => _showDetail = true);
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: context.t('property_tax'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          FormCard(
            title: context.t('tax_search'),
            icon: Icons.payments_outlined,
            color: AppColors.gold,
            children: [
              DropdownButtonFormField<String>(
                // ignore: deprecated_member_use
                value: _year,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: context.t('financial_year'),
                  prefixIcon: const Icon(Icons.calendar_month_outlined, size: 20),
                ),
                items: [
                  for (final y in AppContent.financialYears)
                    DropdownMenuItem(value: y, child: Text(y)),
                ],
                onChanged: (v) => setState(() => _year = v ?? _year),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                // ignore: deprecated_member_use
                value: _ward,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: context.t('ward_number'),
                  prefixIcon: const Icon(Icons.map_outlined, size: 20),
                ),
                items: [
                  for (final w in AppContent.wards)
                    DropdownMenuItem(value: '${w.number}', child: Text(context.l10n.wardOption(w.number))),
                ],
                onChanged: (v) => setState(() => _ward = v),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _houseId,
                decoration: InputDecoration(
                  labelText: context.t('house_id_star'),
                  hintText: context.t('enter_house_id'),
                  prefixIcon: const Icon(Icons.home_work_outlined, size: 20),
                ),
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9\-]'))],
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: () => Navigator.pushNamed(context, AppRoutes.houseId),
                  child: Text(context.t('know_house_id_q')),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _view,
            icon: const Icon(Icons.receipt_long_outlined),
            label: Text(context.t('view_detail')),
          ),
          if (_showDetail) ...[
            const SizedBox(height: 20),
            ResultCard(
              title: context.t('tax_summary'),
              color: AppColors.gold,
              child: Column(
                children: [
                _row(context, context.t('house_id_label'), _houseId.text.trim().toUpperCase()),
                if (_ward != null) _row(context, context.t('ward_no'), _ward!),
                _row(context, context.t('financial_year'), _year),
                _row(context, context.t('property_tax_label'), context.t('confirm_office')),
                _row(context, context.t('water_tax'), context.t('confirm_office')),
                _row(context, context.t('status'), context.t('pay_at_counter')),
                const SizedBox(height: 8),
                Text(
                  context.t('tax_offline_note'),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _row(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(child: Text(label, style: Theme.of(context).textTheme.bodyMedium)),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
        ],
      ),
    );
  }
}
