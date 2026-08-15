import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../../core/l10n/app_lang.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../data/app_content.dart';
import '../../../data/models.dart';

class LocationMapScreen extends StatefulWidget {
  const LocationMapScreen({super.key});

  @override
  State<LocationMapScreen> createState() => _LocationMapScreenState();
}

class _LocationMapScreenState extends State<LocationMapScreen> {
  final _houseId = TextEditingController();
  String? _ward;
  HouseLocation? _result;
  bool _searched = false;

  @override
  void dispose() {
    _houseId.dispose();
    super.dispose();
  }

  void _search() {
    if (_ward == null || _houseId.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.t('select_ward_house'))),
      );
      return;
    }
    setState(() {
      _searched = true;
      _result = AppContent.findHouse(
        wardId: int.parse(_ward!),
        houseId: _houseId.text,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: context.t('google_map'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          Text(
            context.t('enter_house_id_map'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            // ignore: deprecated_member_use
            value: _ward,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: context.t('ward_number'),
              prefixIcon: const Icon(Icons.my_location_outlined, size: 20),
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
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: context.t('house_id_label'),
              prefixIcon: const Icon(Icons.home_outlined, size: 20),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.houseId),
              child: Text(context.t('know_house_id_q')),
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _search,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.civicNavy,
                minimumSize: const Size.fromHeight(46),
              ),
              child: Text(context.t('search')),
            ),
          ),
          if (_searched) ...[
            const SizedBox(height: 16),
            _Panel(
              title: context.t('search_result'),
              child: _result == null
                  ? Text(
                      context.t('no_house_found'),
                      style: Theme.of(context).textTheme.bodyMedium,
                    )
                  : _ResultTable(
                      house: _result!,
                      onViewMap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.houseMapView,
                        arguments: _result,
                      ),
                    ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ResultTable extends StatelessWidget {
  const _ResultTable({required this.house, required this.onViewMap});

  final HouseLocation house;
  final VoidCallback onViewMap;

  static Color get _border => AppColors.border;
  static Color get _headerBg => AppColors.tableHeader;

  @override
  Widget build(BuildContext context) {
    final rows = <(String, Widget)>[
      (context.t('sn'), _value(context, '1')),
      (context.t('ward_id'), _value(context, '${house.wardId}')),
      (context.t('mohalla_name'), _value(context, context.l10n.wardName(house.wardId))),
      (context.t('house_id_label'), _value(context, house.houseId)),
      (context.t('occupied_by'), _value(context, context.t(house.occupiedBy))),
      (context.t('father_name'), _value(context, house.fatherName)),
      (
        context.t('google_map'),
        Align(
          alignment: Alignment.centerLeft,
          child: FilledButton(
            onPressed: onViewMap,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.linkCyan,
              minimumSize: const Size(72, 36),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(context.t('view')),
          ),
        ),
      ),
    ];

    return Table(
      columnWidths: const {
        0: FlexColumnWidth(1.15),
        1: FlexColumnWidth(1.85),
      },
      border: TableBorder.all(color: _border),
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: [
        for (final row in rows)
          TableRow(
            children: [
              Container(
                color: _headerBg,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                child: Text(
                  row.$1,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: AppColors.ink,
                      ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: row.$2,
              ),
            ],
          ),
      ],
    );
  }

  Widget _value(BuildContext context, String text) {
    return Text(
      text,
      style: Theme.of(context).textTheme.titleSmall,
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        boxShadow: AppShadows.soft,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            color: AppColors.civicNavy,
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                  ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
            child: child,
          ),
        ],
      ),
    );
  }
}

class HouseMapScreen extends StatefulWidget {
  const HouseMapScreen({super.key, required this.house});

  final HouseLocation house;

  @override
  State<HouseMapScreen> createState() => _HouseMapScreenState();
}

class _HouseMapScreenState extends State<HouseMapScreen> {
  bool _showPopup = true;

  @override
  Widget build(BuildContext context) {
    final house = widget.house;
    final point = LatLng(house.latitude, house.longitude);

    return AppScaffold(
      title: context.t('map_view'),
      body: Stack(
        children: [
          FlutterMap(
            options: MapOptions(
              initialCenter: point,
              initialZoom: 16.2,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.prathviganj',
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: point,
                    width: 48,
                    height: 48,
                    alignment: Alignment.bottomCenter,
                    child: GestureDetector(
                      onTap: () => setState(() => _showPopup = true),
                      child: const Icon(Icons.location_on, color: AppColors.marker, size: AppIconSize.pin),
                    ),
                  ),
                ],
              ),
              const SimpleAttributionWidget(
                source: Text('OpenStreetMap'),
              ),
            ],
          ),
          if (_showPopup)
            Align(
              alignment: const Alignment(0, -0.22),
              child: _MapPopup(
                house: house,
                onClose: () => setState(() => _showPopup = false),
              ),
            ),
        ],
      ),
    );
  }
}

class _MapPopup extends StatelessWidget {
  const _MapPopup({required this.house, required this.onClose});

  final HouseLocation house;
  final VoidCallback onClose;

  static Color get _border => AppColors.border;

  @override
  Widget build(BuildContext context) {
    Widget row(String label, String value) {
      return Container(
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: _border)),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 108,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
                child: Text(label, style: Theme.of(context).textTheme.bodySmall),
              ),
            ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
                decoration: BoxDecoration(
                  border: Border(left: BorderSide(color: _border)),
                ),
                child: Text(
                  value,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Material(
      color: Colors.white,
      elevation: 8,
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        width: 268,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 6, 4, 4),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      context.t(house.occupiedBy),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: onClose,
                    icon: const Icon(Icons.close, size: 18),
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: _border),
              ),
              child: Column(
                children: [
                  row(context.t('house_id_label'), house.houseId),
                  row(context.t('mohalla'), context.l10n.wardName(house.wardId)),
                  row(context.t('ward_no'), '${house.wardId}'),
                  row(context.t('nagar_panchayat'), context.t('place_prithviganj')),
                  row(context.t('fact_district'), context.t('district_short')),
                ],
              ),
            ),
            const SizedBox(height: 6),
          ],
        ),
      ),
    );
  }
}
