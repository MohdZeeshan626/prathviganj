import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import 'models.dart';

/// Static content mirrored from https://npprithviganj.org/ for offline native UI.
abstract final class AppContent {
  static const String appName = 'NP Prithviganj';
  static const String orgName = 'Nagar Panchayat Prithviganj';
  static const String district = 'Pratapgarh, Uttar Pradesh';
  static const String pincode = '230304';

  static const String emailPrimary = 'nppritviganjpbh@gmail.com';
  static const String emailSecondary = 'nppPrithviganj@gmail.com';
  static const String emailNic = 'eonppseohbi-up@nic.in';
  static const String phoneDisplay = '+91 0000000000';
  static const String address =
      'Nagar Panchayat Prithviganj, Pratapgarh (UP) 230304';
  static const String officeHours = 'Monday – Saturday, 10:00 AM – 5:00 PM';
  static const String officeClosedNote = 'Closed on Sundays';
  static const String website = 'https://npprithviganj.org/';
  static const String socialFacebook = 'Nagar Panchayat Prithviganj';
  static const String socialTwitter = 'prithvigan41627';
  static const String socialInstagram = 'nagarpanchayatprithviganj900';
  static const String socialYoutube = '@npprithviganjpbh9411';

  static const String aboutText1 = '''
Nagar Panchayat Prithviganj is located under Sadar Tehsil of Pratapgarh district. It is a newly formed Nagar Panchayat established in 2021-22. It is about 12 km south-east of the district headquarters and about 210 km south-east of Lucknow. It lies at the confluence of the Sai and Bakulahi rivers.
''';

  static const String aboutText2 = '''
The Bakulahi river flows through a large part of the district before joining the Sai river at Prithviganj, which eventually flows into the Gomti and then the Ganga. The town is situated on State Highway 31 between Pratapgarh and Raniganj and has a railway station named Prithviganj.
''';

  static const String aboutText3 = '''
Prithviganj Nagar Panchayat spans from 25°49'47.249" N to 25°53'6.052" N latitude and 81°58'14.721" E to 82°3'28.21" E longitude. It has 15 wards with a total of 6040 houses as per the latest survey.
''';

  static const List<WardInfo> wards = [
    WardInfo(number: 1, name: 'Shivnayakpur', houses: 309),
    WardInfo(number: 2, name: 'Prithaviganj Bazar', houses: 533),
    WardInfo(number: 3, name: 'Rajapur', houses: 506),
    WardInfo(number: 4, name: 'Jamuari', houses: 452),
    WardInfo(number: 5, name: 'Puranpur', houses: 245),
    WardInfo(number: 6, name: 'Pure Hiraman', houses: 516),
    WardInfo(number: 7, name: 'Senani Ji Puram', houses: 341),
    WardInfo(number: 8, name: 'Sansaripur', houses: 465),
    WardInfo(number: 9, name: 'Pure Mohan', houses: 324),
    WardInfo(number: 10, name: 'Sipah Maheri', houses: 369),
    WardInfo(number: 11, name: 'Bhagesara', houses: 550),
    WardInfo(number: 12, name: 'Ghatampur', houses: 269),
    WardInfo(number: 13, name: 'Namak Shayar', houses: 406),
    WardInfo(number: 14, name: 'Bakulahi', houses: 482),
    WardInfo(number: 15, name: 'Auwar', houses: 273),
  ];

  static int get totalHouses => wards.fold(0, (sum, w) => sum + w.houses);

  static const List<QuickService> homeQuickServices = [
    QuickService(
      id: 'property_tax',
      title: 'House Tax',
      icon: Icons.currency_rupee_rounded,
      color: AppColors.gold,
    ),
    QuickService(
      id: 'jansunwai',
      title: 'Jan Sunwai',
      icon: Icons.groups_rounded,
      color: AppColors.primary,
    ),
    QuickService(
      id: 'jal_nigam',
      title: 'Jal Nigam',
      icon: Icons.water_drop_rounded,
      color: AppColors.linkCyan,
    ),
    QuickService(
      id: 'birth_death',
      title: 'Birth / Death',
      icon: Icons.sentiment_satisfied_alt_outlined,
      color: AppColors.navy,
    ),
    QuickService(
      id: 'trade_license',
      title: 'Trade License',
      icon: Icons.storefront_rounded,
      color: AppColors.linkGreen,
    ),
    QuickService(
      id: 'building_permission',
      title: 'Building',
      icon: Icons.apartment_rounded,
      color: AppColors.linkPink,
    ),
  ];

