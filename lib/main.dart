import 'package:flutter/material.dart';

void main() {
  runApp(const SarafanApp());
}

class SarafanApp extends StatelessWidget {
  const SarafanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sarafan Test Task',
      theme: _buildAppTheme(),
      home: const TabBarListPage(),
    );
  }

  ThemeData _buildAppTheme() {
    return ThemeData(
      primarySwatch: Colors.blue,
      useMaterial3: true,
    );
  }
}

// Constants
class AppConstants {
  static const int tabCount = 3;
  static const Duration animationDuration = Duration(milliseconds: 100);
  static const double listItemHeight = 100.0;
  
  // Height ratios for responsive design
  static const double tab1HeightRatio = 0.25;
  static const double tab2HeightRatio = 0.3;
  static const double tab3HeightRatio = 0.2;
  
  // Animation values
  static const double scaleBegin = 0.8;
  static const double scaleEnd = 1.0;
  
  // Colors
  static const Color listItemColor = Color(0xFFB3E5FC); // lightBlue[200]
  static const Color tabContentColor = Color(0xFFE57373); // red[300]
  
  // Text styles
  static const TextStyle listItemTextStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );
  
  static const TextStyle tabContentTextStyle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
}

class TabBarListPage extends StatefulWidget {
  const TabBarListPage({super.key});

  @override
  State<TabBarListPage> createState() => _TabBarListPageState();
}

class _TabBarListPageState extends State<TabBarListPage> 
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _initializeTabController();
  }

  void _initializeTabController() {
    _tabController = TabController(
      length: AppConstants.tabCount,
      vsync: this,
    );
    _tabController.addListener(_onTabChanged);
  }

  void _onTabChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          _buildListItem(),
          _buildTabSection(),
          ..._buildBottomListItems(),
        ],
      ),
    );
  }

  Widget _buildListItem() {
    return Container(
      height: AppConstants.listItemHeight,
      width: double.infinity,
      color: AppConstants.listItemColor,
      child: const Center(
        child: Text(
          'List Item',
          style: AppConstants.listItemTextStyle,
        ),
      ),
    );
  }

  Widget _buildTabSection() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildTabBar(),
        _buildAnimatedTabContent(),
      ],
    );
  }

  Widget _buildTabBar() {
    return TabBar(
      controller: _tabController,
      labelColor: Colors.black,
      unselectedLabelColor: Colors.grey,
      indicatorSize: TabBarIndicatorSize.tab,
      tabs: const [
        Tab(text: 'Tab 1'),
        Tab(text: 'Tab 2'),
        Tab(text: 'Tab 3'),
      ],
    );
  }

  Widget _buildAnimatedTabContent() {
    return AnimatedSwitcher(
      duration: AppConstants.animationDuration,
      switchInCurve: Curves.easeInOut,
      switchOutCurve: Curves.easeInOut,
      transitionBuilder: _buildTransition,
      child: _buildCurrentTab(),
    );
  }

  Widget _buildTransition(Widget child, Animation<double> animation) {
    return ScaleTransition(
      scale: Tween<double>(
        begin: AppConstants.scaleBegin,
        end: AppConstants.scaleEnd,
      ).animate(CurvedAnimation(
        parent: animation,
        curve: Curves.elasticOut,
      )),
      child: FadeTransition(
        opacity: animation,
        child: child,
      ),
    );
  }

  Widget _buildCurrentTab() {
    final tabData = _getTabData(_tabController.index);
    
    return Container(
      key: ValueKey(_tabController.index),
      height: MediaQuery.of(context).size.height * tabData.heightRatio,
      color: AppConstants.tabContentColor,
      child: Center(
        child: Text(
          tabData.title,
          style: AppConstants.tabContentTextStyle,
        ),
      ),
    );
  }

  TabData _getTabData(int index) {
    switch (index) {
      case 0:
        return TabData(
          title: 'TabBarView - Tab 1',
          heightRatio: AppConstants.tab1HeightRatio,
        );
      case 1:
        return TabData(
          title: 'TabBarView - Tab 2',
          heightRatio: AppConstants.tab2HeightRatio,
        );
      case 2:
        return TabData(
          title: 'TabBarView - Tab 3',
          heightRatio: AppConstants.tab3HeightRatio,
        );
      default:
        return TabData(
          title: 'Unknown Tab',
          heightRatio: AppConstants.tab1HeightRatio,
        );
    }
  }

  List<Widget> _buildBottomListItems() {
    return List.generate(
      7, // 7 ta list item
      (index) => _buildListItem(),
    );
  }
}

// Data class for tab information
class TabData {
  final String title;
  final double heightRatio;

  const TabData({
    required this.title,
    required this.heightRatio,
  });
}
