import 'package:flutter/material.dart';

import '../../data/app_content.dart';
import '../../data/models.dart';
import '../../features/about/screens/about_hub_screen.dart';
import '../../features/about/screens/house_map_screen.dart';
import '../../features/about/screens/ward_info_screen.dart';
import '../../features/about/screens/ward_member_screen.dart';
import '../../features/citizen/screens/citizen_charter_screen.dart';
import '../../features/contact/screens/contact_hub_screen.dart';
import '../../features/departments/screens/departments_hub_screen.dart';
import '../../features/finance/screens/finance_hub_screen.dart';
import '../../features/gallery/screens/gallery_screen.dart';
import '../../features/more/screens/links_screens.dart';
import '../../features/more/screens/office_info_screen.dart';
import '../../features/notices/screens/notices_hub_screen.dart';
import '../../features/services/screens/service_form_screen.dart';
import '../../features/services/screens/services_hub_screen.dart';
import '../../features/settings/screens/language_screen.dart';
import '../../features/settings/screens/theme_screen.dart';
import '../../features/shell/screens/main_shell.dart';
import '../../features/splash/screens/splash_screen.dart';
import '../../features/taxation/screens/taxation_hub_screen.dart';

abstract final class AppRoutes {
  static const splash = '/';
  static const home = '/home';

  static const aboutHub = '/about';
  static const aboutNp = '/about/np';
  static const wardInfo = '/about/wards';
  static const wardMap = '/about/ward-map';
  static const wardMember = '/about/ward-member';
  static const locationMap = '/about/location';
  static const houseMapView = '/about/location/view';

  static const departmentsHub = '/departments';
  static const departmentDetail = '/departments/detail';

  static const servicesHub = '/services';
  static const serviceForm = '/services/form';
  static const serviceInfo = '/services/info';

  static const taxationHub = '/taxation';
  static const houseId = '/taxation/house-id';
  static const propertyTax = '/taxation/property-tax';

  static const financeHub = '/finance';
  static const financeDetail = '/finance/detail';

  static const citizenCharter = '/citizen-charter';
  static const gallery = '/gallery';
  static const officeInfo = '/office';

  static const noticesHub = '/notices';
  static const tenders = '/notices/tenders';
  static const press = '/notices/press';
  static const notifications = '/notices/notifications';
  static const downloadForms = '/notices/forms';

  static const contactHub = '/contact';
  static const contactDetails = '/contact/details';
  static const grievance = '/contact/grievance';

  static const importantLinks = '/links/important';
  static const citizenServices = '/links/citizen';
  static const directorate = '/links/directorate';
  static const externalLinks = '/links/external';
  static const information = '/information';
  static const infoDetail = '/information/detail';
  static const language = '/settings/language';
  static const theme = '/settings/theme';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _fade(const SplashScreen(), settings);
      case home:
        return _fade(const MainShell(), settings);
      case aboutHub:
        return _slide(const AboutHubScreen(), settings);
      case aboutNp:
        return _slide(const AboutNpScreen(), settings);
      case wardInfo:
        return _slide(const WardInfoScreen(), settings);
      case wardMap:
        return _slide(const WardMapScreen(), settings);
      case wardMember:
        return _slide(const WardMemberScreen(), settings);
      case locationMap:
        return _slide(const LocationMapScreen(), settings);
      case houseMapView:
        final house = settings.arguments as HouseLocation;
        return _slide(HouseMapScreen(house: house), settings);
      case departmentsHub:
        return _slide(const DepartmentsHubScreen(), settings);
      case departmentDetail:
        final id = settings.arguments as String? ?? 'pwd';
        return _slide(DepartmentDetailScreen(departmentId: id), settings);
      case servicesHub:
        return _slide(const ServicesHubScreen(), settings);
      case serviceForm:
        final id = settings.arguments as String? ?? 'grievance';
        return _slide(ServiceFormScreen(serviceId: id), settings);
      case serviceInfo:
        final id = settings.arguments as String? ?? 'jal_nigam';
        return _slide(ServiceInfoScreen(serviceId: id), settings);
      case taxationHub:
        return _slide(const TaxationHubScreen(), settings);
      case houseId:
        return _slide(const HouseIdScreen(), settings);
      case propertyTax:
        return _slide(const PropertyTaxScreen(), settings);
      case financeHub:
        return _slide(const FinanceHubScreen(), settings);
      case financeDetail:
        final id = settings.arguments as String? ?? 'budget';
        return _slide(FinanceDetailScreen(financeId: id), settings);
      case citizenCharter:
        return _slide(const CitizenCharterScreen(), settings);
      case officeInfo:
        return _slide(const OfficeInfoScreen(), settings);
      case gallery:
        return _slide(const GalleryScreen(), settings);
      case noticesHub:
        return _slide(const NoticesHubScreen(), settings);
      case tenders:
        return _slide(
          NoticeListScreen(
            titleKey: 'filter_tenders',
            items: AppContent.tenders,
          ),
          settings,
        );
      case press:
        return _slide(
          NoticeListScreen(
            titleKey: 'press_releases',
            items: AppContent.pressReleases,
          ),
          settings,
        );
      case notifications:
        return _slide(
          NoticeListScreen(
            titleKey: 'notifications',
            items: AppContent.notifications,
          ),
          settings,
        );
      case downloadForms:
        return _slide(const DownloadFormsScreen(), settings);
      case contactHub:
        return _slide(const ContactHubScreen(), settings);
      case contactDetails:
        return _slide(const ContactDetailsScreen(), settings);
      case grievance:
        return _slide(const GrievanceScreen(), settings);
      case importantLinks:
        return _slide(const ImportantLinksScreen(), settings);
      case citizenServices:
        return _slide(const CitizenServicesScreen(), settings);
      case directorate:
        return _slide(const DirectorateNoticesScreen(), settings);
      case externalLinks:
        return _slide(const ExternalLinksScreen(), settings);
      case information:
        return _slide(const InformationHubScreen(), settings);
      case infoDetail:
        final id = settings.arguments as String? ?? 'helpline';
        return _slide(InfoDetailScreen(pageId: id), settings);
      case language:
        return _slide(const LanguageScreen(), settings);
      case theme:
        return _slide(const ThemeScreen(), settings);
      default:
        return _fade(const MainShell(), settings);
    }
  }

  static PageRouteBuilder<dynamic> _fade(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, _, _) => page,
      transitionsBuilder: (_, animation, _, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }

  static PageRouteBuilder<dynamic> _slide(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, _, _) => page,
      transitionsBuilder: (_, animation, _, child) {
        final offset = Tween<Offset>(
          begin: const Offset(0.05, 0),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic));
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(position: offset, child: child),
        );
      },
    );
  }
}