  static const List<QuickService> allCitizenServices = [
    ...homeQuickServices,
    QuickService(
      id: 'house_mutation',
      title: 'House Mutation',
      icon: Icons.home_work_rounded,
      color: AppColors.warning,
    ),
    QuickService(
      id: 'grievance',
      title: 'Grievance',
      icon: Icons.support_agent_rounded,
      color: AppColors.linkPink,
    ),
    QuickService(
      id: 'advertising_tax',
      title: 'Advertising Tax',
      icon: Icons.campaign_outlined,
      color: AppColors.primary,
    ),
    QuickService(
      id: 'road_construction',
      title: 'Road Construction',
      icon: Icons.add_road_rounded,
      color: AppColors.linkBlue,
    ),
    QuickService(
      id: 'know_house_id',
      title: 'House ID',
      icon: Icons.search_rounded,
      color: AppColors.gold,
    ),
    QuickService(
      id: 'citizen_charter',
      title: 'Citizen Charter',
      icon: Icons.menu_book_outlined,
      color: AppColors.linkBlue,
    ),
  ];

  static const List<String> bannerAssets = [
    'assets/images/banner1.jpg',
    'assets/images/banner2.jpg',
    'assets/images/banner3.jpg',
  ];

  static const List<LeadershipPerson> leadership = [
    LeadershipPerson(
      name: 'cm_name',
      designation: 'cm_title',
      imageAsset: 'assets/images/team1.jpg',
    ),
    LeadershipPerson(
      name: 'minister_name',
      designation: 'minister_title',
      imageAsset: 'assets/images/team2.jpg',
    ),
    LeadershipPerson(
      name: 'chairperson_name',
      designation: 'chairperson_title',
      imageAsset: 'assets/images/team3.jpg',
    ),
    LeadershipPerson(
      name: 'eo_name',
      designation: 'eo_title',
      imageAsset: 'assets/images/team4.jpg',
    ),
  ];

  static const List<MenuItem> aboutMenu = [
    MenuItem(
      id: 'about_np',
      title: 'History',
      subtitle: 'About Nagar Panchayat',
      icon: Icons.description_outlined,
    ),
    MenuItem(
      id: 'ward_info',
      title: 'Ward Info',
      subtitle: '15 wards listed',
      icon: Icons.map_outlined,
    ),
    MenuItem(
      id: 'ward_member',
      title: 'Ward Member',
      subtitle: 'Opens member list PDF',
      icon: Icons.groups_outlined,
    ),
    MenuItem(
      id: 'google_map',
      title: 'Google Map',
      subtitle: 'Search House ID on map',
      icon: Icons.place_outlined,
    ),
  ];

  static const List<MenuItem> departmentMenu = [
    MenuItem(id: 'pwd', title: 'Public Works Department', subtitle: 'Roads, lanes and public works', icon: Icons.construction_rounded),
    MenuItem(id: 'phd', title: 'Public Health Department', subtitle: 'Sanitation and public health', icon: Icons.health_and_safety_outlined),
    MenuItem(id: 'tax_dept', title: 'Tax Department', subtitle: 'Assessment and collection', icon: Icons.receipt_long_rounded),
    MenuItem(id: 'major_activity', title: 'Major Activity Department', subtitle: 'Events and civic drives', icon: Icons.campaign_outlined),
    MenuItem(id: 'street_light', title: 'Street Lights', subtitle: 'Public street lighting', icon: Icons.lightbulb_outline_rounded),
    MenuItem(id: 'town_planning', title: 'Town Planning', subtitle: 'Layout and building control', icon: Icons.architecture_rounded),
    MenuItem(id: 'town_development', title: 'Town Development', subtitle: 'Area development works', icon: Icons.location_city_rounded),
    MenuItem(id: 'water_drainage', title: 'Water Drainage', subtitle: 'Water and drainage lines', icon: Icons.water_rounded),
  ];

  static const List<MenuItem> servicesMenu = [
    MenuItem(id: 'house_mutation', title: 'House Mutation', subtitle: 'Apply in-app', icon: Icons.home_work_outlined),
    MenuItem(id: 'trade_license', title: 'Trade & License', subtitle: 'Apply in-app', icon: Icons.badge_outlined),
    MenuItem(id: 'building_permission', title: 'Building Permission', subtitle: 'Apply in-app', icon: Icons.apartment_outlined),
    MenuItem(id: 'advertising_tax', title: 'Advertising Tax', subtitle: 'Rules and process', icon: Icons.campaign_outlined),
    MenuItem(id: 'road_construction', title: 'Road Construction', subtitle: 'Works information', icon: Icons.add_road_rounded),
    MenuItem(id: 'birth_death', title: 'Birth/Death Registration', subtitle: 'Opens CRS portal', icon: Icons.how_to_reg_outlined),
  ];

