
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:public_transport_complaint_portal_app/pages/bottom_page/complaintstatus_page.dart';
import 'package:public_transport_complaint_portal_app/pages/bottom_page/home_page.dart';
import 'package:public_transport_complaint_portal_app/pages/bottom_page/mycomplaints_page.dart';
import 'package:public_transport_complaint_portal_app/pages/bottom_page/profile_page.dart';
import 'package:public_transport_complaint_portal_app/pages/bottom_page/report_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  final List<Widget> lstBottomScreen = const [
    HomePage(),
    MycomplaintsPage(),
    ComplaintstatusPage(),
    ReportPage(),
    ProfilePage(),
  ];

  final List<String> _titles = const [
    'Home',
    'My Complaints',
    'Complaint Status',
    'Report',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        centerTitle: true,
        backgroundColor: const Color(0xFF3981E5),
        foregroundColor: Colors.white,
      ),
      body: lstBottomScreen[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF3981E5),
        unselectedItemColor: const Color(0xFF526A80),
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_late_outlined),
            label: 'My Complaints',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.pending_outlined),
            label: 'Status',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            label: 'Report',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}