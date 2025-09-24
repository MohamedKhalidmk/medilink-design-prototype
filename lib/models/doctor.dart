class Review {
  final String comment;
  final String patientName;
  final double rating;
  final DateTime date;

  Review({
    required this.comment,
    required this.patientName,
    required this.rating,
    required this.date,
  });
}

class Doctor {
  final String id;
  final String name;
  final String specialty;
  final String imageUrl;
  final String? bio;
  final String? phone;
  final String? email;
  final double rating;
  final int reviewCount;
  final List<Review>? reviews;
  final String? hospitalAffiliation;
  final List<String>? specializations;
  final List<String>? languages;
  final String? education;
  final Map<String, List<String>>? availability;

  Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
    this.bio,
    this.phone,
    this.email,
    this.reviews,
    this.hospitalAffiliation,
    this.specializations,
    this.languages,
    this.education,
    this.availability,
  });
}