  static const List<MenuItem> taxationMenu = [
    MenuItem(id: 'know_house_id', title: 'Know Your House ID', icon: Icons.search_rounded),
    MenuItem(id: 'property_tax', title: 'Pay Your Tax', icon: Icons.payments_outlined),
  ];

  static const List<MenuItem> financeMenu = [
    MenuItem(id: 'budget', title: 'Budget', subtitle: 'Annual budget summary', icon: Icons.account_balance_wallet_outlined),
    MenuItem(id: 'audit', title: 'Audit Balance Sheet', subtitle: 'Audit and accounts', icon: Icons.balance_outlined),
  ];

  static const List<MenuItem> noticeMenu = [
    MenuItem(id: 'tenders', title: 'Tenders', subtitle: 'Active and past tenders', icon: Icons.gavel_rounded),
    MenuItem(id: 'press', title: 'Press', subtitle: 'Official press notes', icon: Icons.newspaper_rounded),
    MenuItem(id: 'notifications', title: 'Notifications', subtitle: 'Office notifications', icon: Icons.notifications_active_outlined),
    MenuItem(id: 'download_forms', title: 'Forms', subtitle: 'Application forms', icon: Icons.description_outlined),
  ];

  static const List<MenuItem> contactMenu = [
    MenuItem(id: 'contact_details', title: 'Contact Details', icon: Icons.contact_mail_outlined),
    MenuItem(id: 'grievance', title: 'Grievance', icon: Icons.report_problem_outlined),
  ];

  static const Map<String, DepartmentPage> departments = {
    'pwd': DepartmentPage(
      title: 'pwd',
      intro: ['pwd_intro'],
      sections: [
        DepartmentSection(
          heading: 'key_functions',
          items: ['pwd_b1', 'pwd_b2', 'pwd_b3', 'pwd_b4', 'pwd_b5', 'pwd_b6'],
        ),
      ],
    ),
    'phd': DepartmentPage(
      title: 'phd',
      intro: ['phd_intro'],
      sections: [
        DepartmentSection(
          heading: 'key_functions',
          items: ['phd_b1', 'phd_b2', 'phd_b3', 'phd_b4', 'phd_b5', 'phd_b6', 'phd_b7', 'phd_b8'],
        ),
      ],
    ),
    'tax_dept': DepartmentPage(
      title: 'tax_dept',
      intro: ['taxd_intro'],
      sections: [
        DepartmentSection(
          heading: 'key_functions',
          items: ['taxd_b1', 'taxd_b2', 'taxd_b3', 'taxd_b4', 'taxd_b5', 'taxd_b6', 'taxd_b7'],
        ),
      ],
    ),
    'major_activity': DepartmentPage(
      title: 'major_activity',
      intro: ['maj_intro'],
      sections: [
        DepartmentSection(
          heading: 'key_functions',
          items: ['maj_b1', 'maj_b2', 'maj_b3', 'maj_b4', 'maj_b5'],
        ),
      ],
    ),
    'street_light': DepartmentPage(
      title: 'street_light',
      intro: ['sl_intro'],
      sections: [
        DepartmentSection(
          heading: 'key_functions',
          items: ['sl_b1', 'sl_b2', 'sl_b3', 'sl_b4'],
        ),
      ],
    ),
    'town_planning': DepartmentPage(
      title: 'town_planning',
      intro: ['tp_intro'],
      sections: [
        DepartmentSection(
          heading: 'key_functions',
          items: ['tp_b1', 'tp_b2', 'tp_b3', 'tp_b4', 'tp_b5'],
        ),
      ],
    ),
    'town_development': DepartmentPage(
      title: 'town_development',
      intro: ['td_intro'],
      sections: [
        DepartmentSection(
          heading: 'centralized_work',
          items: ['td_c1', 'td_c2', 'td_c3', 'td_c4', 'td_c5'],
        ),
        DepartmentSection(
          heading: 'decentralized_work',
          items: ['td_d1', 'td_d2', 'td_d3', 'td_d4'],
        ),
      ],
    ),
    'water_drainage': DepartmentPage(
      title: 'water_drainage',
      intro: ['wd_intro'],
      sections: [
        DepartmentSection(
          heading: 'mandate',
          items: ['wd_b1', 'wd_b2', 'wd_b3', 'wd_b4'],
        ),
      ],
    ),
    'citizen_charter': DepartmentPage(
      title: 'citizen_charter',
      intro: ['charter_p1', 'charter_p2'],
      sections: [
        DepartmentSection(
          heading: 'charter_aims',
          items: [
            'charter_b1',
            'charter_b2',
            'charter_b3',
            'charter_b4',
            'charter_b5',
            'charter_b6',
            'charter_b7',
          ],
        ),
        DepartmentSection(
          heading: 'charter_delay_title',
          items: ['ga1', 'ga2', 'ga3', 'ga4', 'ga5'],
        ),
      ],
    ),
  };

