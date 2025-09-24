import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medilink/models/appointment.dart';

final appointmentsProvider = Provider<List<Appointment>>((ref) {
  // Mock data for now, in a real app this would come from a backend
  return [
    Appointment(
      id: '1',
      doctorName: 'Dr. Sarah Johnson',
      specialty: 'Cardiology',
      dateTime: DateTime.now().add(const Duration(days: 2)),
      status: 'upcoming',
      notes: 'Follow-up appointment for heart condition',
    ),
    Appointment(
      id: '2',
      doctorName: 'Dr. Michael Chen',
      specialty: 'Neurology',
      dateTime: DateTime.now().add(const Duration(days: 5)),
      status: 'upcoming',
      notes: 'Initial consultation for headaches',
    ),
    Appointment(
      id: '3',
      doctorName: 'Dr. Emily Rodriguez',
      specialty: 'Pediatrics',
      dateTime: DateTime.now().subtract(const Duration(days: 2)),
      status: 'completed',
      notes: 'Annual checkup',
    ),
  ];
});
