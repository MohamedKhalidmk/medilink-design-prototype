import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medilink/models/doctor.dart';

class Hospital {
  final String id;
  final String name;
  final String imageUrl;
  final double rating;
  final int reviews;
  final String address;
  final List<String> specialties;
  final String description;

  Hospital({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.reviews,
    required this.address,
    required this.specialties,
    required this.description,
  });
}

final mockDoctorsProvider = Provider<List<Doctor>>((ref) {
  return [
    Doctor(
      id: '1',
      name: 'Sarah Johnson',
      specialty: 'Cardiology',
      imageUrl: 'https://randomuser.me/api/portraits/women/1.jpg',
      rating: 4.8,
      reviewCount: 128,
      bio:
          'Board-certified cardiologist with 15 years of experience in treating heart conditions.',
      phone: '+1 (555) 123-4567',
      email: 'sarah.johnson@medilink.com',
      hospitalAffiliation: 'City General Hospital',
      specializations: ['Cardiology', 'Internal Medicine'],
      languages: ['English', 'Spanish'],
      education: 'MD, Harvard Medical School',
      availability: {
        'Monday': ['09:00', '10:00', '11:00', '14:00', '15:00'],
        'Wednesday': ['09:00', '10:00', '11:00', '14:00', '15:00'],
        'Friday': ['09:00', '10:00', '11:00', '14:00', '15:00'],
      },
    ),
    Doctor(
      id: '2',
      name: 'Michael Chen',
      specialty: 'Neurology',
      imageUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
      rating: 4.9,
      reviewCount: 95,
      bio:
          'Expert neurologist specializing in movement disorders and neuropathic pain.',
      phone: '+1 (555) 234-5678',
      email: 'michael.chen@medilink.com',
      hospitalAffiliation: 'St. Mary\'s Medical Center',
      specializations: ['Neurology', 'Movement Disorders'],
      languages: ['English', 'Mandarin'],
      education: 'MD, Stanford University',
      availability: {
        'Tuesday': ['10:00', '11:00', '13:00', '14:00', '15:00'],
        'Thursday': ['10:00', '11:00', '13:00', '14:00', '15:00'],
        'Saturday': ['10:00', '11:00', '13:00', '14:00', '15:00'],
      },
    ),
    Doctor(
      id: '3',
      name: 'Emily Rodriguez',
      specialty: 'Pediatrics',
      imageUrl: 'https://randomuser.me/api/portraits/women/2.jpg',
      rating: 4.7,
      reviewCount: 156,
      bio:
          'Pediatrician with a focus on preventive care and childhood development.',
      phone: '+1 (555) 345-6789',
      email: 'emily.rodriguez@medilink.com',
      hospitalAffiliation: 'Children\'s Healthcare Center',
      specializations: ['Pediatrics', 'Child Development'],
      languages: ['English', 'Spanish'],
      education: 'MD, Johns Hopkins University',
      availability: {
        'Monday': ['09:00', '10:00', '11:00', '14:00', '15:00'],
        'Wednesday': ['09:00', '10:00', '11:00', '14:00', '15:00'],
        'Friday': ['09:00', '10:00', '11:00', '14:00', '15:00'],
        'Saturday': ['09:00', '10:00', '11:00', '14:00', '15:00'],
      },
    ),
  ];
});

final mockHospitalsProvider = Provider<List<Hospital>>((ref) {
  return [
    Hospital(
      id: '1',
      name: 'City General Hospital',
      imageUrl: 'https://picsum.photos/800/400?random=1',
      rating: 4.6,
      reviews: 245,
      address: '123 Medical Center Drive, City, State 12345',
      specialties: [
        'Cardiology',
        'Neurology',
        'Pediatrics',
        'Oncology',
        'Emergency Medicine',
      ],
      description:
          'A leading healthcare institution providing comprehensive medical services with state-of-the-art facilities.',
    ),
    Hospital(
      id: '2',
      name: 'St. Mary\'s Medical Center',
      imageUrl: 'https://picsum.photos/800/400?random=2',
      rating: 4.8,
      reviews: 189,
      address: '456 Health Avenue, City, State 12345',
      specialties: [
        'Cardiology',
        'Orthopedics',
        'Dermatology',
        'Gastroenterology',
        'Radiology',
      ],
      description:
          'Renowned for excellence in patient care and innovative medical treatments.',
    ),
    Hospital(
      id: '3',
      name: 'Children\'s Healthcare Center',
      imageUrl: 'https://picsum.photos/800/400?random=3',
      rating: 4.9,
      reviews: 167,
      address: '789 Pediatric Way, City, State 12345',
      specialties: [
        'Pediatrics',
        'Neonatology',
        'Pediatric Surgery',
        'Child Psychology',
        'Pediatric Cardiology',
      ],
      description:
          'Specialized care center dedicated to the health and well-being of children.',
    ),
  ];
});