  static const Map<String, ContentSection> serviceInfo = {
    'jal_nigam': ContentSection(
      title: 'jal_nigam',
      paragraphs: ['svc_jal_p'],
    ),
    'advertising_tax': ContentSection(
      title: 'advertising_tax',
      paragraphs: ['svc_ad_p'],
      bullets: ['svc_ad_b1', 'svc_ad_b2', 'svc_ad_b3', 'svc_ad_b4', 'svc_ad_b5'],
    ),
    'road_construction': ContentSection(
      title: 'road_construction',
      paragraphs: ['svc_road_p1', 'svc_road_p2'],
      bullets: ['svc_road_b1', 'svc_road_b2', 'svc_road_b3', 'svc_road_b4'],
    ),
  };

  static const List<LinkItem> importantLinks = [
    LinkItem(
      title: 'il_enagar',
      description: 'il_enagar_d',
      color: AppColors.gold,
      url: 'http://e-nagarsewaup.gov.in/',
      icon: Icons.language_rounded,
    ),
    LinkItem(
      title: 'il_udd',
      description: 'il_udd_d',
      color: AppColors.primary,
      url: 'http://urbandevelopment.up.nic.in/',
      icon: Icons.location_city_outlined,
    ),
    LinkItem(
      title: 'il_uponline',
      description: 'il_uponline_d',
      color: AppColors.linkGreen,
      url: 'http://uponline.up.nic.in/',
      icon: Icons.public_rounded,
    ),
    LinkItem(
      title: 'il_smart',
      description: 'il_smart_d',
      color: AppColors.linkBlue,
      url: 'https://smartcities.gov.in/',
      icon: Icons.apartment_outlined,
    ),
    LinkItem(
      title: 'il_amrut',
      description: 'il_amrut_d',
      color: AppColors.primary,
      url: 'http://amrut.gov.in/content/',
      icon: Icons.water_drop_outlined,
    ),
    LinkItem(
      title: 'il_urbansoft',
      description: 'il_urbansoft_d',
      color: AppColors.gold,
      url: 'https://e-nagarsewaup.gov.in/mpr/',
      icon: Icons.computer_outlined,
    ),
    LinkItem(
      title: 'il_sbm',
      description: 'il_sbm_d',
      color: AppColors.linkGreen,
      url: 'https://sbmurban.org/',
      icon: Icons.cleaning_services_outlined,
    ),
    LinkItem(
      title: 'il_nhrc',
      description: 'il_nhrc_d',
      color: AppColors.linkBlue,
      url: 'https://localbodies.up.nic.in/pdf/advisory.pdf',
      icon: Icons.gavel_outlined,
    ),
  ];

