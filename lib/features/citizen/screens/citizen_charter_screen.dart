import 'package:flutter/material.dart';

import '../../departments/screens/departments_hub_screen.dart';

class CitizenCharterScreen extends StatelessWidget {
  const CitizenCharterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const DepartmentDetailScreen(departmentId: 'citizen_charter');
  }
}
