import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/l10n/app_lang.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../data/app_content.dart';

class ServiceFormScreen extends StatefulWidget {
  const ServiceFormScreen({super.key, required this.serviceId});

  final String serviceId;

  @override
  State<ServiceFormScreen> createState() => _ServiceFormScreenState();
}

class _ServiceFormScreenState extends State<ServiceFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _owner = TextEditingController();
  final _father = TextEditingController();
  final _mobile = TextEditingController();
  final _email = TextEditingController();
  final _mohalla = TextEditingController();
  final _floors = TextEditingController();
  final _covered = TextEditingController();
  final _uncovered = TextEditingController();
  final _total = TextEditingController();
  String? _ward;
  String? _houseType;
  String? _roadWidth;
  String? _licenseType;
  String? _constructionType;
  String? _useType;
  bool _submitted = false;

  bool get _isMutation => widget.serviceId == 'house_mutation';
  bool get _isTrade => widget.serviceId == 'trade_license';
  bool get _isBuilding => widget.serviceId == 'building_permission';

  @override
  void dispose() {
    _owner.dispose();
    _father.dispose();
    _mobile.dispose();
    _email.dispose();
    _mohalla.dispose();
    _floors.dispose();
    _covered.dispose();
    _uncovered.dispose();
    _total.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _submitted = true);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.t('application_recorded'))),
    );
  }

  String _star(String key) => '${context.t(key)} *';

  @override
  Widget build(BuildContext context) {
    final title = context.l10n.label(widget.serviceId);

    return AppScaffold(
      title: title,
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          children: [
            if (_submitted) ...[
              SuccessBanner(message: context.t('application_saved')),
              const SizedBox(height: 16),
            ],
            FormCard(
              title: context.t('applicant_details'),
              icon: Icons.person_outline_rounded,
              children: [
                _field(_owner, _star('owner_name'), Icons.badge_outlined, required: true),
                _field(_father, _star('father_name'), Icons.family_restroom_outlined, required: true),
                _phone(),
                if (_isTrade) _emailField(),
                _wardDropdown(),
                _field(_mohalla, _star('mohalla'), Icons.location_on_outlined, required: true),
              ],
            ),
            if (_isMutation) ...[
              const SizedBox(height: 14),
              FormCard(
                title: context.t('property_details'),
                icon: Icons.home_work_outlined,
                color: AppColors.gold,
                children: [
                  _select(_star('house_type'), _houseType, AppContent.houseTypes, (v) => _houseType = v),
                  _select(_star('front_road_width'), _roadWidth, AppContent.roadWidths, (v) => _roadWidth = v),
                ],
              ),
            ],
            if (_isTrade) ...[
              const SizedBox(height: 14),
              FormCard(
                title: context.t('licence_details'),
                icon: Icons.storefront_outlined,
                color: AppColors.gold,
                children: [
                  _select(_star('license_type'), _licenseType, AppContent.licenseTypes, (v) => _licenseType = v),
                ],
              ),
            ],
            if (_isBuilding) ...[
              const SizedBox(height: 14),
              FormCard(
                title: context.t('construction_details'),
                icon: Icons.architecture_rounded,
                color: AppColors.navy,
                children: [
                  _field(
                    _floors,
                    _star('floors'),
                    Icons.layers_outlined,
                    required: true,
                    keyboard: TextInputType.number,
                  ),
                  _select(
                    _star('construction_type'),
                    _constructionType,
                    AppContent.houseTypes,
                    (v) => _constructionType = v,
                  ),
                  _select(_star('type_of_use'), _useType, AppContent.useTypes, (v) => _useType = v),
                  _field(
                    _covered,
                    _star('covered_area'),
                    Icons.square_foot_outlined,
                    required: true,
                    keyboard: TextInputType.number,
                  ),
                  _field(
                    _uncovered,
                    _star('uncovered_area'),
                    Icons.crop_free_outlined,
                    required: true,
                    keyboard: TextInputType.number,
                  ),
                  _field(
                    _total,
                    _star('total_area'),
                    Icons.straighten_outlined,
                    required: true,
                    keyboard: TextInputType.number,
                  ),
                ],
              ),
            ],
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                context.t('form_rules'),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.send_rounded),
              label: Text(context.t('submit_application')),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(
    TextEditingController controller,
    String label,
    IconData icon, {
    required bool required,
    TextInputType? keyboard,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        textCapitalization: keyboard == TextInputType.number
            ? TextCapitalization.none
            : TextCapitalization.words,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, size: 20),
        ),
        validator: required
            ? (v) => (v == null || v.trim().isEmpty) ? context.t('field_required') : null
            : null,
      ),
    );
  }

  Widget _phone() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: _mobile,
        keyboardType: TextInputType.phone,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(10),
        ],
        decoration: InputDecoration(
          labelText: _star('mobile_number'),
          prefixIcon: const Icon(Icons.phone_outlined, size: 20),
        ),
        validator: (v) => (v == null || v.length != 10) ? context.t('mobile_invalid') : null,
      ),
    );
  }

  Widget _emailField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: _email,
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
          labelText: _star('email_address'),
          prefixIcon: const Icon(Icons.email_outlined, size: 20),
        ),
        validator: (v) => (v == null || !v.contains('@')) ? context.t('email_invalid') : null,
      ),
    );
  }

  Widget _wardDropdown() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String>(
        // ignore: deprecated_member_use
        value: _ward,
        isExpanded: true,
        decoration: InputDecoration(
          labelText: _star('ward_no_name'),
          prefixIcon: const Icon(Icons.map_outlined, size: 20),
        ),
        items: [
          for (final w in AppContent.wards)
            DropdownMenuItem(value: '${w.number}', child: Text(context.l10n.wardOption(w.number))),
        ],
        onChanged: (v) => setState(() => _ward = v),
        validator: (v) => v == null ? context.t('ward_required') : null,
      ),
    );
  }

  Widget _select(
    String label,
    String? value,
    List<String> items,
    ValueChanged<String?> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String>(
        // ignore: deprecated_member_use
        value: value,
        isExpanded: true,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: const Icon(Icons.list_alt_outlined, size: 20),
        ),
        items: [
          for (final item in items) DropdownMenuItem(value: item, child: Text(context.t(item))),
        ],
        onChanged: (v) => setState(() => onChanged(v)),
        validator: (v) => v == null ? context.t('please_select') : null,
      ),
    );
  }
}
