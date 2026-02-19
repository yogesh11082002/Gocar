import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CleaningHistoryPage extends StatelessWidget {
  const CleaningHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF1F2937), size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Service History',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF111827),
          ),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: const Color(0xFFE5E7EB), height: 1),
        ),
      ),
      body: Column(
        children: [
          // Filter Row
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            color: Colors.white,
            child: Row(
              children: [
                _buildFilterChip('All', true),
                const SizedBox(width: 8),
                _buildFilterChip('Completed', false),
                const SizedBox(width: 8),
                _buildFilterChip('Missed', false),
              ],
            ),
          ),
          
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                // Today
                Text(
                  'Today',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF6B7280),
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 12),
                _buildHistoryCard(
                  status: 'Completed',
                  statusColor: const Color(0xFF22C55E),
                  statusBg: const Color(0xFFDCFCE7),
                  time: '7:15 AM',
                  serviceType: 'Exterior Clean',
                  cleanerName: 'Rajesh Kumar',
                  hasPhoto: true,
                  thumbUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSrQY9RaGIGtMbJE1VePWT9v5h1pDGySLvAnA&s',
                ),
                _buildTimelineLine(),
                _buildHistoryCard(
                  status: 'Completed',
                  statusColor: const Color(0xFF22C55E),
                  statusBg: const Color(0xFFDCFCE7),
                  time: '7:20 AM',
                  serviceType: 'Exterior + Mats',
                  cleanerName: 'Rajesh Kumar',
                  hasPhoto: false,
                  thumbUrl: '',
                ),
                
                const SizedBox(height: 24),
                
                // Yesterday
                Text(
                  'Yesterday',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF6B7280),
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 12),
                _buildHistoryCard(
                  status: 'Completed',
                  statusColor: const Color(0xFF22C55E),
                  statusBg: const Color(0xFFDCFCE7),
                  time: '7:20 AM',
                  serviceType: 'Exterior + Mats',
                  cleanerName: 'Rajesh Kumar',
                  hasPhoto: true,
                  thumbUrl: 'https://ds-prod.citroen.in/static-assets/ds-static/s3fs-public/2025-08/C3_X_HP_section_640x1120.jpg?gaw_sY7squ.6L52gCTPirZ9kyC9VqYeY',
                ),

                 const SizedBox(height: 24),
                
                // Earlier
                Text(
                  '25 Oct 2023',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF6B7280),
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 12),
                 _buildHistoryCard(
                  status: 'Missed',
                  statusColor: const Color(0xFFEF4444), // red
                  statusBg: const Color(0xFFFEE2E2),
                  time: '-- : --',
                  serviceType: 'Exterior Clean',
                  cleanerName: 'Auto-assigned',
                  hasPhoto: false,
                  note: 'Car not found at location',
                ),
                 const SizedBox(height: 12),
                 _buildHistoryCard(
                  status: 'Completed',
                  statusColor: const Color(0xFF22C55E),
                  statusBg: const Color(0xFFDCFCE7),
                  time: '7:30 AM',
                  serviceType: 'Deep Interior Clean',
                  cleanerName: 'Sunil Verma',
                  hasPhoto: true,
                  thumbUrl: 'https://www.spinny.com/blog/wp-content/uploads/2024/09/videoframe_0.webp',
                  isExtraService: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF1F2937) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? const Color(0xFF1F2937) : const Color(0xFFE5E7EB),
        ),
      ),
      child: Text(
        label,
        style: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: isSelected ? Colors.white : const Color(0xFF374151),
        ),
      ),
    );
  }

  Widget _buildTimelineLine() {
    return Container(
      margin: const EdgeInsets.only(left: 36),
      width: 2,
      height: 24,
      color: const Color(0xFFE5E7EB),
    );
  }

  Widget _buildHistoryCard({
    required String status,
    required Color statusColor,
    required Color statusBg,
    required String time,
    required String serviceType,
    required String cleanerName,
    bool hasPhoto = false,
    String? thumbUrl,
    String? note,
    bool isExtraService = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: isExtraService ? Border.all(color: const Color(0xFFBFDBFE), width: 1) : Border.all(color: Colors.transparent),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline Indicator
          Column(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isExtraService ? const Color(0xFFEFF6FF) : const Color(0xFFF3F4F6),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isExtraService ? Icons.stars : Icons.check_circle,
                  color: isExtraService ? const Color(0xFF3B82F6) : const Color(0xFF9CA3AF),
                  size: 20,
                ),
              ),
              if (hasPhoto) ...[
                const SizedBox(height: 8),
                Container(
                  width: 2,
                  height: 32,
                  color: const Color(0xFFE5E7EB),
                ),
              ],
            ],
          ),
          const SizedBox(width: 16),
          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      time,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF111827),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: statusBg,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        status,
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: statusColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  serviceType,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: const Color(0xFF4B5563),
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.person_outline, size: 14, color: const Color(0xFF9CA3AF)),
                    const SizedBox(width: 4),
                    Text(
                      cleanerName,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: const Color(0xFF9CA3AF),
                      ),
                    ),
                  ],
                ),
                
                if (note != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    note,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: const Color(0xFFEF4444),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],

                if (hasPhoto && thumbUrl != null) ...[
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      thumbUrl,
                      height: 80,
                      width: 120,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: 80,
                        width: 120,
                        color: Colors.grey[200],
                        child: const Icon(Icons.broken_image, size: 20, color: Colors.grey),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
