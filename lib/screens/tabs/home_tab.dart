import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medilink/constants/theme.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeTab extends ConsumerStatefulWidget {
  const HomeTab({super.key});

  @override
  ConsumerState<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends ConsumerState<HomeTab> {
  final int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                // Header
                Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundImage: AssetImage('assets/images/islam.jpg'),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Islam Sonkar',
                          style: GoogleFonts.inter(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.darkBlue,
                          ),
                        ),
                        Text(
                          'Welcome,',
                          style: GoogleFonts.inter(
                            fontSize: 15,
                            color: AppTheme.subtitleColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                // Explore Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 12,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Explore healthcare facilities nearby',
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                          color: AppTheme.textColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Discover nearby healthcare options',
                        style: GoogleFonts.inter(
                          color: AppTheme.subtitleColor,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 14),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: 0.5,
                          minHeight: 7,
                          backgroundColor: AppTheme.lightBackground,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppTheme.primaryBlue,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                // Search Bar
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppTheme.primaryBlue,
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            const SizedBox(width: 12),
                            Icon(Icons.search, color: AppTheme.primaryBlue),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: 'Search for healthcare facilities',
                                  border: InputBorder.none,
                                  hintStyle: GoogleFonts.inter(
                                    color: AppTheme.subtitleColor,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                        color: AppTheme.primaryBlue,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.location_on, color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                // Popular healthcare facilities nearby
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Popular healthcare facilities nearby',
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: AppTheme.textColor,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.arrow_back_ios,
                          size: 18,
                          color: AppTheme.subtitleColor,
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 18,
                          color: AppTheme.subtitleColor,
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 180,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _facilityCard(
                        image: 'assets/images/Al Mehwar.jpg',
                        badge: 'Premium',
                        badgeColor: AppTheme.primaryBlue,
                        title: 'City Hospital',
                        subtitle: '24/7 Emergency',
                        showView: true,
                      ),
                      _facilityCard(
                        image: 'assets/images/Dar Al Fouad Hospital.jpg',
                        badge: 'View',
                        badgeColor: AppTheme.accentCyan,
                        title: 'Emergency Room',
                        subtitle: 'Immediate care',
                        showView: true,
                      ),
                      _facilityCard(
                        image: 'assets/images/Saudi-German-Hospital-Cairo.jpg',
                        badge: 'View',
                        badgeColor: AppTheme.accentPurple,
                        title: 'Central Pharmacy',
                        subtitle: 'Open late',
                        showView: true,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                // Quick healthcare options
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Quick healthcare options',
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: AppTheme.textColor,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.arrow_back_ios,
                          size: 18,
                          color: AppTheme.subtitleColor,
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 18,
                          color: AppTheme.subtitleColor,
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 150,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _quickOptionCard(
                        image: 'assets/images/consult.jpg',
                        title: 'Consult a Doctor',
                        subtitle: 'Video or in-person',
                        showView: true,
                      ),
                      _quickOptionCard(
                        image: 'assets/images/order.jpg',
                        title: 'Order Medication',
                        subtitle: 'Fast delivery',
                        showView: true,
                      ),
                      _quickOptionCard(
                        image: 'assets/images/emergency.jpg',
                        title: 'Emergency Contacts',
                        subtitle: 'Quick access',
                        showView: true,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                // Explore by category
                Text(
                  'Explore by category',
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    color: AppTheme.textColor,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _categoryButton(Icons.local_hospital, 'Hospitals'),
                    _categoryButton(Icons.local_pharmacy, 'Pharmacy'),
                    _categoryButton(Icons.medical_services, 'Doctors'),
                    _categoryButton(Icons.emergency, 'Emergency'),
                  ],
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Facility Card
  Widget _facilityCard({
    required String image,
    required String badge,
    required Color badgeColor,
    required String title,
    required String subtitle,
    bool showView = false,
    bool isNetwork = false,
  }) {
    return Container(
      width: 260,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(18),
                  topRight: Radius.circular(18),
                ),
                child:
                    isNetwork
                        ? Image.network(
                          image,
                          height: 90,
                          width: 260,
                          fit: BoxFit.cover,
                        )
                        : Image.asset(
                          image,
                          height: 90,
                          width: 260,
                          fit: BoxFit.cover,
                        ),
              ),
              Positioned(
                left: 12,
                top: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: badgeColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    badge,
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
              if (showView)
                Positioned(
                  right: 12,
                  top: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.accentCyan,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.star, color: Colors.white, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          'View',
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              title,
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w700,
                fontSize: 14,
                color: AppTheme.textColor,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Text(
              subtitle,
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w400,
                fontSize: 12,
                color: AppTheme.subtitleColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Quick Option Card
  Widget _quickOptionCard({
    required String image,
    required String title,
    required String subtitle,
    bool showView = false,
  }) {
    return Container(
      width: 200,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(18),
              topRight: Radius.circular(18),
            ),
            child: Image.asset(
              image,
              height: 90,
              width: 200,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              title,
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w700,
                fontSize: 14,
                color: AppTheme.textColor,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Text(
              subtitle,
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w400,
                fontSize: 12,
                color: AppTheme.subtitleColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Category Button
  Widget _categoryButton(IconData icon, String title) {
    return Container(
      width: 80,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.lightBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 30, color: AppTheme.primaryBlue),
          const SizedBox(height: 4),
          Text(
            title,
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w600,
              fontSize: 12,
              color: AppTheme.textColor,
            ),
          ),
        ],
      ),
    );
  }
}