  static const List<LinkItem> citizenServices = [
    LinkItem(
      title: 'cs_birth',
      description: 'cs_birth_d',
      color: AppColors.linkGreen,
      url: 'https://e-nagarsewaup.gov.in/ulbapps/death_birth/citizenBirthVerification.action',
      icon: Icons.child_care_outlined,
    ),
    LinkItem(
      title: 'cs_death',
      description: 'cs_death_d',
      color: AppColors.gold,
      url: 'https://e-nagarsewaup.gov.in/ulbapps/death_birth/citizenDeathVerification.action',
      icon: Icons.person_off_outlined,
    ),
    LinkItem(
      title: 'cs_license',
      description: 'cs_license_d',
      color: AppColors.primary,
      url: 'https://e-nagarsewaup.gov.in/ulbapps/licenses/licenses/licenseCheck.action',
      icon: Icons.verified_outlined,
    ),
    LinkItem(
      title: 'cs_hospitals',
      description: 'cs_hospitals_d',
      color: AppColors.linkCyan,
      url: 'https://e-nagarsewaup.gov.in/ulbapps/OnlineUser/hospitallist_dist.jsp',
      icon: Icons.local_hospital_outlined,
    ),
    LinkItem(
      title: 'cs_track_g',
      description: 'cs_track_g_d',
      color: AppColors.linkPink,
      url: 'https://e-nagarsewaup.gov.in/ulbapps/Grievance/onlineGrievanceStatus.jsp',
      icon: Icons.track_changes_rounded,
    ),
    LinkItem(
      title: 'cs_rti_track',
      description: 'cs_rti_track_d',
      color: AppColors.linkGreen,
      url: 'https://e-nagarsewaup.gov.in/ulbapps/OnlineUser/rti_citizen_stat.jsp',
      icon: Icons.find_in_page_outlined,
    ),
    LinkItem(
      title: 'cs_rti_fill',
      description: 'cs_rti_fill_d',
      color: AppColors.linkBlue,
      url: 'https://rtionline.up.gov.in/guidelines.php?lan=M',
      icon: Icons.edit_note_rounded,
    ),
    LinkItem(
      title: 'cs_appeal1',
      description: 'cs_appeal1_d',
      color: AppColors.gold,
      url: 'https://rtionline.up.gov.in/guidelinesappeal.php?lan=M',
      icon: Icons.assignment_outlined,
    ),
    LinkItem(
      title: 'cs_appeal2',
      description: 'cs_appeal2_d',
      color: AppColors.primary,
      url: 'https://upsic.up.gov.in/cispu/citizen',
      icon: Icons.balance_outlined,
    ),
  ];

  static const List<LinkItem> directorateNotices = [
    LinkItem(
      title: 'dn_orders',
      description: 'dn_orders_d',
      color: AppColors.primary,
      url: 'https://localbodies.up.nic.in/download-pdfs.html',
      icon: Icons.description_outlined,
    ),
    LinkItem(
      title: 'dn_finance',
      description: 'dn_finance_d',
      color: AppColors.linkBlue,
      url: 'https://localbodies.up.nic.in/download-pdfs-two.html',
      icon: Icons.account_balance_wallet_outlined,
    ),
    LinkItem(
      title: 'dn_service',
      description: 'dn_service_d',
      color: AppColors.linkGreen,
      url: 'https://localbodies.up.nic.in/download-pdfs-three.html',
      icon: Icons.work_outline_rounded,
    ),
    LinkItem(
      title: 'dn_ads',
      description: 'dn_ads_d',
      color: AppColors.gold,
      url: 'https://localbodies.up.nic.in/download-pdfs-four.html',
      icon: Icons.campaign_outlined,
    ),
    LinkItem(
      title: 'dn_amrut',
      description: 'dn_amrut_d',
      color: AppColors.linkCyan,
      url: 'https://localbodies.up.nic.in/download-pdfs-six.html',
      icon: Icons.location_city_outlined,
    ),
    LinkItem(
      title: 'dn_sbm',
      description: 'dn_sbm_d',
      color: AppColors.primary,
      url: 'https://localbodies.up.nic.in/download-pdfs-seven.html',
      icon: Icons.cleaning_services_outlined,
    ),
    LinkItem(
      title: 'dn_pmu',
      description: 'dn_pmu_d',
      color: AppColors.linkPink,
      url: 'https://localbodies.up.nic.in/download-pdfs-eight.html',
      icon: Icons.hub_outlined,
    ),
    LinkItem(
      title: 'dn_old',
      description: 'dn_old_d',
      color: AppColors.linkBlue,
      url: 'https://localbodies.up.nic.in/download-pdfs-nine.html',
      icon: Icons.archive_outlined,
    ),
    LinkItem(
      title: 'dn_slb',
      description: 'dn_slb_d',
      color: AppColors.primary,
      url: 'https://localbodies.up.nic.in/slb.html',
      icon: Icons.insights_outlined,
    ),
    LinkItem(
      title: 'dn_swm',
      description: 'dn_swm_d',
      color: AppColors.linkGreen,
      url: 'https://localbodies.up.nic.in/SWN_NOTICE.html',
      icon: Icons.rule_folder_outlined,
    ),
  ];

