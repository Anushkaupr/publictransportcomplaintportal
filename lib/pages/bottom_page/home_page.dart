
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const List<Map<String, String>> _recentComplaints = [
    {
      'id': '#TC-107896',
      'title': 'Overcrowding',
      'status': 'Investigating',
      'date': '30/07/2026',
    },
    {
      'id': '#TC-108996',
      'title': 'Rude Driver Behavior',
      'status': 'Resolved',
      'date': '24/07/2026',
    },
    {
      'id': '#TC-233333',
      'title': 'Rude Driver Behavior',
      'status': 'Resolved',
      'date': '24/07/2026',
    },
  ];

  @override
  Widget build(BuildContext context) {
    const darkNavy = Color.fromARGB(255, 39, 66, 105);
    const primaryBlue = Color(0xFF3981E5);
    const background = Color(0xFFEAF4FF);

    return Scaffold(
      backgroundColor: background,
      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            color: darkNavy,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.directions_bus,
                      color: Colors.white,
                      size: 26,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'TransitCare',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.notifications,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Main Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Welcome, Ram 👋',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: darkNavy,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    'Your official account for reporting public transport complaints and feedback.',
                    style: TextStyle(
                      fontSize: 14,
                      color: darkNavy,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Bus Banner
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/images/bus_banner.png',
                      width: double.infinity,
                      height: 220,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Recent Complaints Heading
                  const Text(
                    'Recent Complaints',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: darkNavy,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Complaint List
                  ..._recentComplaints.map((complaint) {
                    final isResolved =
                        complaint['status'] == 'Resolved';

                    final barColor = isResolved
                        ? const Color(0xFF4CAF50)
                        : primaryBlue;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: darkNavy.withOpacity(0.06),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 6,
                            height: 76,
                            decoration: BoxDecoration(
                              color: barColor,
                              borderRadius: const BorderRadius.horizontal(
                                left: Radius.circular(10),
                              ),
                            ),
                          ),

                          const SizedBox(width: 12),

                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 4,
                              ),
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    complaint['id']!,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: darkNavy,
                                    ),
                                  ),

                                  const SizedBox(height: 3),

                                  Text(
                                    '${complaint['title']} - ${complaint['status']}',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: isResolved
                                          ? const Color(0xFF2E7D32)
                                          : primaryBlue,
                                    ),
                                  ),

                                  const SizedBox(height: 3),

                                  Text(
                                    'Submitted: ${complaint['date']}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF8998A8),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
