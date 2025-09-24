import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' show cos, sin, pi;
import '../../constants/theme.dart';

class ChatsTab extends ConsumerStatefulWidget {
  const ChatsTab({super.key});

  @override
  ConsumerState<ChatsTab> createState() => _ChatsTabState();
}

class _ChatsTabState extends ConsumerState<ChatsTab> {
  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final bottomNavBarHeight = 56.0; // Standard bottom nav bar height

    return Scaffold(
      backgroundColor: AppTheme.lightBackground,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // Header
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              sliver: SliverToBoxAdapter(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        _buildBotIcon(),
                        const SizedBox(width: 8),
                        Text(
                          'My Chats',
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(Icons.notifications_none_rounded),
                      color: AppTheme.subtitleColor,
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ),

            // Active Chats Section
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
              sliver: SliverToBoxAdapter(
                child: Text(
                  'Active Chats',
                  style: Theme.of(context).textTheme.displayMedium,
                ),
              ),
            ),

            // Active Chat
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverToBoxAdapter(
                child: _buildChatItem(
                  'Talkie',
                  'Hello Andrew! 👋 I\'m Talkie 🙂\nHow are you today?',
                  '',
                  isActive: true,
                ),
              ),
            ),

            // Ended Chats Header
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 32, 16, 12),
              sliver: SliverToBoxAdapter(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Ended chats',
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        foregroundColor: const Color(0xFF4ECDC4),
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'See all',
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(Icons.arrow_forward, size: 16),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Ended Chats List
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _buildChatItem(
                    'Talkie',
                    'I\'m good too. I\'m reading book 📖 right now 🙂',
                    'Dec 22, 2025',
                    isActive: false,
                    showYou: true,
                  ),
                  _buildChatItem(
                    'Talkie',
                    'Talkie is very sad 😔 today because of an accident 😢',
                    'Dec 21, 2025',
                    isActive: false,
                  ),
                  _buildChatItem(
                    'Talkie',
                    'Hi 👋, How\'re you doing? I\'m ready to accompany your day!',
                    'Dec 20, 2025',
                    isActive: false,
                  ),
                ]),
              ),
            ),

            // Bottom Padding for FAB and Bottom Nav Bar
            SliverPadding(
              padding: EdgeInsets.only(
                bottom: bottomNavBarHeight + bottomPadding + 80,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBotIcon() {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: CustomPaint(painter: BotIconPainter(), size: const Size(32, 32)),
    );
  }

  Widget _buildChatItem(
    String name,
    String message,
    String date, {
    bool isActive = false,
    bool showYou = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.lightBackground,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppTheme.accentBlue,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                'T',
                style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      name,
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textColor,
                      ),
                    ),
                    if (date.isNotEmpty)
                      Text(
                        date,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: AppTheme.subtitleColor,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  showYou ? 'You: $message' : message,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: AppTheme.subtitleColor,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isSelected) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isSelected ? const Color(0xFF4ECDC4) : AppTheme.subtitleColor,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color:
                isSelected ? const Color(0xFF4ECDC4) : AppTheme.subtitleColor,
          ),
        ),
      ],
    );
  }
}

class BotIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = AppTheme.primaryBlue
          ..style = PaintingStyle.fill;

    // Draw center circle
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), 8, paint);

    // Draw smaller circles
    paint.color = AppTheme.accentBlue;
    for (int i = 0; i < 4; i++) {
      final angle = (i * 90) * (pi / 180);
      canvas.drawCircle(
        Offset(
          size.width / 2 + 8 * cos(angle),
          size.height / 2 + 8 * sin(angle),
        ),
        2,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