  static const List<LinkItem> externalLinks = [
    LinkItem(title: 'ext_roadways', description: 'ext_roadways_d', color: AppColors.primary, url: 'http://www.upsrtc.com/', icon: Icons.directions_bus_filled_outlined),
    LinkItem(title: 'ext_railways', description: 'ext_railways_d', color: AppColors.linkBlue, url: 'http://www.indianrail.gov.in/train_Schedule.html', icon: Icons.train_outlined),
    LinkItem(title: 'ext_hc', description: 'ext_hc_d', color: AppColors.navy, url: 'http://www.allahabadhighcourt.in/indexhigh.html', icon: Icons.account_balance_outlined),
    LinkItem(title: 'ext_sec', description: 'ext_sec_d', color: AppColors.gold, url: 'http://sec.up.nic.in/site/', icon: Icons.how_to_vote_outlined),
    LinkItem(title: 'ext_nrega', description: 'ext_nrega_d', color: AppColors.linkGreen, url: 'http://nrega.nic.in', icon: Icons.handshake_outlined),
    LinkItem(title: 'ext_scholarship', description: 'ext_scholarship_d', color: AppColors.linkCyan, url: 'http://scholarship.up.nic.in/', icon: Icons.school_outlined),
    LinkItem(title: 'ext_bor', description: 'ext_bor_d', color: AppColors.primary, url: 'http://bor.up.nic.in', icon: Icons.account_balance_wallet_outlined),
    LinkItem(title: 'ext_bhulekh', description: 'ext_bhulekh_d', color: AppColors.linkGreen, url: 'http://upbhulekh.gov.in/', icon: Icons.map_outlined),
    LinkItem(title: 'ext_revsoft', description: 'ext_revsoft_d', color: AppColors.linkBlue, url: 'http://bor.up.nic.in/revenuesoft/login.aspx', icon: Icons.login_rounded),
    LinkItem(title: 'ext_edistrict', description: 'ext_edistrict_d', color: AppColors.gold, url: 'http://edistrict.up.nic.in', icon: Icons.badge_outlined),
    LinkItem(title: 'ext_blood', description: 'ext_blood_d', color: AppColors.linkPink, url: 'http://sbtcup.org/regblooddonor.php', icon: Icons.bloodtype_outlined),
    LinkItem(title: 'ext_india', description: 'ext_india_d', color: AppColors.navy, url: 'http://india.gov.in', icon: Icons.public_rounded),
    LinkItem(title: 'ext_treasury', description: 'ext_treasury_d', color: AppColors.primary, url: 'http://treasuries.up.nic.in/', icon: Icons.savings_outlined),
    LinkItem(title: 'ext_rahat', description: 'ext_rahat_d', color: AppColors.warning, url: 'http://rahat.up.nic.in/', icon: Icons.volunteer_activism_outlined),
    LinkItem(title: 'ext_nic', description: 'ext_nic_d', color: AppColors.linkCyan, url: 'http://www.nic.in/', icon: Icons.computer_outlined),
    LinkItem(title: 'ext_secc', description: 'ext_secc_d', color: AppColors.linkBlue, url: 'http://secc.gov.in/welcome', icon: Icons.groups_outlined),
  ];

  static const List<LinkItem> importantSites = [
    LinkItem(title: 'site_datagov', description: 'site_datagov_d', color: AppColors.linkBlue, url: 'https://data.gov.in/'),
    LinkItem(title: 'site_incredible', description: 'site_incredible_d', color: AppColors.gold, url: 'https://incredibleindia.org/'),
    LinkItem(title: 'site_makein', description: 'site_makein_d', color: AppColors.primary, url: 'http://www.makeinindia.com/home'),
    LinkItem(title: 'site_skill', description: 'site_skill_d', color: AppColors.linkCyan, url: 'https://www.skillindiadigital.gov.in/home'),
    LinkItem(title: 'site_jjm', description: 'site_jjm_d', color: AppColors.linkBlue, url: 'https://jaljeevanmission.gov.in/'),
    LinkItem(title: 'site_mygov', description: 'site_mygov_d', color: AppColors.linkGreen, url: 'https://www.mygov.in/'),
    LinkItem(title: 'site_pmnrf', description: 'site_pmnrf_d', color: AppColors.primary, url: 'https://www.pmnrf.gov.in/'),
    LinkItem(title: 'site_pmo', description: 'site_pmo_d', color: AppColors.navy, url: 'http://www.pmindia.gov.in/en/'),
    LinkItem(title: 'site_india', description: 'site_india_d', color: AppColors.linkBlue, url: 'https://www.india.gov.in/'),
    LinkItem(title: 'site_digital', description: 'site_digital_d', color: AppColors.linkCyan, url: 'http://www.digitalindia.gov.in/'),
  ];

