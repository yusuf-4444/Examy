import 'package:equatable/equatable.dart';

class SubjectEntity extends Equatable {
  const SubjectEntity({
    required this.id,
    required this.name,
    required this.icon,
    this.createdAt,
  });

  final String id;
  final String name;
  final String icon;
  final DateTime? createdAt;

  @override
  List<Object?> get props => [id, name, icon, createdAt];
}
