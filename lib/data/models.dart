import 'package:flutter/material.dart';

class MenuItem {
  const MenuItem({
    required this.id,
    required this.title,
    required this.icon,
    this.subtitle,
  });

  final String id;
  final String title;
  final IconData icon;
  final String? subtitle;
}

class WardInfo {
  const WardInfo({
    required this.number,
    required this.name,
    required this.houses,
  });

  final int number;
  final String name;
  final int houses;
}

class ContentSection {
  const ContentSection({
    required this.title,
    required this.paragraphs,
    this.bullets = const [],
  });

  final String title;
  final List<String> paragraphs;
  final List<String> bullets;
}

class DepartmentSection {
  const DepartmentSection({
    required this.heading,
    required this.items,
  });

  final String heading;
  final List<String> items;
}

class DepartmentPage {
  const DepartmentPage({
    required this.title,
    this.intro = const [],
    required this.sections,
  });

  final String title;
  final List<String> intro;
  final List<DepartmentSection> sections;
}

class QuickService {
  const QuickService({
    required this.id,
    required this.title,
    required this.icon,
    required this.color,
    this.externalUrl,
  });

  final String id;
  final String title;
  final IconData icon;
  final Color color;
  final String? externalUrl;
}

class LinkItem {
  const LinkItem({
    required this.title,
    required this.description,
    required this.color,
    this.url,
    this.icon,
  });

  final String title;
  final String description;
  final Color color;
  final String? url;
  final IconData? icon;
}

enum NoticeKind { important, tender, press, notification, form }

class NoticeItem {
  const NoticeItem({
    required this.date,
    required this.title,
    this.reference,
    this.isNew = false,
    this.kind = NoticeKind.notification,
    this.snippet,
    this.actionLabel,
    this.closesOn,
    this.icon,
    this.actionRoute,
  });

  final String date;
  final String title;
  final String? reference;
  final bool isNew;
  final NoticeKind kind;
  final String? snippet;
  final String? actionLabel;
  final String? closesOn;
  final IconData? icon;
  final String? actionRoute;
}

class DownloadFormItem {
  const DownloadFormItem({
    required this.title,
    required this.description,
  });

  final String title;
  final String description;
}

class LeadershipPerson {
  const LeadershipPerson({
    required this.name,
    required this.designation,
    required this.imageAsset,
  });

  final String name;
  final String designation;
  final String imageAsset;
}

class WardMember {
  const WardMember({
    required this.wardNumber,
    required this.wardName,
    required this.memberName,
  });

  final int wardNumber;
  final String wardName;
  final String memberName;
}

class HouseLocation {
  const HouseLocation({
    required this.wardId,
    required this.mohalla,
    required this.houseId,
    required this.occupiedBy,
    required this.fatherName,
    required this.latitude,
    required this.longitude,
  });

  final int wardId;
  final String mohalla;
  final String houseId;
  final String occupiedBy;
  final String fatherName;
  final double latitude;
  final double longitude;
}