  static const String jansunwaiUrl = 'https://jansunwai.up.nic.in/';
  static const String jalNigamUrl = 'https://jn.upsdc.gov.in/';
  static const String birthDeathUrl = 'https://dc.crsorgi.gov.in/crs/home';

  static const Map<String, ContentSection> informationPages = {
    'helpline': ContentSection(
      title: 'Helpline',
      paragraphs: [
        'For civic issues in Nagar Panchayat Prithviganj, contact the office during working hours or file a grievance from this app.',
      ],
      bullets: [
        'Office: Nagar Panchayat Prithviganj, Pratapgarh (UP) 230304',
        'Email: nppritviganjpbh@gmail.com',
        'Use the Grievance form in this app for Light, Water, Road, Sewer, Park and other complaints',
      ],
    ),
    'rescue': ContentSection(
      title: 'Rescue & Relief',
      paragraphs: [
        'Disaster response and relief in Uttar Pradesh is coordinated through district administration and the Rahat portal. Nagar Panchayat supports local civic arrangements during emergencies.',
      ],
      bullets: [
        'Contact the Nagar Panchayat office for local civic support',
        'District administration handles rescue operations',
        'Rahat portal is used for state disaster-relief services',
      ],
    ),
    'application_status': ContentSection(
      title: 'Check Application Status',
      paragraphs: [
        'Applications submitted through this app are recorded locally. For mutation, trade licence, building permission and tax, confirm the latest status at the Nagar Panchayat counter with your name, ward and application details.',
        'Online E-Nagar Seva applications can be tracked from Citizen Services after you confirm opening the external website.',
      ],
    ),
    'appointment': ContentSection(
      title: 'Office Appointment',
      paragraphs: [
        'Visit the Nagar Panchayat office during working hours for tax, mutation, licence and certificate related work. Carry House ID / ownership documents.',
      ],
      bullets: [
        'Working days: Monday to Saturday (as notified by the office)',
        'Carry original documents and a photocopy set',
        'For online certificates, use Citizen Services links after confirmation',
      ],
    ),
    'right_to_service': ContentSection(
      title: 'Right to Service',
      paragraphs: [
        'Citizen charter timelines and accountability for delayed grievance disposal are published in this app under Citizen Charter.',
        'You may also use the in-app grievance form or E-Nagar Seva (after confirmation) to file and track complaints.',
      ],
    ),
  };

  static List<WardMember> get wardMembers => [
        for (final w in wards)
          WardMember(
            wardNumber: w.number,
            wardName: w.name,
            memberName: 'ward_member_placeholder',
          ),
      ];

  static HouseLocation? findHouse({required int wardId, required String houseId}) {
    final id = houseId.trim();
    if (id.isEmpty) return null;
    WardInfo? ward;
    for (final w in wards) {
      if (w.number == wardId) {
        ward = w;
        break;
      }
    }
    if (ward == null) return null;

    final houseNo = int.tryParse(id);
    if (houseNo == null || houseNo < 1 || houseNo > ward.houses) return null;

    final seed = houseNo;
    final lat = mapInfo.latitude + (ward.number * 0.00115) - 0.009 + ((seed % 17) * 0.00008);
    final lng = mapInfo.longitude + ((ward.number % 6) * 0.0014) - 0.004 + ((seed % 13) * 0.00007);

    return HouseLocation(
      wardId: ward.number,
      mohalla: ward.name,
      houseId: id,
      occupiedBy: 'details_at_office',
      fatherName: '—',
      latitude: lat,
      longitude: lng,
    );
  }

  static const List<NoticeItem> tenders = [
    NoticeItem(
      date: '2025-05-26',
      title: 'notice_tender_title',
      reference: 'notice_tender_ref',
      kind: NoticeKind.tender,
      snippet: 'notice_tender_snippet',
      actionLabel: 'notice_tender_action',
      closesOn: '2025-06-15',
    ),
  ];

  static const List<NoticeItem> pressReleases = [
    NoticeItem(
      date: '2025-05-20',
      title: 'notice_gaushala_title',
      isNew: true,
      kind: NoticeKind.press,
      snippet: 'notice_gaushala_snippet',
      actionLabel: 'notice_gaushala_action',
    ),
    NoticeItem(
      date: '2025-04-15',
      title: 'notice_upid_title',
      kind: NoticeKind.important,
      snippet: 'notice_upid_snippet',
      actionLabel: 'notice_upid_action',
      isNew: true,
    ),
    NoticeItem(
      date: '2025-04-10',
      title: 'notice_gaushala_title',
      kind: NoticeKind.press,
      snippet: 'notice_gaushala_old_snippet',
      actionLabel: 'notice_gaushala_action',
    ),
  ];

