part of 'complaint_cubit.dart';

sealed class ComplaintState {}

final class ComplaintInitial extends ComplaintState {}

final class ComplaintLoading extends ComplaintState {}

final class ComplaintError extends ComplaintState {
  final String message;

  ComplaintError(this.message);
}

final class ComplaintSuccess extends ComplaintState {
  final String message;

  ComplaintSuccess(this.message);
}

final class ComplaintLoaded extends ComplaintState {
  final String? classroom;
  final String? complaintType;
  final String contactPreference;
  final DateTime? incidentDate;
  final bool calledBefore;

  ComplaintLoaded({
    required this.classroom,
    required this.complaintType,
    this.contactPreference = 'call',
    required this.incidentDate,
    required this.calledBefore,
  });

  ComplaintLoaded copyWith({
    ValueGetter<String?>? classroom,
    ValueGetter<String?>? complaintType,
    String? contactPreference,
    ValueGetter<DateTime?>? incidentDate,
    bool? calledBefore,
  }) {
    return ComplaintLoaded(
      classroom: classroom != null ? classroom() : this.classroom,
      complaintType: complaintType != null
          ? complaintType()
          : this.complaintType,
      contactPreference: contactPreference ?? this.contactPreference,
      incidentDate: incidentDate != null ? incidentDate() : this.incidentDate,
      calledBefore: calledBefore ?? this.calledBefore,
    );
  }
}
