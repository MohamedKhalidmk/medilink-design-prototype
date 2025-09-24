import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medilink/constants/theme.dart';
import 'package:medilink/models/doctor.dart';

class DoctorProfileScreen extends ConsumerWidget {
  final Doctor doctor;

  const DoctorProfileScreen({super.key, required this.doctor});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Doctor Icon and Name Header
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    const SizedBox(width: 16),
                    const Icon(
                      Icons.medical_services_rounded,
                      color: AppTheme.primaryBlue,
                      size: 32,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Dr. ${doctor.name}',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              // Profile Image
              Center(
                child: Container(
                  width: 200,
                  height: 200,
                  margin: const EdgeInsets.only(bottom: 24),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: NetworkImage(doctor.imageUrl),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                ),
              ),
              // Specialty
              Center(
                child: Text(
                  doctor.specialty,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.primaryBlue,
                  ),
                ),
              ),
              const SizedBox(height: 32),
              // Bio Section
              _buildSection(
                title: 'Bio',
                content:
                    doctor.bio ??
                    'Dr. ${doctor.name} is a renowned ${doctor.specialty.toLowerCase()} with over 15 years of experience in treating heart-related ailments. Their compassionate approach and meticulous attention to detail have earned them numerous accolades.',
              ),
              const SizedBox(height: 24),
              // Contact Information
              _buildSection(
                title: 'Contact Information',
                content: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildContactRow(
                      'Phone:',
                      doctor.phone ?? '+1 (555) 123-4567',
                    ),
                    const SizedBox(height: 8),
                    _buildContactRow(
                      'Email:',
                      doctor.email ??
                          '${doctor.name.toLowerCase().replaceAll(' ', '.')}@medilink.com',
                      isEmail: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Patient Reviews
              _buildSection(
                title: 'Patient Reviews',
                content: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildReviewCard(
                      '"${doctor.name} was very thorough and answered all my questions. I highly recommend them!"',
                      'Sarah L.',
                    ),
                    if (doctor.reviews != null)
                      ...doctor.reviews!.map(
                        (review) => _buildReviewCard(
                          review.comment,
                          review.patientName,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required dynamic content}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 12),
          if (content is String)
            Text(
              content,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
                height: 1.5,
              ),
            )
          else if (content is Widget)
            content,
        ],
      ),
    );
  }

  Widget _buildContactRow(String label, String value, {bool isEmail = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child:
              isEmail
                  ? Text(
                    value,
                    style: const TextStyle(
                      fontSize: 16,
                      color: AppTheme.primaryBlue,
                      decoration: TextDecoration.underline,
                    ),
                  )
                  : Text(
                    value,
                    style: const TextStyle(fontSize: 16, color: Colors.black87),
                  ),
        ),
      ],
    );
  }

  Widget _buildReviewCard(String review, String reviewer) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            review,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black87,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '- $reviewer',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