  static const List<NoticeItem> latestNews = pressReleases;

  static const List<NoticeItem> notifications = [
    NoticeItem(
      date: '2025-05-20',
      title: 'notice_gaushala_alert_title',
      kind: NoticeKind.notification,
      snippet: 'notice_gaushala_alert_snippet',
      actionLabel: 'read_details',
      icon: Icons.pets_outlined,
    ),
    NoticeItem(
      date: '2025-04-15',
      title: 'notice_upid_alert_title',
      kind: NoticeKind.notification,
      snippet: 'notice_upid_alert_snippet',
      actionLabel: 'pay_now',
      icon: Icons.calendar_month_outlined,
      actionRoute: '/taxation/property-tax',
    ),
  ];

  static List<NoticeItem> get noticeFeed {
    final forms = [
      for (final form in downloadForms)
        NoticeItem(
          date: '',
          title: form.title,
          kind: NoticeKind.form,
          snippet: form.description,
          actionLabel: 'collect_at_office',
          icon: Icons.description_outlined,
        ),
    ];
    final items = [...tenders, ...pressReleases, ...notifications, ...forms];
    items.sort((a, b) => b.date.compareTo(a.date));
    return items;
  }

  static const List<DownloadFormItem> downloadForms = [
    DownloadFormItem(
      title: 'form_house_mutation',
      description: 'form_house_mutation_d',
    ),
    DownloadFormItem(
      title: 'form_trade',
      description: 'form_trade_d',
    ),
    DownloadFormItem(
      title: 'form_building',
      description: 'form_building_d',
    ),
    DownloadFormItem(
      title: 'form_grievance',
      description: 'form_grievance_d',
    ),
  ];

  static const List<String> galleryAssets = [
    'assets/images/banner1.jpg',
    'assets/images/banner2.jpg',
    'assets/images/banner3.jpg',
    'assets/images/team1.jpg',
    'assets/images/team2.jpg',
    'assets/images/team3.jpg',
    'assets/images/team4.jpg',
    'assets/images/logo.jpg',
  ];

  static const ContentSection budgetInfo = ContentSection(
    title: 'Budget',
    paragraphs: [
      'The annual budget of Nagar Panchayat Prithviganj is available at the office. Detailed budget documents can be obtained from the Executive Officer office.',
      'Citizens can contact the office during working hours for budget-related information.',
    ],
  );

  static const ContentSection auditInfo = ContentSection(
    title: 'Audit Balance Sheet',
    paragraphs: [
      'Audit balance sheets and financial details are available at the Nagar Panchayat office. Citizens can view details during office hours for transparency.',
    ],
  );

  static const List<String> houseTypes = [
    'ht_kachcha',
    'ht_pakka',
    'ht_rcc',
    'ht_acc',
    'ht_tin',
    'ht_pakka_kachcha',
    'ht_pakka_tin',
    'ht_kachcha_tin',
  ];

  static const List<String> roadWidths = [
    'rw_kachcha_5',
    'rw_kachcha_10',
    'rw_inter_10',
    'rw_inter_12',
    'rw_inter_15',
    'rw_damar_8',
    'rw_damar_10',
    'rw_damar_12',
    'rw_damar_15',
    'rw_damar_18',
    'rw_damar_20',
    'rw_damar_24',
    'rw_damar_40',
  ];

  static const List<String> licenseTypes = [
    'lt_trade',
    'lt_shop',
    'lt_other',
  ];

  static const List<String> useTypes = [
    'ut_residential',
    'ut_commercial',
    'ut_rented',
    'ut_res_com',
    'ut_res_rent',
    'ut_com_rent',
  ];

  static const List<String> grievanceSubjects = [
    'Light',
    'Water',
    'Road',
    'Sewer',
    'Park',
    'Other',
  ];

  static const List<String> financialYears = ['2025-26', '2026-27'];

  static const MapInfo mapInfo = MapInfo(
    latitude: 25.851,
    longitude: 82.01,
    label: 'Nagar Panchayat Prithviganj',
    description:
        'Located on State Highway 31 between Pratapgarh and Raniganj. Near Prithviganj railway station. Confluence area of Sai and Bakulahi rivers.',
  );
}

class MapInfo {
  const MapInfo({
    required this.latitude,
    required this.longitude,
    required this.label,
    required this.description,
  });

  final double latitude;
  final double longitude;
  final String label;
  final String description;
}
